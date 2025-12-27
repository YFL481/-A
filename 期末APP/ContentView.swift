//
//  ContentView.swift
//  期末APP
//
//  Created by 114-1iosClassStudent02 on 2025/11/28.
//

import SwiftUI
import AVFoundation

struct ContentView: View {
    var body: some View {
        TabView {
            FirstTab()
                .tabItem {
                    Label("歷史問答", systemImage: "questionmark.folder.fill")
                }

            SecondTab()
                .tabItem {
                    Label("皇帝情境扮演", systemImage: "sharedwithyou")
                }
            
            ThirdTab()
                .tabItem {
                    Label("皇帝畫像猜猜看", systemImage: "person.crop.square.on.square.angled.fill")
                }
            
            FourthTab()
                .tabItem {
                    Label("著名皇帝介紹", systemImage: "crown.fill")
                }
        }
    }
}

#Preview {
    ContentView()
}
