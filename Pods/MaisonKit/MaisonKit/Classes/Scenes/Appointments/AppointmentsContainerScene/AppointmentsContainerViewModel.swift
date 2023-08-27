//  Copyright © 2023 LVMH. All rights reserved.

import Combine
import Biodag

final class AppointmentsContainerViewModel: ObservableObject {

    private let router: AppointmentsContainerRouter

    @Published private(set) var displayable: ResultState<AppointmentsContainerDisplayable, ErrorDisplayable> = .waiting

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
            })
            .map(ResultState.fromResult)
            .catch { error in
                return Just(.failed(ErrorDisplayable(error)))
            }
            .weakAssign(to: \.displayable, on: self)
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
}
