// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import Biodag
import Combine

final class AppointmentsCalendarViewModel: ObservableObject, ActionHandlerViewModel {

    private let router: AppointmentsCalendarRouter
    var actionHandlingRouter: ActionScenePresenterRouter {
        return self.router
    }
    private var cancellables = Set<AnyCancellable>()
    private var appointmentsCancellable: AnyCancellable?

    @Published var selectedDate = Date()
    @Published var availableDateInterval = DateInterval(start: Date().startOfMonth(), end: Date().endOfMonth())
    @Published var scrollToID: UUID?
    @Published private(set) var activeDates: Set<Date> = []
    @Published private(set) var timelineDisplayable: ResultState<TimelineDisplayable, ErrorDisplayable> = .waiting
    @Published private(set) var filters: ResultState<[FilterData], ErrorDisplayable> = .waiting
    @Published private(set) var selectedFilters: SelectedFilters = [:]
    @Published private(set) var isRefreshing: Bool = true

    private var scrolledDate: Date?
    private let dateToTimelineDictionary = CurrentValueSubject<Result<AppointmentsCalendarDisplayable, ErrorDisplayable>?, Error>(nil)

    @Inject private var adapter: AppointmentsAdapter
    @Inject private var notificationsAdapter: NotificationsAdapter

    init(router: AppointmentsCalendarRouter) {
        self.router = router
        self.observeTimeline()
        self.observeSelectedDate()
    }

    private func observeTimeline() {
        self.dateToTimelineDictionary
            .compactMap { $0 }
            .sink(receiveCompletion: { [weak self] completion in
                switch completion {
                case .failure(let error):
                    self?.timelineDisplayable = .failed(ErrorDisplayable(error))
                case .finished:
                    break
                }
            }, receiveValue: { [weak self] result in
                guard let self else { return }
                switch result {
                case .failure(let error):
                    self.timelineDisplayable = .failed(error)
                case .success(let appointmentsList):
                    self.setTimelineDisplayable(appointmentsList)
                    self.setSelectedDateOnLoad(appointments: appointmentsList)
                }
            })
            .store(in: &self.cancellables)
    }

    private func setSelectedDateOnLoad(appointments: AppointmentsCalendarDisplayable) {
        // Select today by default if possible, otherwise select the first date closest to today in the future
        let today = Calendar.autoupdatingCurrent.dateComponents([.year, .month, .day], from: .now)
        if let todaysSection = appointments.appointments[today], !todaysSection.items.isEmpty {
            if let date = Calendar.autoupdatingCurrent.date(from: today) {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                    self.selectedDate = date
                }
            }
        } else {
            let closestComponent = appointments.appointments
                .lazy
                // Sort by the date components
                .sorted(by: { $0.key < $1.key })
                // Get the first one that is > today and is not empty
                .first(where: { $0.key > today && !$0.value.items.isEmpty })
            if let closestComponent, let date = Calendar.autoupdatingCurrent.date(from: closestComponent.key) {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                    self.selectedDate = date
                }
            }
        }
    }

    private func setTimelineDisplayable(_ appointmentsList: AppointmentsCalendarDisplayable) {
        let sortedKeys = appointmentsList.appointments.keys.sorted(by: {
            let calendar = $0.calendar ?? Calendar.autoupdatingCurrent
            let secondCalendar = $1.calendar ?? Calendar.autoupdatingCurrent
            if calendar != secondCalendar {
                // What do we do here?
                return false
            }
            guard let date = calendar.date(from: $0), let date2 = secondCalendar.date(from: $1) else { return false }
            return date < date2
        })

        self.activeDates = Set(appointmentsList.appointments.compactMap { key, value in
            if value.items.isEmpty { return nil }
            let calendar = key.calendar ?? Calendar.autoupdatingCurrent
            return calendar.date(from: key)
        })

        if let startDateComponents = sortedKeys.first,
           let endDateComponents = sortedKeys.last,
           let startDate = (startDateComponents.calendar ?? .autoupdatingCurrent).date(from: startDateComponents),
           let endDate = (endDateComponents.calendar ?? .autoupdatingCurrent).date(from: endDateComponents) {
            self.availableDateInterval = DateInterval(start: startDate, end: endDate)
        }

        let allAppointments = sortedKeys
            .compactMap {
                return appointmentsList.appointments[$0]
            }

        let displayable = allAppointments.reduce(TimelineDisplayable(sections: [], filters: [])) { partialResult, newDisplayable in
            return TimelineDisplayable(sections: partialResult.sections + [newDisplayable],
                                       filters: [])
        }

        self.timelineDisplayable = .found(displayable)
    }

    private func observeSelectedDate() {
        self.$selectedDate
            // Only listen to dates that are not nil
            .compactMap { date -> Date? in date }
            // We don't want to change the selected date if this is called as a result of user scrolling
            .filter { [weak self] date in date != self?.scrolledDate }
            // Use the main queue as we are going to animate the scroll to the ID we want
            .receive(on: DispatchQueue.main)
            // Find the section we want to scroll to and scroll to it
            .sink(receiveValue: { [weak self] selectedDate in
                let components = Calendar.autoupdatingCurrent.dateComponents([.year, .month, .day], from: selectedDate.midnightDate())
                guard let appointmentsList = self?.dateToTimelineDictionary.value?.value else { return }
                guard let displayable = appointmentsList.appointments[components] else { return }
                self?.scrollToID = displayable.id
                self?.scrolledDate = selectedDate
            })
            .store(in: &self.cancellables)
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
        self.appointmentsCancellable = self.adapter.getAppointmentsCalendar(selectedFilters: newFilters)
            .sink { [weak self] completion in
                switch completion {
                case .failure(let error):
                    self?.timelineDisplayable = .failed(ErrorDisplayable(error))
                case .finished:
                    break
                }
            } receiveValue: { [weak self] componentsResult in
                self?.isRefreshing = false
                self?.dateToTimelineDictionary.send(componentsResult)
                self?.filters = .found(componentsResult.value?.filters ?? [])
                self?.selectedFilters = componentsResult.value?.selectedFilters ?? [:]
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

    func didTapFilter() {
        self.router.presentAppointmentsFilters(filters: self.filters.value ?? [],
                                               selectedFilters: self.selectedFilters,
                                               onDone: { newFilters in
            // Get appointments again
            self.fetchTimelineDetails(newFilters: newFilters)
        })
    }

    func onSelectTimelineEntry(_ entry: TimelineDisplayable.Entry) {
        guard let action = entry.action else { return }
        self.handleActionType(action: action)
    }

    func shouldDisableDate(_ date: Date) -> Bool {
        let midnight = date.midnightDate()
        return !self.activeDates.contains(midnight)
    }

    func activityForDate(_ date: Date) -> UInt {
        let midnight = date.midnightDate()
        let components = Calendar.autoupdatingCurrent.dateComponents([.year, .month, .day], from: midnight)
        return self.dateToTimelineDictionary.value?.value?.numberOfIndicators[components] ?? 0
    }

    // To be used only from the view, when the selected date changes
    func updateSelectedDateOnCalendar(sectionID: UUID) {
        guard let appointments = self.dateToTimelineDictionary.value?.value?.appointments else { return }
        // We set the latest programmatic scrolled-to-date so we can filter out the auto-scroll
        // behaviour when the user is manually scrolling the appointments list.
        let element = appointments.first(where: { _, value in
            value.id == sectionID
        })?.key

        guard let date = element.map({ Calendar.autoupdatingCurrent.date(from: $0) }) else { return }
        self.scrolledDate = date
        if let date {
            self.selectedDate = date
        }
    }
}
