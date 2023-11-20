// 
//  OutreachAssetSelectionViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 22/05/2023.
//

import Combine
import MaisonKit
import Biodag

extension AssetsItem {
    var assetURL: URL? {
        switch asset {
        case .video(.url(let url), _):
            return url
        case .image(.url(let url)):
            return url
        case .gif(let url):
            return url
        default:
            return nil
        }
    }
}

final class OutreachAssetSelectionViewModel: ObservableObject {

    @Inject private var adapter: AssetSelectionAdapter
    private let onDone: ([AssetsItem]) -> Void
    
    @Published var assetsToggledOff: Bool = false
    @Published private(set) var assets: ResultState<AssetsDisplayable, ErrorDisplayable> = .waiting
    @Published var selectedAssetId: AssetsItemID?
    
    private var offSwitchCanellable: AnyCancellable?
    
    init(onDone: @escaping ([AssetsItem]) -> Void) {
        self.onDone = onDone
        self.listenToChanges()
    }
    
    private func listenToChanges() {
        self.offSwitchCanellable = self.$assetsToggledOff
            .sink { [weak self] isOff in
                if isOff {
                    self?.selectedAssetId = nil
                }
            }
        
        self.$selectedAssetId
            .compactMap { id in
                return id.map { _ in false } ?? nil
            }
            .assign(to: &self.$assetsToggledOff)
    }

    func fetchAssets() {
        self.adapter.getAssetLibrary()
            .handleEvents(receiveSubscription: { [weak self] _ in
                self?.assets = .loading(.loadingDisplayable)
            })
            .mapErrorToResult { .failure(ErrorDisplayable($0)) }
            .map(ResultState.fromResult)
            .assign(to: &self.$assets)
    }
    
    func didSelect(item: AssetsItem) {
        self.selectedAssetId = item.id
    }
    
    func logViewAnalytics() {
        Analytics.log(OutreachAssetSelectionViewedEvent())
    }
    
    func didTapNext() {
        guard let displayable = self.assets.value,
              let selectedAsset = displayable.assets.first(where: self.isItemSelected) else {
            return self.onDone([])
        }
        self.onDone([selectedAsset])
    }
    
    func isItemSelected(_ item: AssetsItem) -> Bool {
        return self.selectedAssetId == item.id
    }
}

extension ResultState {
    static func fromResult(result: Result<T, E>) -> ResultState<T, E> {
        switch result {
        case .failure(let error):
            return .failed(error)
        case .success(let value):
            return .found(value)
        }
    }
}
