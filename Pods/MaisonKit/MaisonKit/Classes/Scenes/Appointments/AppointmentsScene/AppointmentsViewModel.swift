//  Copyright © 2023 LVMH. All rights reserved.

import Combine
import Biodag

final class AppointmentsViewModel: ObservableObject, ActionHandlerViewModel {

    private let router: AppointmentsRouter
    var actionHandlingRouter: ActionScenePresenterRouter {
        return self.router
    }

    @Published private(set) var displayable: ResultState<AppointmentsDisplayable, ErrorDisplayable> = .waiting
    @Published private(set) var timelineDisplayable: ResultState<TimelineDisplayable, ErrorDisplayable> = .waiting
    @Published private(set) var isRefreshing: Bool = true

    @Inject private var adapter: AppointmentsAdapter
    @Inject private var notificationsAdapter: NotificationsAdapter

    private var cancellables = Set<AnyCancellable>()
    private var refreshTask: Task<AppointmentsDisplayable, Error>?

    init(router: AppointmentsRouter) {
        self.router = router
    }

    func fetchAppointments() {
        self.displayable = .loading(nil)
        self.timelineDisplayable = .loading(nil)
        self.getAppointments()
    }

    func refreshAppointments() {
        self.isRefreshing = true
        self.getAppointments()
    }

    func getAppointments() {
        self.adapter.getAppointmentsData()
            .map(ResultState.fromResult)
            .catch { error in
                return Just(.failed(ErrorDisplayable(error)))
            }
            .sink { [weak self] displayable in
                self?.displayable = displayable
                self?.timelineDisplayable = displayable.map { TimelineDisplayable(sections: $0.futureAppointments, filters: []) }
                self?.isRefreshing = false
            }
            .store(in: &self.cancellables)
    }

    func presentBookAppointment() {
        self.notificationsAdapter.hasNotificationsPermissions(completion: { [weak self] hasPermissions in
            if hasPermissions {
                self?.router.presentBookAppointment()
            } else {
                self?.router.presentNotificationPermissions(onDone: { cancelled in
                    if !cancelled {
                        self?.router.presentBookAppointment()
                    }
                })
            }
        })
    }

    func presentUnassignedAppointments() {
        self.router.presentUnassignedAppointments()
    }

    func presentAssignedAppointments() {
        self.router.presentAssignedAppointments()
    }

    func presentAppointmentDetails(_ appointmentID: String) {
        self.router.presentAppointmentDetails(appointmentID: appointmentID)
    }

    func onSelectTimelineEntry(_ entry: TimelineDisplayable.Entry) {
        guard let action = entry.action else { return }
        self.handleActionType(action: action)
    }
}
