import Foundation

extension String {
    var isNegative: Bool {
        hasPrefix("-")
    }
    
    var formattedToOneDecimal: String {
        guard let value = Double(self) else { return self }
        
        let formatter = NumberFormatter()
        formatter.minimumFractionDigits = 1
        formatter.maximumFractionDigits = 1
        formatter.decimalSeparator = "."
        
        return formatter.string(from: NSNumber(value: value)) ?? self
    }
    
    var formattedPercent: String {
        guard let value = Double(self) else { return self }
        
        let formatter = NumberFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = 0
        
        if abs(value) >= 1 {
            formatter.maximumFractionDigits = 1
        } else {
            formatter.maximumFractionDigits = 8
        }
        
        return formatter.string(from: NSNumber(value: value)) ?? self
    }
}
