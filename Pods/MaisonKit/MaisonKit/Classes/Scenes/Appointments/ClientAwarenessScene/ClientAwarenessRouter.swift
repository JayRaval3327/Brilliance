// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public protocol ClientAwarenessRouter: OutreachFlowPresentingRouter, GenericFormRouter {

}

final class DefaultClientAwarenessRouter: Router<ClientAwarenessViewController>, ClientAwarenessRouter, DefaultGenericFormPresenterRouter {

}
