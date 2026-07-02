import SwiftUI

struct HomeHeaderCell: View {
    var body: some View {
        RoundedRectangle(cornerRadius: 12)
            .fill(Color.hex0063F5)
            .frame(maxHeight: 141)
            .overlay(alignment: .bottomTrailing) {
                Image(.hIcon)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
            }
            .overlay {
                VStack(alignment: .leading ,spacing: 8) {
                    Text("Welcome Cristian,")
                        .font(.system(size: 12))
                    Text("Make you first Investment today")
                        .font(.system(size: 20, weight: .medium))
                    
                    Spacer(minLength: 0)
                    
                    Button {} label: {
                        Text("Invest Today")
                            .foregroundColor(Color.hex0063F5)
                            .font(.system(size: 12))
                            .padding(.vertical, 8)
                            .padding(.horizontal, 12)
                            .background(Color.hexFFFFFF)
                            .clipShape(RoundedRectangle(cornerRadius: 4))
                    }
                    .disabled(true)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(20)
                .foregroundColor(Color.hexFFFFFF)
            }
    }
}

#Preview {
    HomeHeaderCell()
        .padding()
}
