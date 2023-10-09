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
        return self.networking.usersControllerGetAllWidgets(acceptLanguage: self.currentAcceptLanguageHeaderValue)
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { [weak self] widgets in
                guard let self else { throw ErrorDisplayable.emptyResult }
                guard let name = MaisonKitUser.currentLoggedInUser?.name else {
                    throw ErrorDisplayable.dataError
                }
                return HomeDisplayable(title: String(format: Labels.homePageTitle, name),
                                       widgets: self.buildWidgets(from: widgets,
                                                                  actionPerformer: actionPerformer,
                                                                  storeCancellable: cancellableProvider))
            }
    }
    
    func getAppointmentsWidgetData(from appointments: AppointmentsWidget) -> [AppointmentWidgetItem] {
        let items = appointments.map { event in
            return AppointmentWidgetItem(id: event.id,
                                         startTime: event.startTime.value,
                                         endTime: event.endTime.value,
                                         subtitle: event.store?.name ?? "",
                                         advisor: event.advisor.name,
                                         tag: event.localizedCategory)
        }
        return items
    }

    func buildNewsWidgetData(from news: NewsWidget) -> [NewsWidgetItem] {
       return news.compactMap { news in
            guard let urlString = news.pictureUrl, let url = URL(string: urlString) else {
                return nil
            }
           return NewsWidgetItem(id: news.id,
                                 title: MKLocalizedString(news.title, comment: ""),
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
                                 subtitle: typedValue.title)
        }
    }

    func getLeadingNavigationActions() -> AnyPublisher<[MaisonKit.NavigationBarAction], Never> {
        return Just([.settingsAction])
            .eraseToAnyPublisher()
    }
    
    func getWidgetById(widgetID: String, 
                       storeCancellable: @escaping (AnyCancellable) -> Void) {
        let cancellable = self.networking.usersControllerGetOneWidget(widgetId: widgetID, acceptLanguage: self.currentAcceptLanguageHeaderValue)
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
            .init(id: UUID().uuidString, builder:
                    KPIWidget(title: Labels.kpiWidgetTitle, dataHandler: WidgetDataHandler(
                        buildPublisher: { [weak self] in
                            guard let self else { return Just(.failed(.emptyResult)).eraseToAnyPublisher() }
                            return self.KPIsWidgetSubject.eraseToAnyPublisher()
                        },
                        storeCancellable: storeCancellable
                    ))),
                .init(id: UUID().uuidString,
                      builder: MaisonKit.AppointmentsWidget(title: String(format: Labels.upcomingFeedTitle, widgets.appointments.count),
                                                            perform: actionPerformer,
                                                            handler: .init(buildPublisher: {
                          self.appointmentsWidgetSubject.eraseToAnyPublisher()
                      }, storeCancellable: storeCancellable))),
                .init(id: UUID().uuidString,
                      builder: MaisonKit.NewsWidget(title: Labels.newsHeaderTitle,
                                                    handler: WidgetDataHandler(
                                                        buildPublisher: { [weak self] in
                                                            guard let self else { return Just(.failed(.emptyResult)).eraseToAnyPublisher() }
                                                            return self.newsWidgetSubject.eraseToAnyPublisher()
                                                        },
                                                        storeCancellable: storeCancellable
                                                    )
                                                   ))
           
        ]
    }

    private enum Labels {
        static let homePageTitle = MKLocalizedString("home.title", comment: "The title for the home page")
        static let newsHeaderTitle = MKLocalizedString("home.widgets.news.title",
                                                       comment: "The title for the news widget")
        static let kpiWidgetTitle = MKLocalizedString("home.widgets.kpis.title",
                                                      comment: "The title for the KPI widget")
        static let appointmentsWidgetTitle = MKLocalizedString("home.widgets.appointments.title",
                                                      comment: "The title for the appointments widget")
        /// Temporary because translations are not that fun for this
        static let upcomingFeedTitle = MKLocalizedString("appointments-screen.timeline.toolbar.title",
                                                         comment: "The toolbar title for showing the upcoming appointments count in the main appointments screen")
    }
}

extension NavigationBarAction {
    static let settingsAction: Self = .single(
        title: .image(.styledImage(identifier: "icon-profile-settings")),
        action: .openSettings,
        badge: nil
    )

    static let appointmentsPageAction: Self = .single(
        title: .image(.styledImage(identifier: "icon-map-location")),
        action: .openAppointments,
        badge: nil
    )
}

extension ActionType {
    static let openSettings = ActionType.routeDescriptorProvider(routeDescriptorFactory: { _ in
        return SettingsRouteDescriptor()
    }, preferredPresentationStyle: .push)
    static let openAppointments = ActionType.routeDescriptorProvider(routeDescriptorFactory: { _ in
        AppointmentsRouteDescriptor()
    }, preferredPresentationStyle: .push)
}

extension TypedValueNumber {
    var title: String {
        return MKLocalizedStringOptional(self.translationKey, comment: "") ?? ""
    }
}
