// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Biodag
import Combine

public extension MenuAction {

    /// Creates a new `MenuAction` that will be used to send a virtual consultation link
    /// - Parameters:
    ///   - clientID: the ID of the client
    ///   - consultationTitle: The title that will be shown in the virtual consultation interface
    /// - Returns: an instance of `MenuAction` that will start a outreach scene.
    static func sendVirtualConsultationLink(clientID: String, consultationTitle: String?) -> MenuAction {
        @Inject var virtualConsultationAdapter: VirtualConsultationAdapter

        let title = MKLocalizedString("client360.actions.virtual-consultation-outreach.title",
                                      comment: "The title of the client 360 action for sending virtual consultation link through outreach")
        var cancellable: AnyCancellable?

        return MenuAction(accessibilityIdentifier: "send_virtual_consultation_link_action",
                          localizedTitle: title,
                          imageIdentifier: Self.buildIdentifier(withToken: "icon-video-chat"),
                          preferredPresentationStyle: .modal(embedInNavigationController: true, detents: [.medium(), .large()]),
                          routeDescriptorFactory: { actionTypeHandler in
            return OutreachSelectionRouteDescriptor(getOutreachActions: {
                virtualConsultationAdapter.getVirtualConsultationClientOutreachChannels(clientID: clientID)
            },
                                                    onCancel: { controller in
                controller.dismiss(animated: true)
            }, onItemSelected: { type, recipient, controller in
                let connectIDPublisher = virtualConsultationAdapter.createVirtualConsultationConnectID(externalID: clientID,
                                                                                                       title: consultationTitle,
                                                                                                       startTime: Date(),
                                                                                                       endTime: Date().addingTimeInterval(3600))
                cancellable = connectIDPublisher.sink(receiveCompletion: {_ in
                    cancellable = nil
                }, receiveValue: { result in
                    switch result {
                    case .success(let connectID):
                        actionTypeHandler.handleActionType?(self.presentTemplateSelection(clientID: clientID,
                                                                                          connectID: connectID,
                                                                                          type: type,
                                                                                          recipient: recipient,
                                                                                          actionTypeHandler: actionTypeHandler,
                                                                                          getTemplates: {
                            return virtualConsultationAdapter.getTemplates(connectID: connectID, clientID: clientID)
                        }))
                    case .failure(let failure):
                        ToastView.show(text: failure.localizedDescription, style: .error)
                    }
                })
                actionTypeHandler.onDone?(controller)
            })
        })
    }

    // swiftlint:disable:next function_parameter_count
    static func presentTemplateSelection(clientID: String,
                                         connectID: String,
                                         type: OutreachType,
                                         recipient: String?,
                                         actionTypeHandler: ActionTypeHandler,
                                         getTemplates: @escaping () -> AnyPublisher<Result<TemplatesDisplayable, ErrorDisplayable>, Error>) -> ActionType {
        return ActionType.routeDescriptorProvider(routeDescriptorFactory: {_ in
            let descriptor = TemplateSelectionRouteDescriptor(outreachFlowItem: OutreachFlowItem(clientID: clientID,
                                                                                                 type: type,
                                                                                                 recipient: recipient),
                                                              assetURLs: [],
                                                              getTemplates: getTemplates,
                                                              onDone: { controller, result in
                actionTypeHandler.onDone?(controller)
                let action = self.handleOutreachResult(result, connectID: connectID)
                if let action {
                    // This should be refined as it's a quick and dirty solution to conflictual dismiss/present
                    // Ex. adding a completion block to actionTypeHandler.onDone
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                        actionTypeHandler.handleActionType?(action)
                    }
                }
            })
            return descriptor
        }, preferredPresentationStyle: .modal)
    }

    static func handleOutreachResult(_ result: OutreachResult, connectID: String) -> ActionType? {
        @Inject var virtualConsultationAdapter: VirtualConsultationAdapter
        switch result.resultStatus {
        case .success:
            var cancellable: AnyCancellable?
            let publisher = virtualConsultationAdapter.createInteraction(interaction: OutreachInteractionCreation(result: result),
                                                                         connectID: connectID)
            cancellable = publisher.sink(receiveCompletion: { _ in
                cancellable = nil
            }, receiveValue: { _ in })
            Analytics.log(OutreachActionPerformedEvent(type: result.outreachType,
                                                       templateUsed: result.templateName))
            return ActionType.routeDescriptorProvider(routeDescriptorFactory: {_ in
                let descriptor = VirtualConsultationRouteDescriptor(connectID: connectID, onLeave: { controller in
                    controller.dismiss(animated: true)
                })
                return descriptor
            }, preferredPresentationStyle: .modal)
        case .failure:
            return nil
        case .cancelled:
            return nil
        }
    }
}
