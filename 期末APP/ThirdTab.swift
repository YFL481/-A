//
//  ThirdTab.swift
//  期末APP
//
//  Created by 114-1iosClassStudent02 on 2025/12/1.
//

import SwiftUI
import Observation

struct ImageQuestion: Identifiable, Equatable {
    let id = UUID()
    let prompt: String
    let options: [String]
    let correctIndex: Int
}

@Observable
final class ImageQuizViewModel {
    private(set) var questions: [ImageQuestion] = []
    private(set) var currentIndex: Int = 0
    private(set) var score: Int = 0
    
    var selectedIndex: Int? = nil
    var hasSubmitted: Bool = false
    var isFinished: Bool = false
    
    init() {
        loadQuestions()
    }
    
    func loadQuestions() {
        //  50 題
        let fullBank: [ImageQuestion] = [
            ImageQuestion(prompt: "下列何者是秦始皇嬴政？", options: ["漢武帝","漢文帝","秦始皇","漢高祖"], correctIndex: 2),
            ImageQuestion(prompt: "下列何者是漢高祖劉邦？", options: ["漢高祖","秦始皇","漢文帝","劉備"], correctIndex: 0),
            ImageQuestion(prompt: "下列何者是漢文帝劉恆？", options: ["漢武帝","漢文帝","孫權","司馬炎"], correctIndex: 1),
            ImageQuestion(prompt: "下列何者是漢武帝劉徹？", options: ["漢文帝","漢獻帝","漢高祖","漢武帝"], correctIndex: 3),
            ImageQuestion(prompt: "下列何者是漢獻帝劉協？", options: ["漢武帝","漢文帝","漢獻帝","秦始皇"], correctIndex: 2),
            ImageQuestion(prompt: "下列何者是唐太宗李世民？", options: ["唐高祖","唐太宗","唐高宗","劉備"], correctIndex: 1),
            ImageQuestion(prompt: "下列何者是唐高祖李淵？", options: ["唐高祖","宋神宗","明太祖","唐太宗"], correctIndex: 0),
            ImageQuestion(prompt: "下列何者是王莽？", options: ["元世祖","漢高祖","孫權","王莽"], correctIndex: 3),
            ImageQuestion(prompt: "下列何者是魏文帝曹丕？", options: ["司馬炎","孫權","曹丕","劉備"], correctIndex: 2),
            ImageQuestion(prompt: "下列何者是吳大帝孫權？", options: ["劉備","孫權","明神宗","宋理宗"], correctIndex: 1),
            ImageQuestion(prompt: "下列何者是漢昭烈帝劉備？", options: ["劉備","漢高祖","清宣宗","清世宗"], correctIndex: 0),
            ImageQuestion(prompt: "下列何者是晉武帝司馬炎？", options: ["孫權","漢武帝","劉備","司馬炎"], correctIndex: 3),
            ImageQuestion(prompt: "下列何者是隋文帝楊堅？", options: ["明成祖","隋文帝","隋煬帝","唐高宗"], correctIndex: 1),
            ImageQuestion(prompt: "下列何者是隋煬帝楊廣？", options: ["隋文帝","唐高祖","隋煬帝","宋太祖"], correctIndex: 2),
            ImageQuestion(prompt: "下列何者是唐高宗李治？", options: ["唐高宗","宋太宗","唐太宗","清聖祖"], correctIndex: 0),
            ImageQuestion(prompt: "下列何者是明太祖朱元璋？", options: ["宋太祖","清太祖","明太祖","明成祖"], correctIndex: 2),
            ImageQuestion(prompt: "下列何者是明成祖朱棣？", options: ["明仁宗","明成祖","明憲宗","明神宗"], correctIndex: 1),
            ImageQuestion(prompt: "下列何者是明惠宗朱允炆？", options: ["漢高祖","明武宗","明神宗","明惠帝"], correctIndex: 3),
            ImageQuestion(prompt: "下列何者是明仁宗朱高熾？", options: ["明仁宗","明宣宗","宋高宗","元世祖"], correctIndex: 0),
            ImageQuestion(prompt: "下列何者是明宣宗朱瞻基？", options: ["明英宗","清德宗","明宣宗","清宣宗"], correctIndex: 2),
            ImageQuestion(prompt: "下列何者是明英宗朱祁鎮？", options: ["明憲宗","明英宗","唐太宗","唐高祖"], correctIndex: 1),
            ImageQuestion(prompt: "下列何者是明代宗朱祁鈺？", options: ["明英宗","漢武帝","明神宗","明代宗"], correctIndex: 3),
            ImageQuestion(prompt: "下列何者是明憲宗朱見深？", options: ["明憲宗","司馬炎","劉備","明英宗"], correctIndex: 0),
            ImageQuestion(prompt: "下列何者是明孝宗朱祐樘？", options: ["明武宗","隋文帝","明孝宗","崇禎帝"], correctIndex: 2),
            ImageQuestion(prompt: "下列何者是明武宗朱厚照？", options: ["王莽","明武宗","崇禎帝","清世祖"], correctIndex: 1),
            ImageQuestion(prompt: "下列何者是明世宗朱厚熜？", options: ["明世宗","清高宗","唐高宗","明穆宗"], correctIndex: 0),
            ImageQuestion(prompt: "下列何者是明穆宗朱載坖？", options: ["清穆宗","明神宗","孫權","明穆宗"], correctIndex: 3),
            ImageQuestion(prompt: "下列何者是明神宗朱翊鈞？", options: ["秦始皇","漢高祖","明神宗","漢武帝"], correctIndex: 2),
            ImageQuestion(prompt: "下列何者是明光宗朱常洛？", options: ["唐高祖","明光宗","明神宗","唐太宗"], correctIndex: 1),
            ImageQuestion(prompt: "下列何者是明熹宗朱由校？", options: ["明熹宗","崇禎帝","隋文帝","明光宗"], correctIndex: 0),
            ImageQuestion(prompt: "下列何者是崇禎帝朱由檢？", options: ["明神宗","宋神宗","崇禎帝","宋太祖"], correctIndex: 2),
            ImageQuestion(prompt: "下列何者是清太祖努爾哈赤？", options: ["清世宗","清聖祖","清太宗","清太祖"], correctIndex: 3),
            ImageQuestion(prompt: "下列何者是清太宗皇太極？", options: ["清聖祖","清太宗","宋神宗","明太祖"], correctIndex: 1),
            ImageQuestion(prompt: "下列何者是清世祖順治帝？", options: ["清世祖","清文宗","清世宗","明世宗"], correctIndex: 0),
            ImageQuestion(prompt: "下列何者是清聖祖康熙帝？", options: ["清高宗","清世宗","清聖祖","清世祖"], correctIndex: 2),
            ImageQuestion(prompt: "下列何者是清世宗雍正帝？", options: ["漢獻帝","清世宗","漢文帝","清德宗"], correctIndex: 1),
            ImageQuestion(prompt: "下列何者是清高宗乾隆帝？", options: ["劉備","王莽","清文宗","清高宗"], correctIndex: 3),
            ImageQuestion(prompt: "下列何者是清仁宗嘉慶帝？", options: ["清仁宗","明仁宗","宋高宗","宋徽宗"], correctIndex: 0),
            ImageQuestion(prompt: "下列何者是清宣宗道光帝？", options: ["清穆宗","清太宗","清宣宗","清太祖"], correctIndex: 2),
            ImageQuestion(prompt: "下列何者是清文宗咸豐帝？", options: ["漢武帝","清文宗","唐太宗","宋欽宗"], correctIndex: 1),
            ImageQuestion(prompt: "下列何者是清穆宗同治帝？", options: ["清穆宗","元世祖","宋理宗","清德宗"], correctIndex: 0),
            ImageQuestion(prompt: "下列何者是清德宗光緒帝？", options: ["清世宗","明光宗","元世祖","清德宗"], correctIndex: 3),
            ImageQuestion(prompt: "下列何者是宋太祖趙匡應？", options: ["宋太宗","宋高宗","宋太祖","宋神宗"], correctIndex: 2),
            ImageQuestion(prompt: "下列何者是宋太宗趙炅？", options: ["宋太祖","宋太宗","宋徽宗","宋理宗"], correctIndex: 1),
            ImageQuestion(prompt: "下列何者是宋高宗趙構？", options: ["宋高宗","清高宗","秦始皇","漢獻帝"], correctIndex: 0),
            ImageQuestion(prompt: "下列何者是元世祖忽必烈？", options: ["明太祖","漢高祖","元世祖","清太祖"], correctIndex: 2),
            ImageQuestion(prompt: "下列何者是宋神宗趙頊？", options: ["唐高祖","宋神宗","明神宗","宋徽宗"], correctIndex: 1),
            ImageQuestion(prompt: "下列何者是宋徽宗趙佶？", options: ["秦始皇","宋太祖","宋欽宗","宋徽宗"], correctIndex: 3),
            ImageQuestion(prompt: "下列何者是宋欽宗趙桓？", options: ["宋欽宗","隋煬帝","宋理宗","明代宗"], correctIndex: 0),
            ImageQuestion(prompt: "下列何者是宋理宗趙昀？", options: ["明憲宗","明孝宗","宋理宗","宋神宗"], correctIndex: 2)
        ]
        
        // 隨機抽 15 題
        questions = Array(fullBank.shuffled().prefix(15))
        currentIndex = 0
        score = 0
        selectedIndex = nil
        hasSubmitted = false
        isFinished = false
    }
    
    var currentQuestion: ImageQuestion? {
        guard questions.indices.contains(currentIndex) else { return nil }
        return questions[currentIndex]
    }
    
    var progressText: String {
        "\(currentIndex + 1) / \(questions.count)"
    }
    
    var progressRatio: Double {
        guard !questions.isEmpty else { return 0 }
        return Double(currentIndex + 1) / Double(questions.count)
    }
    
    func select(_ idx: Int) {
        guard !hasSubmitted else { return }
        selectedIndex = idx
    }
    
    func submit() {
        guard !hasSubmitted, let selected = selectedIndex, let q = currentQuestion else { return }
        hasSubmitted = true
        if selected == q.correctIndex {
            score += 10
        }
    }
    
    func next() {
        guard hasSubmitted else { return }
        if currentIndex + 1 < questions.count {
            currentIndex += 1
            selectedIndex = nil
            hasSubmitted = false
        } else {
            isFinished = true
        }
    }
    
    func restart() {
        loadQuestions()
    }
}

struct ImageQuizQuestionView: View {
    let question: ImageQuestion
    let progress: String
    let progressRatio: Double
    let selectedIndex: Int?
    let hasSubmitted: Bool
    let onSelect: (Int) -> Void
    let onSubmit: () -> Void
    let onNext: () -> Void
    let currentScore: Int
    
    private let columns = [
        GridItem(.flexible(), spacing: 14),
        GridItem(.flexible(), spacing: 14)
    ]
    
    @Namespace private var cardNS
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
           
                VStack(spacing: 10) {
                    HStack {
                        Label("進度：\(progress)", systemImage: "flag.checkered")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        Spacer()
                        Label("分數：\(currentScore) / 150", systemImage: "star.fill")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    ProgressView(value: progressRatio)
                        .tint(.blue)
                        .shadow(color: .blue.opacity(0.2), radius: 3, x: 0, y: 1)
                }
                .padding(14)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .strokeBorder(.white.opacity(0.15))
                )
                
                Text(question.prompt)
                    .font(.title2.weight(.semibold))
                    .padding(.horizontal, 4)
                
                LazyVGrid(columns: columns, spacing: 14) {
                    ForEach(question.options.indices, id: \.self) { idx in
                        let isSelected = selectedIndex == idx
                        let isCorrect = idx == question.correctIndex
                        let showOverlay = hasSubmitted && (isCorrect || isSelected)
                        
                        Button {
                            if !hasSubmitted {
                                onSelect(idx)
                                onSubmit()
                            }
                        } label: {
                            ZStack {
                                Group {
                                    if !question.options[idx].isEmpty {
                                        Image(question.options[idx])
                                            .resizable()
                                            .scaledToFill()
                                            .frame(height: 180)
                                            .clipped()
                                            .matchedGeometryEffect(id: "card\(idx)", in: cardNS)
                                    } else {
                                        Color.gray.opacity(0.15)
                                            .frame(height: 180)
                                            .overlay(
                                                Image(systemName: "photo")
                                                    .font(.largeTitle)
                                                    .foregroundStyle(.secondary)
                                            )
                                    }
                                }
                                .frame(maxWidth: .infinity)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                                        .stroke(borderColor(for: idx), lineWidth: 3)
                                )
                                .background(backgroundColor(for: idx))
                                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                                .shadow(color: .black.opacity(0.08), radius: 8, x: 0, y: 6)
                                .scaleEffect(!hasSubmitted && isSelected ? 0.98 : 1.0)
                                .animation(.snappy(duration: 0.22), value: isSelected)
                                
                                if showOverlay {
                                    VStack {
                                        Spacer()
                                        HStack {
                                            if isCorrect {
                                                Label("正確", systemImage: "checkmark.seal.fill")
                                                    .font(.headline.bold())
                                                    .padding(8)
                                                    .background(.green.opacity(0.9), in: Capsule())
                                                    .foregroundStyle(.white)
                                                    .shadow(color: .green.opacity(0.4), radius: 6, x: 0, y: 3)
                                            } else if isSelected && !isCorrect {
                                                Label("錯誤", systemImage: "xmark.seal.fill")
                                                    .font(.headline.bold())
                                                    .padding(8)
                                                    .background(.red.opacity(0.9), in: Capsule())
                                                    .foregroundStyle(.white)
                                                    .shadow(color: .red.opacity(0.4), radius: 6, x: 0, y: 3)
                                            }
                                            Spacer()
                                        }
                                        .padding(10)
                                    }
                                    .transition(.opacity.combined(with: .scale))
                                    .animation(.spring(response: 0.35, dampingFraction: 0.85), value: hasSubmitted)
                                }
                            }
                        }
                        .buttonStyle(.plain)
                        .disabled(hasSubmitted)
                        .accessibilityLabel(Text("選項 \(idx + 1)"))
                    }
                }
                
                Button {
                    onNext()
                } label: {
                    HStack(spacing: 8) {
                        Text("下一題")
                        Image(systemName: "arrow.right.circle.fill")
                    }
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .tint(.blue)
                .controlSize(.large)
                .disabled(!hasSubmitted)
                .opacity(hasSubmitted ? 1 : 0.6)
                .animation(.easeInOut(duration: 0.2), value: hasSubmitted)
            }
            .padding()
        }
        .background {
            ZStack {
                LinearGradient(colors: [.blue.opacity(0.12), .indigo.opacity(0.12)], startPoint: .topLeading, endPoint: .bottomTrailing)
                    .ignoresSafeArea()
                Image("背景七")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
                    .opacity(0.35)
                    .blur(radius: 1.5)
            }
        }
    }
    
    private func backgroundColor(for idx: Int) -> Color {
        if !hasSubmitted {
            return (selectedIndex == idx) ? Color.blue.opacity(0.10) : Color(.systemBackground)
        } else {
            if idx == question.correctIndex {
                return Color.green.opacity(0.14)
            } else if selectedIndex == idx {
                return Color.red.opacity(0.14)
            } else {
                return Color(.systemBackground)
            }
        }
    }
    
    private func borderColor(for idx: Int) -> Color {
        if !hasSubmitted {
            return (selectedIndex == idx) ? .blue : Color.secondary.opacity(0.25)
        } else {
            if idx == question.correctIndex {
                return .green
            } else if selectedIndex == idx {
                return .red
            } else {
                return Color.secondary.opacity(0.18)
            }
        }
    }
}

struct ImageQuizResultView: View {
    let score: Int
    let onRestart: () -> Void
    
    private var percentage: Int {
        max(0, min(100, Int(Double(score) / 150.0 * 100.0)))
    }
    
    var body: some View {
        VStack(spacing: 22) {
            VStack(spacing: 8) {
                Text("恭喜完成")
                    .font(.largeTitle.bold())
                Text("你所得的分數：\(score) / 150")
                    .font(.title2)
                Text("答對率：\(percentage)%")
                    .foregroundStyle(.secondary)
            }
            .padding(.top, 8)
            
            HStack(spacing: 16) {
                if percentage >= 80 {
                    Text("🏆")
                        .font(.system(size: 64))
                        .transition(.scale.combined(with: .opacity))
                } else if percentage >= 60 {
                    Text("🎉")
                        .font(.system(size: 64))
                        .transition(.scale.combined(with: .opacity))
                } else {
                    Text("📚")
                        .font(.system(size: 64))
                        .transition(.scale.combined(with: .opacity))
                }
            }
            .animation(.spring(response: 0.4, dampingFraction: 0.85), value: percentage)
            
            ShareLink(item: "我在皇帝畫像小測驗得到 \(score) 分（\(percentage)%）！") {
                Label("分享成績", systemImage: "square.and.arrow.up")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.bordered)
            
            Button {
                onRestart()
            } label: {
                Label("重玩", systemImage: "arrow.counterclockwise")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .tint(.blue)
            .controlSize(.large)
            
            Spacer()
        }
        .padding()
        .background {
            ZStack {
                LinearGradient(colors: [.green.opacity(0.12), .teal.opacity(0.12)], startPoint: .top, endPoint: .bottom)
                    .ignoresSafeArea()
                Image("中國歷史風格背景")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
                    .opacity(0.35)
                    .blur(radius: 1.0)
            }
        }
    }
}

struct ThirdTab: View {
    @State private var vm = ImageQuizViewModel()
    
    var body: some View {
        NavigationStack {
            Group {
                if vm.isFinished {
                    ImageQuizResultView(score: vm.score) {
                        vm.restart()
                    }
                } else if let q = vm.currentQuestion {
                    ImageQuizQuestionView(
                        question: q,
                        progress: vm.progressText,
                        progressRatio: vm.progressRatio,
                        selectedIndex: vm.selectedIndex,
                        hasSubmitted: vm.hasSubmitted,
                        onSelect: { vm.select($0) },
                        onSubmit: { vm.submit() },
                        onNext: { vm.next() },
                        currentScore: vm.score
                    )
                } else {
                    VStack(spacing: 16) {
                        ProgressView()
                        Button("重新載入") {
                            vm.restart()
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("皇帝畫像猜看看")
            .sensoryFeedback(.success, trigger: vm.hasSubmitted && (vm.selectedIndex == vm.currentQuestion?.correctIndex))
            .sensoryFeedback(.error, trigger: vm.hasSubmitted && (vm.selectedIndex != nil && vm.selectedIndex != vm.currentQuestion?.correctIndex))
            .animation(.snappy, value: vm.isFinished)
            .animation(.snappy, value: vm.currentIndex)
        }
    }
}

#Preview {
    ThirdTab()
}
