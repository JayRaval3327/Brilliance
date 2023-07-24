// Copyright © 2021 LVMH. All rights reserved.

import SwiftUI

/// Styled calendar and slots view. support monthly and weekly mode.
struct CalendarAndSlotsView: View {

    private enum Labels {
        static let emptyTitle = MKLocalizedString("calendar.slots.empty.title",
                                                  comment: "Empty view title when there are no calendar slots available")
        static let emptySubtitle = MKLocalizedString("calendar.slots.empty.subtitle",
                                                     comment: "Empty view subtitle when there are no calendar slots available")
    }

    @State private var calendarHeight: CGFloat = 300
    @State private var isCalendarExpanded = false
    @Binding private var selectedDate: Date?
    /// `selectedSlot` is a single slot that will manged and passed into the view.
    /// I will hold the interval of slot which the startdate will be the start time of the first slot and end date will be the endtime of the last slot.
    @Binding private var selectedSlot: CalendarSlot?
    private let availableSlots: [CalendarSlot]
    /// `selectedSlots` represents the currently selected calendar slots.
    ///  `@State`  allows the view to track and update the selected slots internally.
    @State private var selectedSlots: [CalendarSlot] = []
    private let shouldDisableDate: ((Date) -> Bool)?

    /// Creates an instance of `CalendarAndSlotsView`
    /// - Parameters:
    ///   - selectedDate: Binded date to be selected on the calendar
    ///   - selectedSlot: Binded calendar slot to be selected
    ///   - availableSlots: Available slots to be shown on a specific date
    ///   - shouldDisableDate: Optional function to decide which date should be disabled
    init(selectedDate: Binding<Date?>,
         selectedSlot: Binding<CalendarSlot?>,
         availableSlots: [CalendarSlot],
         shouldDisableDate: ((Date) -> Bool)? = nil) {
        self._selectedDate = selectedDate
        self._selectedSlot = selectedSlot
        self.availableSlots = availableSlots
        self.shouldDisableDate = shouldDisableDate
    }

    var body: some View {
        VStack(spacing: 0) {
            CalendarView(selectedDate: self.$selectedDate,
                         calendarHeight: self.$calendarHeight,
                         shouldDisableDate: self.shouldDisableDate,
                         isCalendarExpanded: self.$isCalendarExpanded)
            .addStyledRowDivider()
            .padding(.top)
            .padding(.horizontal)
            if self.availableSlots.isEmpty {
                AuxiliaryView(viewModel: AuxiliaryViewModel(imageSource: .styledImage(identifier: "icon-lrg-appointment-booking"),
                                                            title: Labels.emptyTitle,
                                                            subtitle: Labels.emptySubtitle))
            } else {
                ScrollView {
                    LazyVStack(spacing: 10) {
                        ForEach(self.availableSlots) { slot in
                            self.buildSlot(slot: slot)
                        }
                    }.background {
                        GeometryReader { proxy in
                            Color.clear
                                .onChange(of: proxy.frame(in: .named("scrollViewSpace")), perform: {_ in
                                    if self.isCalendarExpanded {
                                        self.isCalendarExpanded = false
                                    }
                                })
                        }
                    }
                    .padding(.vertical, 10)
                    .padding(.horizontal)
                }.coordinateSpace(name: "scrollViewSpace")
            }
        }
        .animation(.easeOut, value: self.calendarHeight)
        .onChange(of: self.selectedDate, perform: {_ in
            self.isCalendarExpanded = false
        })
        .style("background")
    }

    @ViewBuilder
    private func buildSlot(slot: CalendarSlot) -> some View {
        StyledButton.fullWidthPaddedButton(
            data: ButtonData(
                label: DateFormatter.shortTimeRangeFormatter.string(from: slot.startTime, to: slot.endTime),
                action: {
                    self.toggleSlotSelection(slot)
                }
            ),
            style: self.isSelected(slot) ? .primary : .secondary
        )
    }

    private func toggleSlotSelection(_ slot: CalendarSlot) {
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
        self.updateSelectedSlot()
    }

    private func handleSelection(_ slot: CalendarSlot) {
        if let firstSlot = self.selectedSlots.first, let lastSlot = self.selectedSlots.last {
            if slot.startTime != lastSlot.endTime && slot.endTime != firstSlot.startTime {
                self.selectedSlots.removeAll()
            }
        }
        self.selectedSlots.append(slot)
        self.updateSelectedSlot()
    }

    private func isSelected(_ slot: CalendarSlot) -> Bool {
        self.selectedSlots.contains(slot)
    }

    private func updateSelectedSlot() {
        self.selectedSlots = self.selectedSlots.sorted(by: { slot1, slot2 in
            slot1.startTime < slot2.startTime
        })
        if let firstSlot = self.selectedSlots.first, let lastSlot = self.selectedSlots.last {
            self.selectedSlot = CalendarSlot(startTime: firstSlot.startTime, endTime: lastSlot.endTime)
        }
        self.isCalendarExpanded = false
    }
}
