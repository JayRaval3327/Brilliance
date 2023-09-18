//
//  HomeAdapter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 29/08/2023.
//

import Foundation
import MaisonKit
import Combine

typealias BrillianceWidget = tiffany_clienteling_ios.Widget

extension NetworkAdapter: HomeAdapter {
    func getWidgets(actionPerformer: @escaping (ActionType) -> Void, 
                    cancellableProvider: @escaping (AnyCancellable) -> Void) -> AnyPublisher<Result<HomeDisplayable, ErrorDisplayable>, Error> {
        /// Initial call to get all widget ID's
        return self.networking.usersControllerGetAllWidgets()
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { [weak self] widgets in
                guard let self else { throw ErrorDisplayable.emptyResult }
                guard let name = MaisonKitUser.currentLoggedInUser?.name else {
                    throw ErrorDisplayable.dataError
                }
                return HomeDisplayable(title: "Hi \(name)",
                                       widgets: self.buildWidgets(from: widgets,
                                                                  actionPerformer: actionPerformer,
                                                                  storeCancellable: cancellableProvider))
            }
    }
    
    func getAppointmentsWidgetData(from appointments: AppointmentsWidget) -> MaisonKit.AppointmentsWidget {
        let items = appointments.map { event in
            return AppointmentWidgetItem(id: event.id,
                                         startTime: event.startTime.value,
                                         endTime: event.endTime.value,
                                         subtitle: event.store?.name ?? "",
                                         advisor: event.advisor.name,
                                         tag: TagFactory(title: event.category?.rawValue ?? ""))
        }
        return .init(title: String(format: Labels.appointmentsWidgetTitle, appointments.count),
                     appointments: items)
    }

    func buildNewsWidgetData(from news: NewsWidget) -> [NewsWidgetItem] {
       return news.compactMap { news in
            guard let urlString = news.pictureUrl, let url = URL(string: urlString) else {
                return nil
            }
           return NewsWidgetItem(id: news.id,
                                 title: news.title,
                                 image: .url(url),
                                 content: news.content,
                                 url: URL(string: "https://www.tiffany.com/")!)
        }
    }
    func buildKPIWidgetData(from kpis: UserKpiWidget) -> [KPIWidgetItem] {
        return kpis.compactMap { typedValue -> KPIWidgetItem? in
            guard let number = typedValue.value as? NSNumber else { return nil }
            let title = NumberFormatter.default.string(from: number) ?? ""
            return KPIWidgetItem(title: title,
                                 subtitle: MKLocalizedStringOptional(typedValue.translationKey, comment: "") ?? "")
        }
    }

    func getLeadingNavigationActions() -> AnyPublisher<[MaisonKit.NavigationBarAction], Never> {
        return Just([.settingsAction])
            .eraseToAnyPublisher()
    }
    
    func getWidgetById(widgetID: String, 
                       storeCancellable: @escaping (AnyCancellable) -> Void) {
        let cancellable = self.networking.usersControllerGetOneWidget(widgetId: widgetID)
            .unwrapDefaultSuccessResponse()
            .sink { _ in
                
            } receiveValue: { [weak self] response in
                self?.fillWidgets(from: response.data.result)
            }
        storeCancellable(cancellable)
    }
    
    func fillWidgets(from widget: BrillianceWidget) {
        switch widget {
        case .appointmentsWidget(let appointmentsWidget):
            self.appointmentsWidgetSubject.send(.found(self.getAppointmentsWidgetData(from: appointmentsWidget)))
        case .newsWidget(let newsWidget):
            self.newsWidgetSubject.send(.found(self.buildNewsWidgetData(from: newsWidget)))
        case .userKpiWidget(let widget):
            self.KPIsWidgetSubject.send(.found(self.buildKPIWidgetData(from: widget)))
        }
    }
    
    func getTrailingNavigationActions() -> AnyPublisher<[MaisonKit.NavigationBarAction], Never> {
        return Just([.appointmentsPageAction])
            .eraseToAnyPublisher()
    }

    func buildWidgets(from widgets: Widgets,
                      actionPerformer: @escaping (ActionType) -> Void,
                      storeCancellable: @escaping (AnyCancellable) -> Void) -> [HomeDisplayable.Widget] {
        self.fillWidgets(from: .userKpiWidget(widgets.kpi))
        self.fillWidgets(from: .appointmentsWidget(widgets.appointments))
        self.fillWidgets(from: .newsWidget(widgets.news))
        return [
            .buildKPIWidget(title: Labels.kpiWidgetTitle,
                            handler: WidgetDataHandler(
                                buildPublisher: { [weak self] in
                                    guard let self else {
                                        return Just(.failed(.emptyResult)).eraseToAnyPublisher()
                                    }
                                    return self.KPIsWidgetSubject.eraseToAnyPublisher()
                                },
                                storeCancellable: storeCancellable)
                           ),
            .appointmentsWidget(actionPerformer: actionPerformer,
                                handler: WidgetDataHandler(buildPublisher: { return self.appointmentsWidgetSubject.eraseToAnyPublisher() },
                                                           storeCancellable: storeCancellable)),
            .buildNewsWidget(title: Labels.newsHeaderTitle,
                             handler: WidgetDataHandler(buildPublisher: { return self.newsWidgetSubject.eraseToAnyPublisher() },
                                                        storeCancellable: storeCancellable))
        ]
    }

    private enum Labels {
        static let newsHeaderTitle = MKLocalizedString("home.widgets.news.title",
                                                       defaultValue: "What's new in brilliance",
                                                       comment: "The title for the news widget")
        static let kpiWidgetTitle = MKLocalizedString("home.widgets.kpis.title",
                                                      comment: "The title for the KPI widget")
        static let appointmentsWidgetTitle = MKLocalizedString("home.widgets.appointments.title",
                                                      comment: "The title for the appointments widget")
    }
}

extension NavigationBarAction {
    static let settingsAction = NavigationBarAction.single(
        title: .image(.styledImage(identifier: "icon-profile-settings")),
        action: .openSettings,
        badge: nil
    )

    static let appointmentsPageAction = NavigationBarAction.single(
        title: .image(.styledImage(identifier: "icon-map-location")),
        action: .openAppointments,
        badge: "1"
    )
}

extension MenuAction {
    static let openSettings = MenuAction(localizedTitle: "Settings") { _ in
        SettingsRouteDescriptor()
    }
    static let openAppointments = MenuAction(localizedTitle: "Appointments") { _ in
        AppointmentsRouteDescriptor()
    }
}

let imageSource = ImageSource.url(URL(string: "https://cloudfront-eu-central-1.images.arcpublishing.com/businessoffashion/ETB6UZHZU5B2DIR6MBHY2J3ZSE.jpg")!)
let newsContent = "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Quisque et aliquet nulla. Morbi imperdiet neque vel vulputate ornare."

let kpiItems: [KPIWidgetItem] = [.init(title: "487",
                                            subtitle: "10K Clients"),
                                      .init(title: "487",
                                            subtitle: "10K Clients"),
                                      .init(title: "487",
                                            subtitle: "10K Clients") ]
//func placeHolders(actionPerformer: @escaping (ActionType) -> Void,
//                  storeCancellable: @escaping (AnyCancellable) -> Void) -> [HomeDisplayable.Widget] {
//    return [
//        .buildKPIWidget(title: "Your Last 7 days Activity",
//                        handler: .init(publisher: Just(.found(kpiItems)),
//                                       storeCancellable: storeCancellable)),
//        .appointmentsWidget(
//            data: .init(
//                header: "2 Appointments Today",
//                title: "2 Appointments Today"
//            ),
//            actionPerformer: actionPerformer,
//            handler: .init(publisher: Just(.found([
//                .init(id: UUID().uuidString,
//                      startTime: .now,
//                      endTime: Calendar.current.date(byAdding: .minute, value: 30, to: .now)!,
//                      subtitle: "In Store Appointemnt",
//                      advisor: "In Store Appointemnt",
//                      tag: TagFactory(title: "SERVICES"))
//            ])), storeCancellable: storeCancellable)
//        ),
//        .buildNewsWidget(
//            title: "What's New in Brilliance?",
//            handler: .init(publisher: Just(.found(newsItems)), storeCancellable: storeCancellable)
//        )
//    ]
//}
let newsItems = (0...3).map {
    NewsWidgetItem(id: "\($0)",
                   title: "Discover Global Client Lists",
                   image: imageSource,
                   content: newsContent,
                   url: URL(string: "https://google.com")!)
}
