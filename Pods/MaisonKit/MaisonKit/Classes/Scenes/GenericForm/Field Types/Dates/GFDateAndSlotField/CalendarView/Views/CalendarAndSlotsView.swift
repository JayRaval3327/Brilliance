// Copyright © 2021 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI

/// Styled calendar and slots view. support monthly and weekly mode.
struct CalendarAndSlotsView: View {

    private enum Labels {
        static let emptyTitle = MKLocalizedString("calendar.slots.empty.title",
                                                  comment: "Empty view title when there are no calendar slots available")
        static let emptySubtitle = MKLocalizedString("calendar.slots.empty.subtitle",
                                                     comment: "Empty view subtitle when there are no calendar slots available")
        static let busy = MKLocalizedString("calendar.slots.tag.busy",
                                            comment: "This text is shown in a time slot element and tells in a word the user that the sellor is already busy on that specific slot")
        static let todayButtonTitle = MKLocalizedString("calendar.todayButton.title",
                                                        comment: "Title for today button in calendar view")
    }

    @ObservedObject private var viewModel: CalendarAndSlotsViewModel

    @State private var isWeek: Bool = true

    public init(viewModel: CalendarAndSlotsViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        VStack(spacing: 0) {
            self.buildCalendar()
            if self.viewModel.availableSlots.isEmpty {
                AuxiliaryView(viewModel: AuxiliaryViewModel(imageSource: .styledImage(identifier: "icon-lrg-appointment-booking"),
                                                            title: Labels.emptyTitle,
                                                            subtitle: Labels.emptySubtitle))
            } else {
                ScrollView {
                    self.buildSlots().background {
                        GeometryReader { proxy in
                            Color.clear
                                .onChange(of: proxy.frame(in: .named("scrollViewSpace")), perform: { _ in
                                    if self.isWeek {
                                        self.isWeek = true
                                    }
                                })
                        }
                    }
                    .padding(.vertical, 10)
                    .padding(.horizontal)
                }.coordinateSpace(name: "scrollViewSpace")
            }
        }
        .accessibilityIdentifier("slots_container")
        .animation(.easeOut, value: self.isWeek)
        .onChange(of: self.viewModel.selectedDate, perform: {_ in
            self.isWeek = true
        })
        .style("background")
        .edgesIgnoringSafeArea(.bottom)
    }

    private func buildCalendar() -> some View {
        FormGroup {
            FormField(showDivider: false) {
                MaisonKitUI.CalendarView(todayButtonTitle: Labels.todayButtonTitle,
                                         isWeek: self.$isWeek,
                                         dateInterval: .constant(self.viewModel.availableDateInterval),
                                         isDateActive: { date in
                    return !(self.viewModel.shouldDisableDate?(date) ?? false)
                },
                                         activityForDate: self.viewModel.getNumberOfIndicators(for:),
                                         selectedDate: self.$viewModel.selectedDate,
                                         showDivider: false)
                .accessibilityIdentifier("calendar")
                .padding(.horizontal, 10)
            }
            .style("background")
            .padding(.top)
            .padding(.horizontal)
        }
    }

    private func buildSlots() -> some View {
        LazyVStack(spacing: 10) {
            ForEach(self.viewModel.availableSlots.indices, id: \.self) { sectionIndex in
                Divider(title: self.viewModel.availableSlots[sectionIndex].title)
                ForEach(self.viewModel.availableSlots[sectionIndex].slots.indices, id: \.self) { index in
                    let slot = self.viewModel.availableSlots[sectionIndex].slots[index]
                    self.buildSlot(slot: slot,
                                   accessibilityIdentifier: "slot_\(sectionIndex)\(index)")
                }
            }
        }
    }

    private func buildSlot(slot: CalendarSlot, accessibilityIdentifier: String) -> some View {
        ButtonLabel(title: DateFormatter.shortTimeRangeFormatter.string(from: slot.startTime, to: slot.endTime),
                    tag: slot.availability == .busy ? Labels.busy : nil,
                    onTap: {
            self.viewModel.toggleSlotSelection(slot)
            self.isWeek = true
        },
                    variant: self.getSlotVariant(for: slot))
        .accessibilityIdentifier(accessibilityIdentifier)
        .disabled(slot.availability == .blocked)
    }

    private func isSelected(_ slot: CalendarSlot) -> Bool {
        self.viewModel.selectedSlots.contains(slot)
    }

    private func getSlotVariant(for slot: CalendarSlot) -> ButtonLabelVariant? {
        if slot.availability == .blocked {
            return .disabled
        } else {
            if self.viewModel.isFirstOrLastSelectedSlot(slot: slot) {
                return self.isSelected(slot) ? .focused : nil
            } else {
                return self.isSelected(slot) ? .highlighted : nil
            }
        }
    }
}
