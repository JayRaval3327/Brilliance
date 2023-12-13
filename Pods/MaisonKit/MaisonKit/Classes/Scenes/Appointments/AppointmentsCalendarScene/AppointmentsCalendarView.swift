// Copyright © 2022 LVMH. All rights reserved.

import SwiftUI
import Combine
import StylableSwiftUI
import MaisonKitUI

struct AppointmentsCalendarView: View {

    private enum Labels {
        static let filtersButtonTitle = MKLocalizedString("appointments-calendar.toolbar.filters.title",
                                                          comment: "The title for the filters button in appointments calendar toolbar")

        static let emptyTitle = MKLocalizedString("appointments-calendar.timeline.empty.title",
                                                  comment: "The title for the empty state in the appointments calendar view")
        static let emptySubtitle = MKLocalizedString("appointments-calendar.timeline.empty.subtitle",
                                                     comment: "The subtitle for the empty state in the appointments calendar view")
        static let todayButtonTitle = MKLocalizedString("calendar.todayButton.title",
                                                        comment: "Title for today button in calendar view")
    }

    private enum AccessibilityIdentifiers {
        static let appointmentsList = "appointments_list"
    }

    private enum Constants {
        static let animationDuration: CGFloat = 0.3
    }

    @ObservedObject private var viewModel: AppointmentsCalendarViewModel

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

    init(viewModel: AppointmentsCalendarViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        self.filterToolbar
        GeometryReader { geoProxy in
            ScrollViewReader { scrollProxy in
                ScrollView {
                    LazyVStack(spacing: 0, pinnedViews: [.sectionHeaders]) {
                        Section(content: {
                            TimelineView(timelineInfo: self.viewModel.timelineDisplayable,
                                         selectedFilters: .constant([]),
                                         filterTapped: { _ in },
                                         onSelectTimelineEntry: self.viewModel.onSelectTimelineEntry(_:),
                                         emptyDataModel: self.emptyViewModel,
                                         actionButtonData: ButtonData(label: GeneralErrorLabel.retryButtonTitle,
                                                                      icon: "icon-retry",
                                                                      action: {
                                             self.viewModel.fetchTimelineDetails(newFilters: [:])
                                         }),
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
                    self.isWeek = true
                    // When tapping on a date we should change to week view and to scroll to the relevant date.
                    // Changing to week view affects the scroll so we have to wait until it finishs the week view animation so we can know the point to scroll to.
                    // Probably there is a better way to do it. For example to put the calendar out of the scroll.
                    DispatchQueue.main.asyncAfter(deadline: .now() + Constants.animationDuration, execute: {
                        withAnimation(.easeOut(duration: Constants.animationDuration)) {
                            let yValue = (self.calendarTotalHeight / geoProxy.size.height)
                            scrollProxy.scrollTo(id, anchor: UnitPoint(x: 0, y: yValue))
                        }
                        DispatchQueue.main.asyncAfter(deadline: .now() + Constants.animationDuration, execute: {
                            self.isScrolling = false
                        })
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
        SearchToolbar(title: "") {
            ToolbarButton(title: Labels.filtersButtonTitle,
                          icon: .styledImage(identifier: "icon-filters"),
                          onTap: self.viewModel.didTapFilter)
        }
        .addStyledRowDivider()
    }

    private var emptyViewModel: AuxiliaryViewModel {
        return AuxiliaryViewModel(imageSource: .styledImage(identifier: "icon-lrg-appointment-booking"),
                                  title: Labels.emptyTitle,
                                  subtitle: Labels.emptySubtitle)
    }
}
