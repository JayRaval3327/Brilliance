// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Biodag
import Combine

public extension MenuAction {

    /// Creates a new `MenuAction` that will be used to send a virtual consultation link
    /// - Parameters:
    ///   - clientId: the ID of the client
    ///   - clientName: _optional_. the name of the client
    ///   - getOutreachChannels: The method that the action will use to get the specific Outreach Channels
    ///   - getTemplates: The method that the action will use to get the specific Templates
    /// - Returns: an instance of `MenuAction` that will start a outreach scene.
    static func sendVirtualConsultationLink(clientId: String,
                                            clientName: String?,
                                            getOutreachChannels: @escaping () -> AnyPublisher<Result<OutreachSelectionDisplayable, ErrorDisplayable>, Error>,
                                            getTemplates: @escaping () -> AnyPublisher<Result<TemplatesDisplayable, ErrorDisplayable>, Error>
    ) -> MenuAction {

        let title = MKLocalizedString("client360.actions.virtual-consultation-outreach.title",
                                      comment: "The title of the client 360 action for sending virtual consultation link through outreach")

        return MenuAction(accessibilityIdentifier: "send_virtual_consultation_link_action",
                          localizedTitle: title,
                          imageIdentifier: Self.buildIdentifier(withToken: "icon-info"),
                          preferredPresentationStyle: .modal(embedInNavigationController: true, detents: [.medium(), .large()]),
                          routeDescriptorFactory: { actionTypeHandler in
            return OutreachSelectionRouteDescriptor(getOutreachActions: getOutreachChannels,
                                                    onCancel: { controller in
                controller.dismiss(animated: true)
            }, onItemSelected: { type, recipient, controller in
                actionTypeHandler.onDone?(controller)
                actionTypeHandler.handleActionType?(self.presentTemplateSelection(clientId: clientId,
                                                                                  type: type,
                                                                                  recipient: recipient,
                                                                                  getTemplates: getTemplates))
            })
        })
    }

    static func presentTemplateSelection(clientId: String,
                                         type: OutreachType,
                                         recipient: String?,
                                         getTemplates: @escaping () -> AnyPublisher<Result<TemplatesDisplayable, ErrorDisplayable>, Error>
    ) -> ActionType {
        return ActionType.routeDescriptorProvider(routeDescriptorFactory: { actionTypeHandler in
            let descriptor = TemplateSelectionRouteDescriptor(outreachFlowItem: OutreachFlowItem(clientID: clientId,
                                                                                                 type: type,
                                                                                                 recipient: recipient),
                                                              assetURLs: [],
                                                              getTemplates: getTemplates,
                                                              onDone: { controller, result in
                actionTypeHandler.onDone?(controller)
                actionTypeHandler.handleActionType?(self.handleOutreachResult(result))
            })
            return descriptor
        }, preferredPresentationStyle: .modal)
    }

    static func handleOutreachResult(_ result: OutreachResult) -> ActionType {
        return ActionType.actionExecutor(action: {
            switch result.resultStatus {
            case .success:
                // Create an Outreach Interaction Object to send to the server
                // let interaction = OutreachInteractionCreation(result: result)
                // Then Call the server to create The Interaction
                Analytics.log(OutreachActionPerformedEvent(type: result.outreachType,
                                                           templateUsed: result.templateName))
            case .failure:
                // Log analytics?
                break
            case .cancelled:
                // Do nothing
                break
            }
        })
    }
}
