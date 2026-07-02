import SwiftUI

struct HomeCoinsCell: View {
    var symbol: String
    var price: String
    var percent: String
    
    var body: some View {
        RoundedRectangle(cornerRadius: 8)
            .foregroundColor(Color.hexFFFFFF)
            .frame(height: 72)
            .frame(maxHeight: 72)
            .shadow(color: Color.hex000000.opacity(0.075), radius: 4, y: 2)
            .overlay {
                HStack(spacing: 24) {
                    VStack(spacing: 0) {
                        Text(symbol)
                            .foregroundColor(Color.hex000000)
                            .font(.system(size: 16, weight: .bold))
                        Spacer(minLength: 0)
                    }
                    Spacer(minLength: 0)
                    Image(percent.isNegative ? .minusTrade : .plusTrade)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                    VStack(alignment: .trailing ,spacing: 5) {
                        HStack(spacing: 2) {
                            Text("$")
                            Text("\(price.formattedToOneDecimal)")
                        }
                        .foregroundColor(Color.hex343A40)
                        .font(.system(size: 16, weight: .medium))
                        
                        HStack(spacing: 2) {
                            if !percent.isNegative {
                                Text("+")
                            }
                            Text("\(percent.formattedPercent)")
                            Text("%")
                        }
                        .foregroundColor(percent.isNegative ? Color.hexD90429 : Color.hex21BF73)
                        .font(.system(size: 10, weight: .medium))
                    }
                }
                .padding(18)
            }
    }
}

#Preview {
    HomeCoinsCell(symbol: "BTC", price: "2.509", percent: "44")
        .padding(20)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.black)
}
