
import SwiftUI

struct HomeView: View {
    @StateObject private var vm = HomeViewModel(repository: AllCoin24HRepository(network: APIClient()))
    var body: some View {
        VStack(spacing: 32) {
            HomeHeaderCell()
            
            VStack(alignment: .leading ,spacing: 0) {
                Text("Treading Coins")
                    .foregroundColor(Color.hex212529)
                    .font(.system(size: 20, weight: .bold))
                    .frame(maxWidth: .infinity, alignment: .leading)
                if vm.isLoading {
                    VStack {
                        ProgressView {
                            Text("Loading View")
                                .foregroundColor(Color.hex000000)
                                .font(.system(size: 16, weight: .bold))
                        }
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    ScrollView(showsIndicators: false) {
                        LazyVStack(spacing: 8) {
                            ForEach(vm.coins, id: \.symbol) { item in
                                HomeCoinsCell(symbol: item.symbol, price: item.volume, percent: item.priceChange)
                            }
                        }
                    }
                }
            }
        }
        .padding(.horizontal, 16)
        .task {
            await vm.fetchAllCoin()
        }
    }
}

#Preview {
    HomeView()
}
