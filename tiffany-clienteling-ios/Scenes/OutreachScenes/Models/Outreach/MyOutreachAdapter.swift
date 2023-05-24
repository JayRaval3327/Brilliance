// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import Combine
import MaisonKit

/// A protocol to conform to to be able to retrieve outreach items
public protocol CustomOutreachAdapter {
    func getAssetLibrary() -> AnyPublisher<Result<ChooseAssetsDisplayable, ErrorDisplayable>, Error>
}
