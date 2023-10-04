//  Copyright © 2023 LVMH. All rights reserved.

import Combine
import Biodag

final class AppointmentsContainerViewModel: ObservableObject, ActionHandlerViewModel {

    private let router: AppointmentsContainerRouter
    var actionHandlingRouter: ActionScenePresenterRouter {
        return self.router
    }

    @Published private(set) var displayable: ResultState<AppointmentsContainerDisplayable, ErrorDisplayable> = .waiting
    @Published private(set) var timelineDisplayable: ResultState<TimelineDisplayable, ErrorDisplayable> = .waiting

    @Inject private var adapter: AppointmentsAdapter
    @Inject private var notificationsAdapter: NotificationsAdapter

    private var cancellables = Set<AnyCancellable>()
    private var refreshTask: Task<AppointmentsContainerDisplayable, Error>?

    init(router: AppointmentsContainerRouter) {
        self.router = router
    }

    func fetchAppointments() {
        self.adapter.getUnassignedAndFutureAppointments()
            .handleEvents(receiveSubscription: { [weak self] _ in
                self?.displayable = .loading(nil)
                self?.timelineDisplayable = .loading(nil)
            })
            .map(ResultState.fromResult)
            .catch { error in
                return Just(.failed(ErrorDisplayable(error)))
            }
            .sink { displayable in
                self.displayable = displayable
                self.timelineDisplayable = displayable.map { TimelineDisplayable(sections: $0.futureAppointments, filters: []) }
            }
            .store(in: &self.cancellables)
    }

    @MainActor
    func refreshAppointments() async {
        let publisher = self.adapter.getUnassignedAndFutureAppointments()
        let task = Task {
            return try await publisher.getResultAsync()
        }
        self.refreshTask = task
        let result = await task.result.mapError { ErrorDisplayable($0) }
        self.handleAdapterResult(result)
    }

    @MainActor
    private func handleAdapterResult(_ result: Result<AppointmentsContainerDisplayable, ErrorDisplayable>) {
        switch result {
        case .failure(let error):
            self.displayable = .failed(error)
        case .success(let displayable):
            self.displayable = .found(displayable)
        }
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
