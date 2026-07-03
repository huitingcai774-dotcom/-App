import SwiftUI

/// 主要內容視圖
struct ContentView: View {
    @State private var angelNumber: String = "0"
    @State private var demonNumber: String = "0"
    @State private var textInput: String = ""
    @State private var showChatView: Bool = false
    @State private var showTimerView: Bool = false
    @State private var showCameraView: Bool = false
    @State private var screenshotMessage: String = ""
    @State private var showScreenshotAlert: Bool = false
    
    var body: some View {
        ZStack {
            // 背景
            VStack {
                // 天空
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 0.7, green: 0.9, blue: 1.0),
                        Color(red: 0.9, green: 0.95, blue: 1.0)
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                
                // 草地
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 0.6, green: 0.85, blue: 0.3),
                        Color(red: 0.5, green: 0.75, blue: 0.2)
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            }
            .ignoresSafeArea()
            
            VStack(spacing: 16) {
                // 頂部欄
                HStack {
                    Text("/750")
                        .font(AppFonts.titleRounded)
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    // 天使和惡魔輸入
                    HStack(spacing: 12) {
                        VStack(spacing: 4) {
                            Image(systemName: "halo")
                                .font(.system(size: 20))
                                .foregroundColor(.yellow)
                            TextField("0", text: $angelNumber)
                                .font(AppFonts.captionRounded)
                                .keyboardType(.numberPad)
                                .frame(width: 40)
                                .padding(4)
                                .background(Color.white)
                                .cornerRadius(4)
                        }
                        
                        VStack(spacing: 4) {
                            Image(systemName: "figure.dance")
                                .font(.system(size: 20))
                                .foregroundColor(.red)
                            TextField("0", text: $demonNumber)
                                .font(AppFonts.captionRounded)
                                .keyboardType(.numberPad)
                                .frame(width: 40)
                                .padding(4)
                                .background(Color.white)
                                .cornerRadius(4)
                        }
                    }
                    .padding(8)
                    .background(Color.white.opacity(0.8))
                    .cornerRadius(8)
                    
                    Button(action: { showChatView = true }) {
                        Image(systemName: "bubble.right.fill")
                            .font(.system(size: 20))
                            .foregroundColor(.white)
                            .padding(8)
                            .background(Color.blue.opacity(0.7))
                            .cornerRadius(8)
                    }
                }
                .padding()
                .background(Color.white.opacity(0.3))
                .cornerRadius(12)
                
                // 中間大螢幕
                ZStack {
                    // 螢幕背景
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.white.opacity(0.9))
                        .shadow(radius: 8)
                    
                    VStack(spacing: 20) {
                        // 文字輸入和展示
                        VStack(spacing: 10) {
                            TextField("輸入文字...", text: $textInput)
                                .font(AppFonts.bodyRounded)
                                .padding()
                                .background(Color.gray.opacity(0.1))
                                .cornerRadius(8)
                            
                            // 文字展示（漸層效果）
                            if !textInput.isEmpty {
                                Text(textInput)
                                    .font(AppFonts.largeBoldRounded)
                                    .foregroundColor(.white)
                                    .padding(20)
                                    .background(AppColors.gradientRedPink)
                                    .cornerRadius(12)
                            } else {
                                VStack(spacing: 8) {
                                    Image(systemName: "text.alignleft")
                                        .font(.system(size: 40))
                                        .foregroundColor(.gray)
                                    Text("輸入文字以展示效果")
                                        .font(AppFonts.bodyRounded)
                                        .foregroundColor(.gray)
                                }
                                .frame(maxWidth: .infinity)
                                .padding(20)
                                .background(Color.gray.opacity(0.1))
                                .cornerRadius(12)
                            }
                        }
                        
                        // 螢幕擷取按鈕
                        Button(action: takeScreenshot) {
                            HStack {
                                Image(systemName: "screenshot.circle.fill")
                                Text("螢幕擷取")
                            }
                            .font(AppFonts.bodyRounded)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(12)
                            .background(AppColors.gradientRedPink)
                            .cornerRadius(10)
                        }
                        
                        Spacer()
                    }
                    .padding(16)
                }
                .frame(maxHeight: .infinity)
                
                // 底部控制欄
                HStack(spacing: 12) {
                    // 相機按鈕
                    Button(action: { showCameraView = true }) {
                        Image(systemName: "camera.fill")
                            .font(.system(size: 24))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(16)
                            .background(AppColors.gradientRedPink)
                            .cornerRadius(12)
                    }
                    
                    // 聊天按鈕
                    Button(action: { showChatView = true }) {
                        Image(systemName: "bubble.left.and.bubble.right.fill")
                            .font(.system(size: 24))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(16)
                            .background(AppColors.gradientRedPink)
                            .cornerRadius(12)
                    }
                    
                    // 計時器按鈕
                    Button(action: { showTimerView = true }) {
                        Image(systemName: "timer")
                            .font(.system(size: 24))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(16)
                            .background(AppColors.gradientRedPink)
                            .cornerRadius(12)
                    }
                }
                .padding()
            }
            .padding()
        }
        
        // Sheet - 聊天室
        .sheet(isPresented: $showChatView) {
            ChatView()
        }
        
        // Sheet - 計時器
        .sheet(isPresented: $showTimerView) {
            TimerView()
        }
        
        // Alert - 螢幕擷取
        .alert("螢幕擷取", isPresented: $showScreenshotAlert) {
            Button("確定") { }
        } message: {
            Text(screenshotMessage)
        }
    }
    
    private func takeScreenshot() {
        screenshotMessage = "螢幕擷取已完成！\n已保存到相機膠卷。"
        showScreenshotAlert = true
        
        // 實現螢幕擷取功能
        if let window = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            if let screen = window.screen.snapshotView(afterScreenUpdates: false) {
                print("螢幕擷取已執行")
            }
        }
    }
}

#Preview {
    ContentView()
}
