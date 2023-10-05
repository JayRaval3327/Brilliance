//  Copyright © 2023 LVMH. All rights reserved.

import Combine
import Biodag

final class UnassignedAppointmentsViewModel: ObservableObject, ActionHandlerViewModel {

    @Published private(set) var timelineDisplayable: ResultState<TimelineDisplayable, ErrorDisplayable> = .waiting
    @Published private(set) var filters: ResultState<[FilterData], ErrorDisplayable> = .waiting
    @Published private(set) var selectedFilters: SelectedFilters = [:]
    @Published private(set) var isRefreshing: Bool = true

    @Inject private var adapter: AppointmentsAdapter
    private var cancellables = Set<AnyCancellable>()
    private let router: UnassignedAppointmentsRouter
    var actionHandlingRouter: ActionScenePresenterRouter {
        return self.router
    }

    init(router: UnassignedAppointmentsRouter) {
        self.router = router
    }

    func fetchTimelineDetails(newFilters: SelectedFilters = [:]) {
        self.timelineDisplayable = .loading(nil)
        self.filters = .loading(nil)

        self.getTimelineDetails(newFilters: newFilters)
    }

    func refreshTimelineDetails() {
        self.isRefreshing = true
        self.getTimelineDetails(newFilters: self.selectedFilters)
    }

    func getTimelineDetails(newFilters: SelectedFilters = [:]) {
        self.adapter.getUnassignedAppointments(selectedFilters: newFilters)
            .sink { [weak self] completion in
                switch completion {
                case .failure(let error):
                    self?.timelineDisplayable = .failed(ErrorDisplayable(error))
                case .finished:
                    break
                }
            } receiveValue: { [weak self] componentsResult in
                self?.isRefreshing = false
                self?.timelineDisplayable = .found(TimelineDisplayable(sections: componentsResult.value?.unassignedAppointments ?? [],
                                                                       filters: []))
                self?.filters = .found(componentsResult.value?.filters ?? [])
                self?.selectedFilters = componentsResult.value?.selectedFilters ?? [:]
            }
            .store(in: &self.cancellables)
    }

    private func setTimelineDisplayable(_ appointmentsList: [TimelineDisplayable.Section]) {
        self.timelineDisplayable = .found(TimelineDisplayable(sections: appointmentsList, filters: []))
    }
    func didTapFilter() {
        self.router.presentAppointmentsFilters(filters: self.filters.value ?? [],
                                               selectedFilters: self.selectedFilters,
                                               onDone: { [weak self] newFilters in
            self?.fetchTimelineDetails(newFilters: newFilters)
        })
    }

    func onSelectTimelineEntry(_ entry: TimelineDisplayable.Entry) {
        guard let action = entry.action else { return }
        self.handleActionType(action: action)
    }
}
