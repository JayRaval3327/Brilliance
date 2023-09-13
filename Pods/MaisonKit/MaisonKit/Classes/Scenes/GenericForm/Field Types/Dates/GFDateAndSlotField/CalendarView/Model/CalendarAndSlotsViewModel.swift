// Copyright © 2021 LVMH. All rights reserved.

import Combine

struct CalendarSlotsSection: Identifiable {
    let id: String
    let title: String
    let slots: [CalendarSlot]
}

final class CalendarAndSlotsViewModel: ObservableObject {

    private enum Labels {
        static let morningLabel = MKLocalizedString("calendar.slots.morning.title",
                                                    comment: "The morning section title to mention the avaliable morning slots in the calendar")
        static let afternoonLabel = MKLocalizedString("calendar.slots.afternoon.title",
                                                      comment: "The afternoon section title to mention the avaliable afternoon slots in the calendar")
    }

    let pageTitle: String
    let getAvailableSlots: (Date) -> CalendarSlotsDisplayable
    let shouldDisableDate: ((Date) -> Bool)?
    let availableDateInterval: DateInterval
    let onDismiss: () -> Void
    private let _onDone: (DateAndSlot?) -> Void

    /// `selectedSlots` represents the currently selected calendar slots.
    @Published var selectedSlots: [CalendarSlot] = []
    @Published var selectedDate: Date = Date()
    private var selectedDateAndSlot: DateAndSlot?

    private(set) var availableSlots: [CalendarSlotsSection] = []
    private var cancellables = Set<AnyCancellable>()

    init(selectedDateAndSlot: DateAndSlot?,
         pageTitle: String,
         getAvailableSlots: @escaping (Date) -> CalendarSlotsDisplayable,
         shouldDisableDate: ((Date) -> Bool)?,
         availableDateInterval: DateInterval,
         onDismiss: @escaping () -> Void,
         onDone: @escaping ((DateAndSlot?) -> Void)) {
        self.pageTitle = pageTitle
        self.getAvailableSlots = getAvailableSlots
        self.shouldDisableDate = shouldDisableDate
        self.availableDateInterval = availableDateInterval
        self.onDismiss = onDismiss
        self._onDone = onDone

        self.$selectedDate
            .map { $0.midnightDate() }
            .sink { [weak self] date in
                self?.setAvailableSlots(for: date)
            }.store(in: &self.cancellables)

        self.selectedDate = selectedDateAndSlot?.date ?? Calendar.current.startOfDay(for: Date())
        self.selectedDateAndSlot = selectedDateAndSlot
        self.setDefaultSelectedSlots()
    }

     private func setDefaultSelectedSlots() {
        guard let selectedDateAndSlot else { return }
        self.selectedSlots = self.availableSlots.flatMap { $0.slots }.filter { slot in
            (slot.startTime >= selectedDateAndSlot.slot.startTime) && (slot.endTime <= selectedDateAndSlot.slot.endTime)
        }
    }

    func getNumberOfIndicators(for date: Date) -> UInt {
        self.getAvailableSlots(date).numberOfIndicators
    }

    func onDone() {
        if self.selectedDateAndSlot?.date == self.selectedDate {
            self._onDone(self.selectedDateAndSlot)
        } else {
            self._onDone(nil)
        }
    }

    private func setAvailableSlots(for date: Date?) {
        guard let date else { return }

        var slots = self.getAvailableSlots(date).slots
        slots.sort { $0.startTime < $1.startTime }
        let afternoon = date.addingTimeInterval(12*60*60)
        let morningSlots: [CalendarSlot]
        let afternoonSlots: [CalendarSlot]

        if let afternoonIndex = slots.firstIndex(where: { $0.startTime >= afternoon }) {
            if afternoonIndex == 0 {
                morningSlots = []
                afternoonSlots = slots
            } else {
                morningSlots = Array(slots.prefix(afternoonIndex))
                afternoonSlots = Array(slots.suffix(slots.count - afternoonIndex))
            }
        } else {
            morningSlots = slots
            afternoonSlots = []
        }

        var sections: [CalendarSlotsSection] = []
        if !morningSlots.isEmpty {
            sections.append(CalendarSlotsSection(id: "morning",
                                                 title: Labels.morningLabel,
                                                 slots: morningSlots))
        }
        if !afternoonSlots.isEmpty {
            sections.append(CalendarSlotsSection(id: "afternoon",
                                                 title: Labels.afternoonLabel,
                                                 slots: afternoonSlots))
        }

        self.availableSlots = sections
    }

    private func setSelectedDateAndSlot() {
        self.selectedSlots.sort { $0.startTime < $1.startTime }
        if let firstSlot = self.selectedSlots.first,
            let lastSlot = self.selectedSlots.last {
            let selectedSlot = CalendarSlot(startTime: firstSlot.startTime, endTime: lastSlot.endTime)
            self.selectedDateAndSlot = .init(date: self.selectedDate, slot: selectedSlot)
        } else {
            self.selectedDateAndSlot = nil
        }
    }

    func toggleSlotSelection(_ slot: CalendarSlot) {
        if self.selectedSlots.contains(slot) {
            self.handleDeselection(slot)
        } else {
            self.handleSelection(slot)
        }
    }

    private func handleDeselection(_ slot: CalendarSlot) {
        if let firstSlot = self.selectedSlots.first, let lastSlot = self.selectedSlots.last {
            if slot == firstSlot || slot == lastSlot {
                self.selectedSlots.removeAll { $0 == slot }
            } else {
                self.selectedSlots = [slot]
            }
        }
        self.setSelectedDateAndSlot()
    }

    private func handleSelection(_ slot: CalendarSlot) {
        if let firstSlot = self.selectedSlots.first, let lastSlot = self.selectedSlots.last {
            if slot.startTime != lastSlot.endTime && slot.endTime != firstSlot.startTime {
                self.selectedSlots.removeAll()
            }
        }
        self.selectedSlots.append(slot)
        self.setSelectedDateAndSlot()
    }

    func isFirstOrLastSelectedSlot(slot: CalendarSlot) -> Bool {
        return slot == self.selectedSlots.first || slot == self.selectedSlots.last
    }
}
