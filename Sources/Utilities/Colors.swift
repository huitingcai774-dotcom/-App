import SwiftUI

/// 應用顏色定義
struct AppColors {
    /// 漸層紅粉色（從紅色到粉紅色）
    static let gradientRedPink = LinearGradient(
        gradient: Gradient(colors: [
            Color(red: 1.0, green: 0.2, blue: 0.4),  // 紅色
            Color(red: 1.0, green: 0.6, blue: 0.8)   // 粉紅色
        ]),
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    /// 深紅色
    static let deepRed = Color(red: 0.8, green: 0.1, blue: 0.3)
    
    /// 淺粉紅色
    static let lightPink = Color(red: 1.0, green: 0.9, blue: 0.95)
    
    /// 白色
    static let white = Color.white
    
    /// 黑色
    static let black = Color.black
    
    /// 灰色（用於邊框）
    static let gray = Color.gray
}
