//  Copyright © 2023 LVMH. All rights reserved.

/// The router for the home `Scene`
public protocol HomeRouter: ActionScenePresenterRouter {

}

final class DefaultHomeRouter: Router<HomeViewController>, HomeRouter, DefaultActionScenePresenterRouter {

}
