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

extension NetworkAdapter: LandingPageAdapter {
    func getWidgets(for id: String?,
                    actionPerformer: @escaping (ActionType) -> Void,
                    cancellableProvider: @escaping (AnyCancellable) -> Void) -> AnyPublisher<Result<LandingPageDisplayable, ErrorDisplayable>, Error> {
        /// Initial call to get all widget ID's
        ///
        self.updateWidgets()
        let publisher = self.widgetsStore.storedValue.tryMap { try $0.get() }
//        return self.networking.usersControllerGetAllWidgets(acceptLanguage: self.currentAcceptLanguageHeaderValue)
//            .unwrapDefaultSuccessResponse()
        return publisher
            .mapToResultViewModel { [weak self] widgets in
                guard let self else { throw ErrorDisplayable.emptyResult }
                guard let name = MaisonKitUser.currentLoggedInUser?.name else {
                    throw ErrorDisplayable.dataError
                }
                return LandingPageDisplayable(title: String(format: Labels.homePageTitle, name),
                                              widgets: self.buildWidgets(from: widgets,
                                                                         actionPerformer: actionPerformer,
                                                                         storeCancellable: cancellableProvider))
            }
    }
    
    func getLeadingNavigationActions(for id: String?) -> AnyPublisher<[NavigationBarAction], Never> {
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
            self.appointmentsWidgetSubject.send(.found(.init(from: appointmentsWidget)))
        case .newsWidget(let newsWidget):
            self.newsWidgetSubject.send(.found(.init(from: newsWidget)))
        case .userKpiWidget(let kpiWidget):
            self.KPIsWidgetSubject.send(.found(.init(from: kpiWidget)))
        }
    }

    func getTrailingNavigationActions(for id: String?) -> AnyPublisher<[NavigationBarAction], Never> {
        return Just([.appointmentsPageAction])
            .eraseToAnyPublisher()
    }

    func buildWidgets(from widgets: Widgets,
                      actionPerformer: @escaping (ActionType) -> Void,
                      storeCancellable: @escaping (AnyCancellable) -> Void) -> [LandingPageDisplayable.Widget] {
        self.fillWidgets(from: .userKpiWidget(widgets.kpi))
        self.fillWidgets(from: .appointmentsWidget(widgets.appointments))
        self.fillWidgets(from: .newsWidget(widgets.news))
        let mapAppointmentsAction: (ActionType) -> Void = { action in
            switch action {
            case .routeDescriptorProvider(let routeDescriptorFactory, _):
                let descriptor = routeDescriptorFactory(ActionTypeHandler())
                // mapping appointments to calendar route descriptor
                if descriptor is AppointmentsRouteDescriptor {
                    actionPerformer(.openAppointments)
                } else {
                    actionPerformer(action)
                }
            default:
                actionPerformer(action)
            }
        }
        return [
            .init(id: UUID().uuidString, 
                  builder:
                    KPIWidgetDisplayable(dataHandler: WidgetDataHandler(
                        buildPublisher: { [weak self] in
                            guard let self else { return Just(.failed(.emptyResult)).eraseToAnyPublisher() }
                            return self.KPIsWidgetSubject.eraseToAnyPublisher()
                        },
                        storeCancellable: storeCancellable
                    ))),
                .init(id: UUID().uuidString,
                      builder: AppointmentsWidgetDisplayable(perform: mapAppointmentsAction, handler: .init(buildPublisher: {
                          self.appointmentsWidgetSubject.eraseToAnyPublisher()
                      }, storeCancellable: storeCancellable))),
                .init(id: UUID().uuidString,
                      builder: NewsWidgetDisplayable(perform: actionPerformer,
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
    
    func updateWidgets() {
        let publisher = self.networking.usersControllerGetAllWidgets(acceptLanguage: self.currentAcceptLanguageHeaderValue)
            .unwrapDefaultSuccessResponse()
        self.widgetsStore.update(from: publisher)
    }
    private enum Labels {
        static let homePageTitle = LocalizedString("home.title", comment: "The title for the home page")
        static let newsHeaderTitle = LocalizedString("home.widgets.news.title",
                                                     comment: "The title for the news widget")
        static let kpiWidgetTitle = LocalizedString("home.widgets.kpis.title",
                                                    comment: "The title for the KPI widget")
        static let appointmentsWidgetTitle = LocalizedString("home.widgets.appointments.title",
                                                             comment: "The title for the appointments widget")
        /// Temporary because translations are not that fun for this
        static let upcomingFeedTitle = LocalizedString("appointments-screen.timeline.toolbar.title",
                                                       comment: "The toolbar title for showing the upcoming appointments count in the main appointments screen")
    }
}

private extension NavigationBarAction {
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

private extension ActionType {
    static let openSettings: Self = .routeDescriptorProvider(routeDescriptorFactory: { _ in
        return SettingsRouteDescriptor()
    }, preferredPresentationStyle: .push)
    static let openAppointments: Self = .routeDescriptorProvider(routeDescriptorFactory: { _ in
        return AppointmentsCalendarRouteDescriptor()
    }, preferredPresentationStyle: .push)
}

extension TypedValueNumber {
    var title: String {
        return LocalizedStringOptional(self.translationKey, comment: "") ?? ""
    }
}

extension MaisonKit.AppointmentsWidget {
   init(from appointments: AppointmentsWidget) {
       let items = appointments.map(AppointmentWidgetItem.init)
       self.init(appointments: items)
    }
}

extension MaisonKit.NewsWidget {
    init(from news: NewsWidget) {
        self.init(items: news.compactMap { news in
            guard let urlString = news.pictureUrl, let url = URL(string: urlString) else {
                return nil
            }
            return NewsWidgetItem(id: news.id,
                                  title: news.title,
                                  image: .url(url),
                                  subtitle: news.content,
                                  content: news.content)
        })
    }
}

extension KPIWidget {
    init(from kpis: UserKpiWidget) {
         let items = kpis.compactMap { typedValue -> KPIWidgetItem? in
            guard let number = typedValue.value as? NSNumber else { return nil }
            let title = NumberFormatter.default.string(from: number) ?? ""
            return KPIWidgetItem(title: title,
                                 subtitle: typedValue.title)
        }
        self.init(items: items)
    }
}
