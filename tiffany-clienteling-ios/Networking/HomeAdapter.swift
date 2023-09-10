//
//  HomeAdapter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 29/08/2023.
//

import Foundation
import MaisonKit
import Combine

extension NetworkAdapter: HomeAdapter {
    func getWidgets(actionPerformer: @escaping (ActionType) -> Void, 
                    cancellableProvider: @escaping (AnyCancellable) -> Void) -> AnyPublisher<Result<HomeDisplayable, ErrorDisplayable>, Error> {
        /// Initial call to get all widget ID's
        return self.networking.usersControllerGetAllWidgets()
            .unwrapDefaultSuccessResponse()
            .map(\.data.result.widgets)
            .handleEvents(receiveOutput: { [weak self] widgets in
                if let self, let widgets {
                    widgets.forEach {
                        self.getWidgetById(widgetID: $0.widgetId, of: $0.type, storeCancellable: cancellableProvider)
                    }
                }
            })
            .map { [weak self] widgets -> [HomeDisplayable.Widget] in
                guard let self, let widgets else { return [] }
                return widgets.map {
                    return self.buildWidget(from: $0,
                                            actionPerformer: actionPerformer,
                                            storeCancellable: cancellableProvider)
                }
            }
            .mapToResultViewModel { widgets in
                guard let name = MaisonKitUser.currentLoggedInUser?.name else {
                    throw ErrorDisplayable.dataError
                }
                return HomeDisplayable(title: "Hi \(name)", widgets: widgets)
            }
    }

    func getLeadingNavigationActions() -> AnyPublisher<[MaisonKit.NavigationBarAction], Never> {
        return Just([.settingsAction])
            .eraseToAnyPublisher()
    }
    
    func getWidgetById(widgetID: String, 
                       of type: WidgetPlaceholder.WidgetPlaceholderType,
                       storeCancellable: @escaping (AnyCancellable) -> Void) {
        let cancellable = self.networking.usersControllerGetOneWidget(widgetId: widgetID)
            .unwrapDefaultSuccessResponse()
            .sink { completion in
                if case .failure(let error) = completion {
                    switch type {
                    case .appointments:
                        self.appointmentsWidgetSubject.send(.failed(ErrorDisplayable(error)))
                    case .news:
                        self.newsWidgetSubject.send(.failed(ErrorDisplayable(error)))
                    case .kpis:
                        self.KPIsWidgetSubject.send(.failed(ErrorDisplayable(error)))
                    }
                }
            } receiveValue: { response in
                let widget = response.data.result
                switch widget {
                case .appointmentsWidget(let appointmentsWidget):
                    let appointments = appointmentsWidget.appointments.map({ event in
                        return AppointmentWidgetItem(id: event.id,
                                                     startTime: event.startTime.value,
                                                     endTime: event.endTime.value,
                                                     subtitle: event.store?.name ?? "",
                                                     advisor: event.advisor.name,
                                                     tag: TagFactory(title: event.category ?? ""))
                    })
                    self.appointmentsWidgetSubject.send(.found(appointments))
                case .newsWidget(let newsWidget):
                    self.newsWidgetSubject.value = .found(newsWidget.news.compactMap { news in
                        guard let urlString = news.pictureUrl, let url = URL(string: urlString) else {
                            return nil
                        }
                        return .init(id: news.id, title: news.title, image: .url(url), content: news.content)
                    })
                case .userKpisWidget(let userKpisWidget):
                    self.KPIsWidgetSubject.value = .found(userKpisWidget.userKpis.map { value in
                        let typedField = TypedField(from: value)
                        return .init(title: typedField.value.toString(), subtitle: "")
                    })
                }

            }
        storeCancellable(cancellable)
    }
    
    func getTrailingNavigationActions() -> AnyPublisher<[MaisonKit.NavigationBarAction], Never> {
        return Just([.appointmentsPageAction])
            .eraseToAnyPublisher()
    }
    
    func buildWidget(from widget: WidgetPlaceholder,
                     actionPerformer: @escaping (ActionType) -> Void,
                     storeCancellable: @escaping (AnyCancellable) -> Void) -> HomeDisplayable.Widget {
        switch widget.type {
        case .appointments:
            return .appointmentsWidget(data: .init(header: "", title: ""),
                                       actionPerformer: actionPerformer,
                                       handler: .init(publisher: self.getAppointmentsWidget(id: widget.widgetId),
                                                      storeCancellable: storeCancellable))
        case .news:
            return .buildNewsWidget(title: Labels.newsHeaderTitle,
                                    handler: .init(publisher: self.newsWidgetSubject,
                                                   storeCancellable: storeCancellable))
        case .kpis:
            return .buildKPIWidget(title: "userKpisWidget",
                                   handler: .init(publisher: self.KPIsWidgetSubject,
                                                  storeCancellable: storeCancellable))
        }
    }
    
    func getAppointmentsWidget(id: String) -> AnyPublisher<ResultState<[AppointmentWidgetItem], ErrorDisplayable>, Never> {
        self.networking.usersControllerGetOneWidget(widgetId: id)
            .unwrapDefaultSuccessResponse()
            .map { response in
                let widget = response.data.result
                guard case .appointmentsWidget(let appointmentsWidget) = widget else {
                    return .failed(.dataError)
                }
                let appointments = appointmentsWidget.appointments.map({ event in
                    return AppointmentWidgetItem(id: event.id,
                                                 startTime: event.startTime.value,
                                                 endTime: event.endTime.value,
                                                 subtitle: event.store?.name ?? "",
                                                 advisor: event.advisor.name,
                                                 tag: TagFactory(title: event.category ?? ""))
                })
                return .found(appointments)
            }
            .mapErrorToResult {
                return .failed(ErrorDisplayable($0))
            }
            .eraseToAnyPublisher()
    }
   
    private enum Labels {
        static let newsHeaderTitle = MKLocalizedString("home.widgets.news.title",
                                                       defaultValue: "What's new in brilliance",
                                                       comment: "The title for the news widget")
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

extension HomeDisplayable {
    init(from response: WidgetsJSendSuccess) throws {
        guard let name = MaisonKitUser.currentLoggedInUser?.name else {
            throw ErrorDisplayable.dataError
        }
        self.init(title: "Hi \(name)", widgets: [])
    }
}

let kpiItems: [KPIWidgetView.Item] = [.init(title: "487",
                                            subtitle: "10K Clients"),
                                      .init(title: "487",
                                            subtitle: "10K Clients"),
                                      .init(title: "487",
                                            subtitle: "10K Clients") ]
func placeHolders(actionPerformer: @escaping (ActionType) -> Void,
                  storeCancellable: @escaping (AnyCancellable) -> Void) -> [HomeDisplayable.Widget] {
    return [
        .buildKPIWidget(title: "Your Last 7 days Activity",
                        handler: .init(publisher: Just(.found(kpiItems)),
                                       storeCancellable: storeCancellable)),
        .appointmentsWidget(
            data: .init(
                header: "2 Appointments Today",
                title: "2 Appointments Today"
            ),
            actionPerformer: actionPerformer,
            handler: .init(publisher: Just(.found([
                .init(id: UUID().uuidString,
                      startTime: .now,
                      endTime: Calendar.current.date(byAdding: .minute, value: 30, to: .now)!,
                      subtitle: "In Store Appointemnt",
                      advisor: "In Store Appointemnt",
                      tag: TagFactory(title: "SERVICES"))
            ])), storeCancellable: storeCancellable)
        ),
        .buildNewsWidget(
            title: "What's New in Brilliance?",
            handler: .init(publisher: Just(.found(newsItems)), storeCancellable: storeCancellable)
        )
    ]
}
let newsItems = (0...3).map {
    NewsWidgetView.Item(id: "\($0)",
                        title: "Discover Global Client Lists",
                        image: imageSource,
                        content: newsContent)
}
