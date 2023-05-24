// 
//  OutreachAssetSelectionViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 22/05/2023.
//

import Combine
import MaisonKit
import Biodag

final class OutreachAssetSelectionViewModel: ObservableObject {

    @Inject private var adapter: CustomOutreachAdapter
    private let onDone: ([URL]) -> Void
    
    @Published var assetsToggledOff: Bool = false
    @Published private(set) var assets: ResultState<ChooseAssetsDisplayable, ErrorDisplayable> = .waiting
    @Published var selectedAssetIds: [ChooseAssetsItemID] = []

    private enum Labels {
        static let outreachHeaderTitle = "Add Asset"
        static let outreachHederSubtitle = "Add some optional imagery to your message "
    }
    
    init(onDone: @escaping ([URL]) -> Void) {
        self.onDone = onDone
        self.listenToChanges()
    }
    
    private func listenToChanges() {
        self.$assetsToggledOff
            .compactMap { isOff in
                guard isOff else { return nil }
                return []
            }
            .assign(to: &self.$selectedAssetIds)
        
        self.$selectedAssetIds
            .map(\.isEmpty)
            .compactMap { isEmpty in
                guard isEmpty else { return nil }
                return false
            }
            .assign(to: &self.$assetsToggledOff)
    }

    func fetchAssets() {
        self.adapter.getAssetLibrary()
            .mapErrorToResult { .failure(ErrorDisplayable($0)) }
            .map(ResultState.fromResult)
            .assign(to: &self.$assets)
            
    }
    
    func didSelect(item: ChooseAssetsItem) {
        if let selectedIndex = self.selectedAssetIds.firstIndex(of: item.id) {
            self.selectedAssetIds.remove(at: selectedIndex)
        } else {
            self.selectedAssetIds.append(item.id)
        }
    }
    
    var headerViewModel: OutreachHeaderViewModel {
        return OutreachHeaderViewModel(title: Labels.outreachHeaderTitle,
                                       subtitle: Labels.outreachHederSubtitle)
    }
    
    func didTapNext() {
        let assets = self.assets.value?.assets.filter(self.isItemSelected) ?? []
        let urls = assets
            .compactMap { item in
                switch item.asset {
                case let .image(.url(url)):
                    return url
                case let .video(.url(url), _):
                    return url
                default:
                    return nil
                }
            }
        self.onDone(urls)
    }
    
    func isItemSelected(_ item: ChooseAssetsItem) -> Bool {
        return self.selectedAssetIds.contains(item.id)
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
