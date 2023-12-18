// 
//  OpportunitySearchView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 28/11/2023.
//

import SwiftUI
import MaisonKitUI
import StylableSwiftUI
import MaisonKit
import CoreData

struct OpportunitySearchViewWrapper: View {
    @ObservedObject private var viewModel: OpportunitySearchViewModel
    private let context: NSManagedObjectContext
    
    init(viewModel: OpportunitySearchViewModel, context: NSManagedObjectContext = CacheProvider.shared.viewContext) {
        self.viewModel = viewModel
        self.context = context
    }

    var body: some View {
        OpportunitySearchView(viewModel: self.viewModel)
            .environment(\.managedObjectContext, self.context)
    }
}

struct OpportunitySearchView: View {

    @ObservedObject private var viewModel: OpportunitySearchViewModel
    @FetchRequest(fetchRequest: Opportunity.fetchRequest()) private var recentSearches

    private enum Labels {
        static let recentlySearchedHelpBody = MKLocalizedString("opportunities.search.recently-searched.help.body", 
                                                                comment: "The help text body in the recently searched clients view")
    }
    
    init(viewModel: OpportunitySearchViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        ResultStateViewBuilder(result: self.viewModel.opportunities)
            .setLoadingView {
                self.buildOpportunityList(opportunities: .loading)
            }.setWaitingView {
                self.buildWaitingView()
            }.setEmptyView {
                AuxiliaryView(viewModel: self.viewModel.getEmptyDataViewModel())
            }.buildContent { opportunities in
                self.buildOpportunityList(opportunities: opportunities)
            }
            .frame(maxHeight: .infinity, alignment: .top)
            .alert(alertContext: self.$viewModel.alertContext)
            .withNoticeText(text: self.viewModel.noticeText)
    }
    
    private func buildOpportunityList(opportunities: [OpportunityDisplayable]) -> some View {
        MKList {
            ForEach(opportunities, content: self.buildOpportunityItem)
        }
    }
    
    private func buildWaitingView() -> some View {
        OpportunityRecentlySearchedView(onRecentlySearchTapped: self.viewModel.didTapOpportunity,
                                        onClearTapped: self.viewModel.resetRecentSearchesAlert, performActionType: self.viewModel.handleActionType,
                                        recentSearches: Array(self.recentSearches),
                                        recentlySearchedHelpBodyText: Labels.recentlySearchedHelpBody)
    }
    
    @ViewBuilder
    private func buildOpportunityItem(opportunity: OpportunityDisplayable) -> some View {
        Button {
            self.viewModel.didTapOpportunity(opportunity.id)
        } label: {
            OpportunityCard(opportunity: opportunity) { _ in }
                .contentShape(Rectangle())
                .frame(maxWidth: .infinity, alignment: .leading)
//            OpportunityItemView(clientOpportunity: opportunity)
        }
    }
}

import Combine
import Biodag
struct OpportunitySearchView_Previews: PreviewProvider {
    static var previews: some View {
        Preview()
    }
    
    struct Preview: View {
        @StateObject var viewModel = OpportunitySearchViewModel(router: PreviewRouter())
        var body: some View {
            NavigationStack {
                OpportunitySearchViewWrapper(viewModel: self.viewModel)
                    .environmentObject(Stylist.create())
                    .onAppear { self.viewModel.listenToSearchText() }
                    .searchable(text: self.$viewModel.searchText)
                    .injectForPreview(adapter: PreviewAdapter(), type: OpportunitiesAdapter.self)
                    .onAppear {
                        Opportunity.makePreview(count: 6, in: CacheProvider.shared.viewContext)
                    }
            }
        }
    }
    
    struct PreviewRouter: OpportunitySearchRouter {
        func presentActionScene(factory: @escaping (MaisonKit.ActionTypeHandler) -> MaisonKit.RouteDescriptor, preferredPresentationStyle: MaisonKit.PresentationStyle?) {}
        
        func presentActionScene(factory: @escaping (MaisonKit.ActionTypeHandler) -> MaisonKit.AnyScene, preferredPresentationStyle: MaisonKit.PresentationStyle?) {}
        
        func presentOpportunityDetails(opportunityID: OpportunityDisplayable.ID, didDeleteOpportunity: @escaping () -> Void) {}
    }
    class PreviewAdapter: OpportunitiesAdapter {
        func getOpportunityDetailsForm(opportunityID: String) -> AnyPublisher<Result<MaisonKit.AnyFormWizardDisplayable, MaisonKit.ErrorDisplayable>, Error> {
            fatalError()
        }
        
        func getOpportunities(selectedFilters: MaisonKit.AnyFormData?, 
                              selectedSort: MaisonKit.SelectedSortValue?) -> AnyPublisher<Result<OpportunitiesDisplayable, MaisonKit.ErrorDisplayable>, Error> {
            fatalError()
        }
        
        func getOpportunityForm(for clientID: String?, withOpportunityID opportunityId: String?) -> AnyPublisher<Result<MaisonKit.AnyFormWizardDisplayable, MaisonKit.ErrorDisplayable>, Error> {
            fatalError()
        }
        
        func getOpportunityEditForm(withOpportunityID opportunityId: String?) -> AnyPublisher<Result<AnyFormWizardDisplayable, ErrorDisplayable>, Error> {
            fatalError()
        }

        func upsertOpportunity(for clientID: String?, withOpportunityID opportunityId: String?, data: MaisonKit.AnyFormData) -> Future<String, MaisonKit.ErrorDisplayable> {
            fatalError()
        }
        
        func searchProduct(sku: String, opportunityID: String) -> AnyPublisher<Result<ProductOpportunityDisplayable, MaisonKit.ErrorDisplayable>, Error> {
            fatalError()
        }
        
        func upsertProductsToOpportunity(for opportunityID: String, withProducts products: [ProductAddDisplayable]) -> Future<String, MaisonKit.ErrorDisplayable> {
            fatalError()
        }
        
        func fetchOpportunityProducts(for opportunityID: String) -> AnyPublisher<Result<[ProductOpportunityDisplayable], MaisonKit.ErrorDisplayable>, Error> {
            fatalError()
        }
        
        func deleteOpportunity(for opportunityID: String, withClientID clientID: String?) -> Future<Void, MaisonKit.ErrorDisplayable> {
            fatalError()
        }
        
        func updateOpportunities(for clientID: String?) {
            fatalError()
        }
        
        func searchOpportunities(searchText: String) -> OpportunitiesResultPublisher {
            return Just(.success(.loading))
                .delay(for: .seconds(1), scheduler: DispatchQueue.main)
                .setFailureType(to: Error.self)
                .eraseToAnyPublisher()
        }
    }
}
    
