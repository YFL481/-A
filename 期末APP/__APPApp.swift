//
//  __APPApp.swift
//  期末APP
//
//  Created by 114-1iosClassStudent02 on 2025/11/28.
//

import SwiftUI

@main
struct __APPApp: App {
    @StateObject private var music = MusicPlayerManager.shared
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(music)
                .onAppear {
                    // 選擇一種播放來源：Bundle 或 URL
                    // 1) Bundle 檔案（離線、穩定）：
                    // 確保已把 "Eutopia【笛子版】.mp3" 加入專案並勾選目標
                    if !music.isPlaying {
                        music.startFromBundle(fileName: "Eutopia【笛子版】", withExtension: "mp3", loop: true)
                    }
                    
                    // 2) 若要改為線上 URL 串流（請填入實際 URL），註解上面 Bundle，改用下列：
                    // let remote = "https://your.cdn.example.com/path/Eutopia【笛子版】.mp3"
                    // if !music.isPlaying {
                    //     music.start(fromString: remote, loop: true)
                    // }
                }
        }
    }
}
