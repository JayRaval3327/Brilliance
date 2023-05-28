// 
//  OutreachAssetSelectionViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 22/05/2023.
//

import Combine
import MaisonKit
import Biodag

extension ChooseAssetsItem {
    var assetURL: URL? {
        switch asset {
        case .video(.url(let url), _):
            return url
        case .image(.url(let url)):
            return url
        default:
            return nil
        }
    }
}

final class OutreachAssetSelectionViewModel: ObservableObject {

    @Inject private var adapter: CustomOutreachAdapter
    private let onDone: ([URL]) -> Void
    
    @Published var assetsToggledOff: Bool = false
    @Published private(set) var assets: ResultState<ChooseAssetsDisplayable, ErrorDisplayable> = .waiting
    @Published var selectedAssetId: ChooseAssetsItemID?
    
    private var offSwitchCanellable: AnyCancellable?
    
    private enum Labels {
        static let outreachHeaderTitle = "Add Asset"
        static let outreachHederSubtitle = "Add some optional imagery to your message "
    }
    
    init(onDone: @escaping ([URL]) -> Void) {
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
            .mapErrorToResult { .failure(ErrorDisplayable($0)) }
            .map(ResultState.fromResult)
            .assign(to: &self.$assets)
            
    }
    
    func didSelect(item: ChooseAssetsItem) {
        self.selectedAssetId = item.id
    }
    
    var headerViewModel: OutreachHeaderViewModel {
        return OutreachHeaderViewModel(title: Labels.outreachHeaderTitle,
                                       subtitle: Labels.outreachHederSubtitle)
    }
    
    func didTapNext() {
        guard let displayable = self.assets.value,
              let selectedAssetURL = displayable.assets.first(where: self.isItemSelected)?.assetURL else {
            return self.onDone([])
        }
        self.onDone([selectedAssetURL])
    }
    
    func isItemSelected(_ item: ChooseAssetsItem) -> Bool {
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
