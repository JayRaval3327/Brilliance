//  Copyright © 2024 LVMH. All rights reserved.

public protocol LandingPageRouter: ActionScenePresenterRouter {

}

final class DefaultLandingPageRouter: Router<LandingPageViewController>, LandingPageRouter, DefaultActionScenePresenterRouter {
}
