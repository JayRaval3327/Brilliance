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
    func getWidgets(actionPerformer: @escaping (MaisonKit.ActionType) -> Void,
                    cancellableProvider: @escaping (AnyCancellable) -> Void) -> AnyPublisher<Result<MaisonKit.HomeDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        let home = HomeDisplayable(
            title: "Hi \(MaisonKitUser.currentLoggedInUser?.name ?? "")",
            widgets: [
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
        )
        
        return Just(.success(home))
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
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
