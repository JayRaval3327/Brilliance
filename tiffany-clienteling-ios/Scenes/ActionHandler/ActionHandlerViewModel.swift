//
//  ActionHandlerViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-12-11.
//

import MaisonKit

protocol ActionHandlerViewModel {

    var actionHandlingRouter: ActionScenePresenterRouter { get }

    func handleActionTypeAction(action: MenuAction)

    func handleActionType(action: ActionType)
}

extension ActionHandlerViewModel {
    func handleActionTypeAction(action: MenuAction) {
        self.handleActionType(action: action.type)
    }

    func handleActionType(action: ActionType) {
        switch action {
        case .actionExecutor(let action):
            action()
        case .routeDescriptorProvider(let sceneFactory, let preferredPresentationStyle):
            let factory: (ActionTypeHandler) -> RouteDescriptor = { actionTypeHandler in
                let handleActionTypeClosure: ((ActionType) -> Void)? = {
                    self.handleActionType(action: $0)
                }
                return sceneFactory(ActionTypeHandler(onDone: actionTypeHandler.onDone,
                                                      handleActionType: handleActionTypeClosure))
            }
            self.actionHandlingRouter.presentActionScene(factory: factory,
                                                         preferredPresentationStyle: preferredPresentationStyle)
        case .sceneProvider(let sceneFactory, let preferredPresentationStyle):
            let factory: (ActionTypeHandler) -> AnyScene = { actionTypeHandler in
                let handleActionTypeClosure: ((ActionType) -> Void)? = {
                    self.handleActionType(action: $0)
                }
                return sceneFactory(ActionTypeHandler(onDone: actionTypeHandler.onDone,
                                                      handleActionType: handleActionTypeClosure))
            }
            self.actionHandlingRouter.presentActionScene(factory: factory,
                                                         preferredPresentationStyle: preferredPresentationStyle)
        }
    }
}

