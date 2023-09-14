// Copyright © 2022 LVMH. All rights reserved.

import SwiftUI
import Combine
import StylableSwiftUI
import MaisonKitUI

struct AppointmentsView: View {

    private enum Labels {
        // swiftlint:disable line_length
        static let toolbarTitle = MKLocalizedString("appointments.toolbar.title",
                                                    comment: "The title for the appointments toolbar. This value is shown in an appointments screen where the appointments for the whole store are shown. The user can filter by customer advisor and then this text would change to the advisor's name. So this value means we are searching the whole store.")
        // swiftlint:enable line_length
        static let filtersButtonTitle = MKLocalizedString("appointments.toolbar.filters.title",
                                                          comment: "The title for the filters button in appointments toolbar")

        static let emptyTitle = MKLocalizedString("appointments.timeline.empty.title",
                                                  comment: "The title for the empty state in the appointments view")
        static let emptySubtitle = MKLocalizedString("appointments.timeline.empty.subtitle",
                                                     comment: "The subtitle for the empty state in the appointments view")
        static let todayButtonTitle = MKLocalizedString("calendar.todayButton.title",
                                                        comment: "Title for today button in calendar view")
    }

    private enum AccessibilityIdentifiers {
        static let appointmentsList = "appointments_list"
    }

    private enum Constants {
        static let animationDuration: CGFloat = 0.3
    }

    @ObservedObject private var viewModel: AppointmentsViewModel

    // We hold on to the total height of the calendar so we are able to
    // work out the amount that needs scrolled when the user changes selected date
    @State private var calendarTotalHeight: CGFloat = 1
    // A local variable to disable updating the selected date if we are currently scrolling programmatically
    @State private var isScrolling = false
    // This is the frame of the "marker" view that we use to decide which section
    // is currently at the top of the appointment list
    @State private var zoneFrame: CGRect = .zero
    // Defines whether the appointments calendar is in week view or monthly view
    @State private var isWeek: Bool = true

    init(viewModel: AppointmentsViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        GeometryReader { geoProxy in
            ScrollViewReader { scrollProxy in
                ScrollView {
                    LazyVStack(spacing: 0, pinnedViews: [.sectionHeaders]) {
                        self.filterToolbar
                        Section(content: {
                            TimelineView(timelineInfo: self.viewModel.timelineDisplayable,
                                         selectedFilters: .constant([]),
                                         filterTapped: { _ in },
                                         onSelectTimelineEntry: self.viewModel.onSelectTimelineEntry(_:),
                                         emptyDataModel: self.emptyViewModel,
                                         elementScrolled: { newRect, section in
                                if self.isScrolling { return }
                                if newRect.intersects(self.zoneFrame) {
                                    self.viewModel.updateSelectedDateOnCalendar(sectionID: section.id)
                                }
                            })
                            .padding(.horizontal)
                        }, header: {
                            // Align the marker to the bottom of the calendar
                            // so when we scsroll we can select the correct date
                            ZStack(alignment: .bottom) {
                                self.calendar
                                self.marker
                            }
                        })
                        .style("background")
                        Spacer()
                    }
                }
                .accessibilityIdentifier(AccessibilityIdentifiers.appointmentsList)
                .onReceive(self.viewModel.$scrollToID) { id in
                    self.isScrolling = true
                    withAnimation(.easeOut(duration: Constants.animationDuration)) {
                        let yValue = (self.calendarTotalHeight / geoProxy.size.height)
                        scrollProxy.scrollTo(id, anchor: UnitPoint(x: 0, y: yValue))
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + Constants.animationDuration, execute: {
                        self.isScrolling = false
                    })
                }
            }
        }
        .animation(.easeOut(duration: Constants.animationDuration), value: self.isWeek)
    }

    // This view is used to mark the frame where views that are scrolled in the timeline
    // intersect with to decide what date is currently selected
    @ViewBuilder
    private var marker: some View {
        Color.clear.frame(height: 1)
            .background {
                GeometryReader { proxy in
                    Color.clear.onChange(of: proxy.frame(in: .global), perform: { newFrame in
                        self.zoneFrame = newFrame
                    })
                }
            }
    }

    @ViewBuilder
    private var calendar: some View {
        MaisonKitUI.CalendarView(todayButtonTitle: Labels.todayButtonTitle,
                                 isWeek: self.$isWeek,
                                 dateInterval: self.$viewModel.availableDateInterval,
                                 isDateActive: { date in
            return !self.viewModel.shouldDisableDate(date)
        },
                                 activityForDate: self.viewModel.activityForDate(_:),
                                 selectedDate: self.$viewModel.selectedDate,
                                 showDivider: false)
        .padding(.horizontal)
        .padding(.vertical, 4)
        .addStyledRowDivider()
        .background(self.calendarBackground)
    }

    @ViewBuilder
    private var calendarBackground: some View {
        GeometryReader { proxy in
            Color.clear
                .onChange(of: proxy.size) { size in
                    self.calendarTotalHeight = size.height
                }
        }
    }

    @ViewBuilder
    private var filterToolbar: some View {
        ResultStateViewBuilder(result: self.viewModel.filters)
            .setLoadingView {
                self.filterView
            }
            .setEmptyView { }
            .buildContent { _ in
                self.filterView
            }
    }

    @ViewBuilder
    private var filterView: some View {
        SearchToolbarView(title: Labels.toolbarTitle,
                          utilityViews: {
            StyledButton(buttonData: ButtonData(label: Labels.filtersButtonTitle,
                                                icon: "icon-filters",
                                                iconPosition: .leading,
                                                action: self.viewModel.didTapFilter),
                         style: "button-toolbar",
                         iconSize: .medium)
        })
        .addStyledRowDivider()
    }

    private var emptyViewModel: AuxiliaryViewModel {
        return AuxiliaryViewModel(imageSource: .styledImage(identifier: "icon-lrg-appointment-booking"),
                                  title: Labels.emptyTitle,
                                  subtitle: Labels.emptySubtitle)
    }
}
