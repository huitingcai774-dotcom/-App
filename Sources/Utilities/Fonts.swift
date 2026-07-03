import SwiftUI

/// 應用字型定義
struct AppFonts {
    /// 圓胖體大標題
    static let largeBoldRounded = Font.system(size: 28, weight: .bold, design: .rounded)
    
    /// 圓胖體標題
    static let titleRounded = Font.system(size: 20, weight: .semibold, design: .rounded)
    
    /// 圓胖體副標題
    static let subtitleRounded = Font.system(size: 16, weight: .semibold, design: .rounded)
    
    /// 圓胖體正文
    static let bodyRounded = Font.system(size: 14, weight: .regular, design: .rounded)
    
    /// 圓胖體小文字
    static let captionRounded = Font.system(size: 12, weight: .regular, design: .rounded)
}
