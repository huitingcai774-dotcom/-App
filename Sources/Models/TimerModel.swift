import Foundation

/// 計時器模型
class TimerModel: ObservableObject {
    @Published var totalSeconds: Int = 0
    @Published var displayText: String = "00:00"
    @Published var isRunning: Bool = false
    
    private var timer: Timer?
    
    func setTime(minutes: Int, seconds: Int) {
        totalSeconds = minutes * 60 + seconds
        updateDisplay()
    }
    
    func start() {
        guard !isRunning else { return }
        isRunning = true
        
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            self?.totalSeconds += 1
            self?.updateDisplay()
        }
    }
    
    func stop() {
        isRunning = false
        timer?.invalidate()
    }
    
    func reset() {
        stop()
        totalSeconds = 0
        updateDisplay()
    }
    
    func increment() {
        totalSeconds += 1
        updateDisplay()
    }
    
    func decrement() {
        if totalSeconds > 0 {
            totalSeconds -= 1
            updateDisplay()
        }
    }
    
    private func updateDisplay() {
        let minutes = totalSeconds / 60
        let seconds = totalSeconds % 60
        displayText = String(format: "%02d:%02d", minutes, seconds)
    }
}
