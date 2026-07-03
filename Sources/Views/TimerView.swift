import SwiftUI

/// 計時器視圖
struct TimerView: View {
    @StateObject private var timerModel = TimerModel()
    @State private var inputMinutes: String = "0"
    @State private var inputSeconds: String = "0"
    @State private var showInput: Bool = false
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack(spacing: 12) {
            // 標題欄
            HStack {
                Text("計時器")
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
            
            // 計時器顯示
            VStack(spacing: 8) {
                Text("計時時間")
                    .font(AppFonts.subtitleRounded)
                    .foregroundColor(.black)
                
                Text(timerModel.displayText)
                    .font(.system(size: 48, weight: .bold, design: .rounded))
                    .foregroundColor(AppColors.deepRed)
            }
            .padding()
            .background(AppColors.lightPink)
            .cornerRadius(12)
            
            // 輸入區域（淺色部分）
            if showInput {
                VStack(spacing: 10) {
                    HStack(spacing: 12) {
                        VStack {
                            Text("分鐘")
                                .font(AppFonts.captionRounded)
                            TextField("0", text: $inputMinutes)
                                .font(AppFonts.bodyRounded)
                                .keyboardType(.numberPad)
                                .padding(8)
                                .background(Color.white)
                                .cornerRadius(6)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 6)
                                        .stroke(AppColors.gray, lineWidth: 1)
                                )
                        }
                        
                        VStack {
                            Text("秒鐘")
                                .font(AppFonts.captionRounded)
                            TextField("0", text: $inputSeconds)
                                .font(AppFonts.bodyRounded)
                                .keyboardType(.numberPad)
                                .padding(8)
                                .background(Color.white)
                                .cornerRadius(6)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 6)
                                        .stroke(AppColors.gray, lineWidth: 1)
                                )
                        }
                    }
                    
                    HStack(spacing: 10) {
                        Button(action: { setTime(increase: true) }) {
                            HStack {
                                Image(systemName: "plus.circle.fill")
                                Text("增加")
                            }
                            .font(AppFonts.bodyRounded)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(8)
                            .background(AppColors.deepRed)
                            .cornerRadius(8)
                        }
                        
                        Button(action: { setTime(increase: false) }) {
                            HStack {
                                Image(systemName: "minus.circle.fill")
                                Text("減少")
                            }
                            .font(AppFonts.bodyRounded)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(8)
                            .background(AppColors.deepRed)
                            .cornerRadius(8)
                        }
                    }
                    
                    Button(action: { showInput = false }) {
                        Text("完成")
                            .font(AppFonts.bodyRounded)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(10)
                            .background(AppColors.gradientRedPink)
                            .cornerRadius(8)
                    }
                }
                .padding()
                .background(Color(red: 0.95, green: 0.95, blue: 0.95))
                .cornerRadius(12)
            } else {
                Button(action: { showInput = true }) {
                    Text("點擊設置計時器 ⏱️")
                        .font(AppFonts.bodyRounded)
                        .foregroundColor(AppColors.deepRed)
                        .frame(maxWidth: .infinity)
                        .padding(12)
                        .background(Color(red: 0.95, green: 0.95, blue: 0.95))
                        .cornerRadius(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(AppColors.gray, lineWidth: 1)
                        )
                }
            }
            
            // 控制按鈕
            HStack(spacing: 10) {
                Button(action: {
                    timerModel.start()
                }) {
                    Text("開始")
                        .font(AppFonts.bodyRounded)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(10)
                        .background(AppColors.deepRed)
                        .cornerRadius(8)
                }
                
                Button(action: {
                    timerModel.stop()
                }) {
                    Text("暫停")
                        .font(AppFonts.bodyRounded)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(10)
                        .background(AppColors.deepRed)
                        .cornerRadius(8)
                }
                
                Button(action: {
                    timerModel.reset()
                }) {
                    Text("重置")
                        .font(AppFonts.bodyRounded)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(10)
                        .background(AppColors.deepRed)
                        .cornerRadius(8)
                }
            }
            
            Spacer()
        }
        .padding()
        .background(Color.white)
    }
    
    private func setTime(increase: Bool) {
        let minutes = Int(inputMinutes) ?? 0
        let seconds = Int(inputSeconds) ?? 0
        
        if increase {
            timerModel.setTime(minutes: minutes, seconds: seconds)
        } else {
            timerModel.setTime(minutes: minutes, seconds: seconds)
        }
    }
}

#Preview {
    TimerView()
}
