import SwiftUI

/// 聊天室視圖
struct ChatView: View {
    @State private var messages: [ChatMessage] = []
    @State private var inputText: String = ""
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack(spacing: 12) {
            // 標題欄
            HStack {
                Text("聊天室")
                    .font(AppFonts.titleRounded)
                    .foregroundColor(.white)
                Spacer()
                Button(action: { dismiss() }) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 20))
                        .foregroundColor(.white)
                }
            }
            .padding()
            .background(AppColors.deepRed)
            .cornerRadius(12)
            
            // 聊天訊息列表
            ScrollViewReader { scrollProxy in
                ScrollView {
                    VStack(alignment: .leading, spacing: 8) {
                        ForEach(messages) { message in
                            ChatBubble(message: message)
                                .id(message.id)
                        }
                    }
                    .padding()
                    .onChange(of: messages.count) { _ in
                        if let lastMessage = messages.last {
                            scrollProxy.scrollTo(lastMessage.id, anchor: .bottom)
                        }
                    }
                }
            }
            .background(AppColors.lightPink)
            .cornerRadius(12)
            
            // 輸入框
            HStack(spacing: 8) {
                TextField("輸入訊息...", text: $inputText)
                    .font(AppFonts.bodyRounded)
                    .padding(10)
                    .background(Color.white)
                    .cornerRadius(8)
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(AppColors.gray, lineWidth: 1)
                    )
                
                Button(action: sendMessage) {
                    Image(systemName: "paperplane.fill")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                        .padding(10)
                        .background(AppColors.gradientRedPink)
                        .cornerRadius(8)
                }
            }
            .padding(10)
        }
        .padding()
        .background(Color.white)
    }
    
    private func sendMessage() {
        guard !inputText.trimmingCharacters(in: .whitespaces).isEmpty else { return }
        
        let newMessage = ChatMessage(sender: "你", content: inputText)
        messages.append(newMessage)
        inputText = ""
    }
}

/// 聊天氣泡
struct ChatBubble: View {
    let message: ChatMessage
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(message.sender)
                .font(AppFonts.captionRounded)
                .foregroundColor(.gray)
            
            Text(message.content)
                .font(AppFonts.bodyRounded)
                .foregroundColor(.white)
                .padding(10)
                .background(AppColors.deepRed)
                .cornerRadius(10)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    ChatView()
}
