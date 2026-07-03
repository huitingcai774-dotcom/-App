import Foundation

/// 聊天訊息模型
struct ChatMessage: Identifiable {
    let id = UUID()
    let sender: String
    let content: String
    let timestamp: Date
    
    init(sender: String, content: String) {
        self.sender = sender
        self.content = content
        self.timestamp = Date()
    }
}
