// Copyright © 2022 LVMH. All rights reserved.

import Foundation

/// The router used for the share data scene
public protocol ShareDataRouter: OutreachFlowPresentingRouter { }

final class DefaultShareDataRouter: Router<ShareDataViewController>, ShareDataRouter { }
