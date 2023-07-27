// Copyright © 2022 LVMH. All rights reserved.

import SwiftUI
import Combine
import StylableSwiftUI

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
    }

    private enum Constants {
        static let animationDuration: CGFloat = 0.3
    }

    @ObservedObject private var viewModel: AppointmentsViewModel

    @State private var calendarHeight: CGFloat = 260
    @State private var totalHeight: CGFloat = 260
    @State private var isCalendarExpanded = false
    // A local variable to disable updating the selected date if we are currently scrolling programmatically
    @State private var isScrolling = false
    // This is the frame of the "marker" view that we use to decide which section
    // is currently at the top of the appointment list
    @State private var zoneFrame: CGRect = .zero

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
                                         elementScrolled: { newRect, section in
                                if self.isScrolling { return }
                                if newRect.intersects(self.zoneFrame) {
                                    self.viewModel.updateSelectedDateOnCalendar(sectionID: section.id)
                                }
                            })
                        }, header: {
                            ZStack(alignment: .bottom) {
                                self.calendar
                                self.marker
                            }
                        })
                        .style("background")
                        .padding(.horizontal)
                        Spacer()
                    }
                }
                .animation(.easeOut, value: self.calendarHeight)
                .onReceive(self.viewModel.$scrollToID) { id in
                    self.isScrolling = true
                    // There is no way to currently chain animations in SwiftUI
                    // so we use a delay but only if the calendar was expanded.
                    let wasCalendarExpanded = self.isCalendarExpanded
                    self.isCalendarExpanded = false
                    DispatchQueue.main.asyncAfter(deadline: .now() + (wasCalendarExpanded ? 0.4 : 0)) { // animation duration in FSCalendar is 0.3
                        withAnimation(.easeOut(duration: Constants.animationDuration)) {
                            let yValue = (self.totalHeight/geoProxy.size.height)
                            scrollProxy.scrollTo(id, anchor: UnitPoint(x: 0, y: yValue))
                        }
                    }

                    DispatchQueue.main.asyncAfter(deadline: .now() + Constants.animationDuration, execute: {
                        self.isScrolling = false
                    })
                }
            }
        }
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
        CalendarView(selectedDate: self.$viewModel.selectedDate,
                     calendarHeight: self.$calendarHeight,
                     shouldDisableDate: self.viewModel.shouldDisableDate,
                     isCalendarExpanded: self.$isCalendarExpanded)
        .environment(\.refreshPublisher, self.viewModel.refreshCalendarPublisher)
        .addStyledRowDivider()
        .padding(.top)
        .background(GeometryReader { proxy in Color.clear.onChange(of: self.calendarHeight) { _ in
            self.totalHeight = proxy.size.height
        }})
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
