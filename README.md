# 直播軟體 App

一個功能豐富的 iOS 直播應用程式，包含聊天室、計時器、文字效果等功能。

## 功能特性

- 🎥 相機功能
- 💬 即時聊天室
- ⏱️ 計時器（增加/減少）
- 🎨 漸層紅粉色文字效果
- 👼 天使/惡魔角色數字輸入
- 📱 螢幕擷取器
- 🔤 圓胖體字型

## 技術棧

- **語言**：Swift
- **框架**：SwiftUI
- **最低支持版本**：iOS 14.0+

## 項目結構

```
直播軟體App/
├── LiveStreamApp.swift          # App 主入口
├── Views/                        # UI 視圖
│   ├── ContentView.swift        # 主頁面
│   ├── ChatView.swift           # 聊天室
│   ├── TimerView.swift          # 計時器
│   └── CameraView.swift         # 相機
├── Models/                       # 數據模型
│   ├── ChatMessage.swift        # 聊天訊息
│   └── TimerModel.swift         # 計時器模型
├── Utilities/                    # 工具類
│   ├── Colors.swift             # 顏色定義
│   └── Fonts.swift              # 字型定義
└── Assets/                       # 資源文件
```

## 開發進度

- [x] 項目初始化
- [x] 主界面 UI
- [x] 聊天室功能
- [x] 計時器功能
- [x] 相機功能
- [x] 螢幕擷取器
- [x] 文字效果
- [x] 天使/惡魔輸入

## 使用方法

1. 克隆倉庫
   ```bash
   git clone https://github.com/huitingcai774-dotcom/-App.git
   ```

2. 在 Xcode 中打開項目
   ```bash
   cd -App
   open -a Xcode .
   ```

3. 選擇模擬器或真機

4. 按 Cmd+R 運行應用程式

## 功能說明

### 主界面
- 頂部顯示計數器 /750
- 天使和惡魔角色，各自可輸入數字
- 聊天按鈕快速打開聊天室
- 中間大螢幕展示文字效果和螢幕擷取
- 底部按鈕控制相機、聊天、計時器

### 聊天室
- 即時發送和接收訊息
- 自動滾動到最新訊息
- 訊息顯示發送人和內容

### 計時器
- 自訂輸入分鐘和秒鐘
- 增加/減少時間
- 開始、暫停、重置控制

### 文字功能
- 預設漸層紅粉色
- 圓胖體字型
- 實時展示輸入的文字

---

**開發者**：huitingcai774-dotcom
**最後更新**：2026-07-03