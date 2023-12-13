//  Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI
import BambuserLiveShoppingOnetoOne
import MaisonKitUI

struct VirtualConsultationView: View {

    @ObservedObject private var viewModel: VirtualConsultationViewModel
    @StateObject private var agentContext = LiveShoppingAgentContext.shared

    @State private var isLoadingInitialCallUI = true

    init(viewModel: VirtualConsultationViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        ResultStateViewBuilder(result: self.viewModel.configuration)
            .buildContent { configuration in
                ZStack {
                    if self.isLoadingInitialCallUI {
                        VirtualConsultationLoadingView()
                    }
                    // Only render `LiveShoppingAgent` when not in minimized state.
                    if !self.agentContext.isMinimized {
                        self.buildAgentView(configuration: configuration)
                            .hidden(self.isLoadingInitialCallUI)
                    }
                }
            }
            .onAppear {
                guard let agentView = self.agentContext.agentView else { return }
                agentView.eventHandler = { event in
                    if event == .previewStarted || event == .unauthorized {
                        self.isLoadingInitialCallUI = false
                    }
                    self.viewModel.handleVCEvents(event)
                }
            }
            .edgesIgnoringSafeArea(.bottom)
            .alert(alertContext: self.$viewModel.alertContext)
    }

    private func buildAgentView(configuration: VirtualConsultationConfiguration) -> some View {
        if let agent = self.agentContext.agent { return agent }
        var agent = LiveShoppingAgent(region: configuration.region,
                                      organisationId: configuration.organizationID,
                                      connectId: self.viewModel.connectID,
                                      enableSSO: configuration.enableSSO)
        agent.tapToMaximize = true
        agent.minimizedSize = CGSize(width: 180, height: 320)
        agent.minimizedOrigin = .bottomRight
        return agent
    }
}

private struct VirtualConsultationLoadingView: View {
    var body: some View {
        GeometryReader { proxy in
            VStack {
                VStack(spacing: 20) {
                    Group {
                        Text.title("Customer name")
                        Text.body("Loading customer data")
                        Text.title("Email")
                        Text.body("example@example.com")
                        Text.title("Details")
                        Text.body("Scheduled a few seconds ago")
                    }.frame(maxWidth: .infinity, alignment: .leading)
                    Spacer()
                }
                .padding(.top, 20)
                .frame(height: proxy.size.height/2)
                VStack {
                    Rectangle()
                        .fill(.gray)
                        .frame(maxWidth: proxy.size.width/2, maxHeight: proxy.size.height/2.5)
                        .cornerRadius(10)
                    Text.subtitle("You are signed in as")
                    Button(title: "Join now", isLoading: false, expandHorizontally: false, action: { })
                        .buttonStyle(.secondary)
                }
            }.padding()
        }
        .redacted(reason: .placeholder)
    }
}
