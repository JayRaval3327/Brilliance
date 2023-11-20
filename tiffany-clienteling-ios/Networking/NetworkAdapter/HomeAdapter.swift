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
        self.updateWidgets()
        return self.widgetsStore.storedValue
            .mapToResultViewModel { [weak self] result in
                let widgets = try result.get()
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
    
    func updateWidgets() {
        let publisher = self.networking.usersControllerGetAllWidgets(acceptLanguage: self.currentAcceptLanguageHeaderValue)
            .unwrapDefaultSuccessResponse()
        self.widgetsStore.update(from: publisher)
    }
    
    func getAppointmentsWidgetData(from appointments: AppointmentsWidget) -> MaisonKit.AppointmentsWidget {
        let items = appointments.map { event in
            return AppointmentWidgetItem(from: event)
        }
        return .init(title: String(format: Labels.upcomingFeedTitle, appointments.count),
                     appointments: items)
    }

    func buildNewsWidgetData(from news: NewsWidget) -> [NewsWidgetItem] {
       return news.compactMap { news in
            guard let urlString = news.pictureUrl, let url = URL(string: urlString) else {
                return nil
            }
           return NewsWidgetItem(id: news.id,
                                 title: MKLocalizedString(news.title, comment: ""),
                                 image: .url(url),
                                 content: news.content)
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
            .buildKPIWidget(title: String(format: Labels.kpiWidgetTitle, "7"),
                            handler: WidgetDataHandler(
                                buildPublisher: { [weak self] in
                                    guard let self else { return Just(.failed(.emptyResult)).eraseToAnyPublisher() }
                                    return self.KPIsWidgetSubject.eraseToAnyPublisher()
                                },
                                storeCancellable: storeCancellable
                            )
                           ),
            .appointmentsWidget(actionPerformer: actionPerformer,
                                handler: WidgetDataHandler(
                                    buildPublisher: { [weak self] in
                                        guard let self else { return Just(.failed(.emptyResult)).eraseToAnyPublisher() }
                                        return self.appointmentsWidgetSubject.eraseToAnyPublisher()
                                    },
                                    storeCancellable: storeCancellable
                                )
                               ),
            .buildNewsWidget(title: Labels.newsHeaderTitle,
                             handler: WidgetDataHandler(
                                buildPublisher: { [weak self] in
                                    guard let self else { return Just(.failed(.emptyResult)).eraseToAnyPublisher() }
                                    return self.newsWidgetSubject.eraseToAnyPublisher()
                                },
                                storeCancellable: storeCancellable
                             )
                            )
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

private extension MenuAction {
    static let openSettings = MenuAction(localizedTitle: "Settings") { _ in
        return SettingsRouteDescriptor()
    }
    static let openAppointments = MenuAction(localizedTitle: "Appointments") { _ in
        return AppointmentsRouteDescriptor()
    }
}

extension TypedValueNumber {
    var title: String {
        return MKLocalizedStringOptional(self.translationKey, comment: "") ?? ""
    }
}

extension AppointmentWidgetItem {
    init(from eventDetail: AppointmentEventDetail) {
        switch eventDetail {
        case .basicAppointmentEventDetail(let appointment):
            self.init(from: appointment)
        case .legacyAppointmentEventDetail(let appointment):
            self.init(from: appointment)
        }
    }
    private init(from event: BasicAppointmentEventDetail) {
        self.init(id: event.id,
                  startTime: event.startTime.value,
                  endTime: event.endTime.value,
                  subtitle: event.store?.name ?? Localization.Strings.notAvailable,
                  advisor: event.client?.name ?? Localization.Strings.notAvailable,
                  tag: .init(title: event.localizedCategory))
    }
    
    private init(from appointment: LegacyAppointmentEventDetail) {
        self.init(id: appointment.id,
                  startTime: appointment.startTime.value,
                  endTime: appointment.endTime.value,
                  subtitle: appointment.store?.name ?? Localization.Strings.notAvailable,
                  advisor: appointment.client?.name ?? Localization.Strings.notAvailable,
                  tag: .init(title: appointment.subject))
    }
}
