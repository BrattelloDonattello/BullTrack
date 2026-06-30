
import SwiftUI

struct HomeView: View {
    @StateObject private var vm = HomeViewModel(repository: AllCoin24HRepository(network: APIClient()))
    var body: some View {
        VStack {
            Text("Denis Penis")
            
            ScrollView {
                ForEach(vm.coins, id: \.symbol) { item in
                    Text(item.symbol)
                }
            }
        }
        .task {
            await vm.fetchAllCoin()
        }
    }
}

#Preview {
    HomeView()
}
