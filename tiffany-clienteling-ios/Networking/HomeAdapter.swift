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
            .flatMap { [networking] widgets in
                // creating the requests for each widget
                let publishers = widgets?.map {
                    networking.usersControllerGetOneWidget(widgetId: $0.widgetId)
                        .unwrapDefaultSuccessResponse()
                        .map { response in
                            HomeDisplayable.Widget(from: response.data.result, actionPerformer: actionPerformer)
                        }
                        .replaceError(with: nil)
                }
                let requests = Publishers.MergeMany(publishers ?? [])
                    .compactMap { $0 }
                    .collect()
                return Just(placeHolders(actionPerformer: actionPerformer))
                    .merge(with: requests)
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
    
    func getTrailingNavigationActions() -> AnyPublisher<[MaisonKit.NavigationBarAction], Never> {
        return Just([.appointmentsPageAction])
            .eraseToAnyPublisher()
    }
    
}

extension HomeDisplayable.Widget {
    private enum Labels {
        static let newsHeaderTitle = MKLocalizedString("home.widgets.news.title", 
                                                       defaultValue: "What's new in brilliance",
                                                       comment: "The title for the news widget")
    }
    
    init(from widget: tiffany_clienteling_ios.Widget, actionPerformer: @escaping (ActionType) -> Void) {
        switch widget {
        case .appointmentsWidget(let appointmentsWidget):
            self = .appointmentsWidget(data: .init(header: "",
                                                   title: "",
                                                   appointments: appointmentsWidget.appointments.map({ event in
                    return .init(id: event.id,
                                 startTime: event.startTime.value,
                                 endTime: event.endTime.value,
                                 subtitle: event.store?.name ?? "",
                                 advisor: event.advisor.name,
                                 tag: TagFactory(title: event.category ?? ""))
                })), actionPerformer: actionPerformer)
        case .newsWidget(let newsWidget):
            self = .buildNewsWidget(title: Labels.newsHeaderTitle, items: newsWidget.news.compactMap({ news in
                guard let urlString = news.pictureUrl, let url = URL(string: urlString) else {
                    return nil
                }
                return .init(id: news.id, title: news.title, image: .url(url), content: news.content)
            }))
        case .userKpisWidget(let userKpisWidget):
            self = .buildKPIWidget(title: "userKpisWidget", items: userKpisWidget.userKpis.map({ value in
                let typedField = TypedField(from: value)
                return .init(title: typedField.value.toString(), subtitle: "")
            }))
        }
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

func placeHolders(actionPerformer: @escaping (ActionType) -> Void) -> [HomeDisplayable.Widget] {
    return [
        .buildKPIWidget(title: "Your Last 7 days Activity",
                        items: [
                            .init(title: "487",
                                  subtitle: "10K Clients"),
                            .init(title: "487",
                                  subtitle: "10K Clients"),
                            .init(title: "487",
                                  subtitle: "10K Clients")
                        ]),
        .appointmentsWidget(
            data: .init(
                header: "2 Appointments Today",
                title: "2 Appointments Today",
                appointments: [
                    .init(id: UUID().uuidString,
                          startTime: .now,
                          endTime: Calendar.current.date(byAdding: .minute, value: 30, to: .now)!,
                          subtitle: "In Store Appointemnt",
                          advisor: "In Store Appointemnt",
                          tag: TagFactory(title: "SERVICES"))
                ]
            ),
            actionPerformer: actionPerformer
        ),
        .buildNewsWidget(
            title: "What's New in Brilliance?",
            items: (0...3).map {
                NewsWidgetView.Item(id: "\($0)",
                                    title: "Discover Global Client Lists",
                                    image: imageSource,
                                    content: newsContent)
            }
        )
    ]
}
