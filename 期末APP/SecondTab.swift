//
//  SecondTab.swift
//  期末APP
//
//  Created by 114-1iosClassStudent02 on 2025/12/1.
//

import SwiftUI

struct Role: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let description: String
    let scenario: RoleScenario
    let Imagename: String
}

enum RoleScenario: Hashable {
    case QinShiHuang    // 秦始皇
    case QinErShi       // 秦二世
    case HanGaoZhu      // 漢高祖
    case HanWuDi        // 漢武帝
    case TangTaiZong    // 唐太宗
    case MingTaiZu      // 明太祖
    case MingChengZu    // 明成祖
}

struct Ending: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let detail: String
    let imageName: String?
}

struct EndingView: View {
    let ending: Ending
    @Binding var path: NavigationPath

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(ending.title)
                    .font(.largeTitle.bold())

                if let name = ending.imageName, !name.isEmpty {
                    Image(name)
                        .resizable()
                        .scaledToFit()
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.secondary.opacity(0.2), lineWidth: 1)
                        )
                }

                Text(ending.detail)
                    .font(.body)

                Spacer(minLength: 16)

                Button {
                    path.removeLast(path.count)
                } label: {
                    Text("朕欲再來一次")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .padding(.top, 8)
                .tint(.red)
            }
            .padding()
        }
        .navigationTitle("結局")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .background{
            Image("背景六")
                .opacity(0.5)
        }
    }
}

enum NextStep: Hashable, Identifiable {
    case question(QuestionNode)
    case ending(Ending)

    var id: UUID {
        switch self {
        case .question(let q): return q.id
        case .ending(let e): return e.id
        }
    }

    static func == (lhs: NextStep, rhs: NextStep) -> Bool {
        switch (lhs, rhs) {
        case (.question(let lq), .question(let rq)):
            return lq.id == rq.id
        case (.ending(let le), .ending(let re)):
            return le.id == re.id
        default:
            return false
        }
    }

    func hash(into hasher: inout Hasher) {
        switch self {
        case .question(let q):
            hasher.combine(0)
            hasher.combine(q.id)
        case .ending(let e):
            hasher.combine(1)
            hasher.combine(e.id)
        }
    }
}

struct QuestionNode: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let narrative: String
    let CharacterName: String
    let CharacterImage: String
    let background: String
    let options: [String]
    let nextSteps: [NextStep]
}

struct BranchingQuestionView: View {
    let node: QuestionNode
    @Binding var path: NavigationPath

    @State private var selectedIndex: Int? = nil
    @State private var move: Double = 0

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(node.title)
                    .font(.largeTitle.bold())
                
                ZStack{
                    Image(node.background)
                        .resizable()
                        .scaledToFit()
                        .opacity(1)
                    RoundedRectangle(cornerRadius: 20)
                        .frame(width: 350, height: 150)
                        .offset(x: 0, y: -100)
                        .foregroundStyle(.white)
                    VStack {
                        Text(node.narrative)
                            .font(.title)
                            .bold()
                            .foregroundStyle(.black)
                            .shadow(color: .white, radius: 20)
                            .offset(y:5)
                        
                        HStack {
                            Image(node.CharacterImage)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 200, height: 200)
                                .offset(x: -190 + move, y: 15)
                                .animation(.linear(duration: 0.5), value: move)
                                .onAppear {
                                    move = 100
                                }
                            
                            Text(node.CharacterName)
                                .offset(x: -125, y: 50)
                                .font(.title)
                                .bold()
                                .multilineTextAlignment(.center)
                                .lineSpacing(0.1)
                                .foregroundStyle(Color(red: 255/255, green: 200/255, blue: 0/255))
                                .shadow(color: .black, radius: 20)
                        }
                    }
                }
                VStack(spacing: 10) {
                    ForEach(node.options.indices, id: \.self) { idx in
                        Button {
                            selectedIndex = idx
                            if node.nextSteps.indices.contains(idx) {
                                NavigationPath.self
                                path.append(node.nextSteps[idx])
                            }
                        } label: {
                            HStack(alignment: .top, spacing: 8) {
                                Text(node.options[idx])
                                    .multilineTextAlignment(.leading)
                                Spacer()
                            }
                            .padding()
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                        .background(backgroundColor(idx))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(borderColor(idx), lineWidth: 2)
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }
            }
            .padding()
        }
        .background{
            Image("背景五")
                .opacity(0.5)
        }
        .navigationDestination(for: NextStep.self) { step in
            switch step {
            case .question(let q):
                BranchingQuestionView(node: q, path: $path)
            case .ending(let e):
                EndingView(ending: e, path: $path)
            }
        }
    }

    private func backgroundColor(_ idx: Int) -> Color {
        return selectedIndex == idx ? Color.blue.opacity(0.12) : Color(.systemBackground)
    }

    private func borderColor(_ idx: Int) -> Color {
        return selectedIndex == idx ? .blue : Color.secondary.opacity(0.3)
    }
}

struct SecondTab: View {
    @State private var path = NavigationPath()

    private let roles: [Role] = [
        Role(
            name: "秦始皇 嬴政",
            description: "橫掃六國，一統華夏",
            scenario: .QinShiHuang,
            Imagename: "秦始皇"
        ),
        Role(
            name: "秦二世 胡亥",
            description: "農民起義，宦官亂政",
            scenario: .QinErShi,
            Imagename: "2"
        ),
        Role(
            name: "漢高祖 劉邦",
            description: "草莽出身，建立大漢",
            scenario: .HanGaoZhu,
            Imagename: "3"
        ),
        Role(
            name: "漢武帝 劉徹",
            description: "北擊匈奴，宣揚國威",
            scenario: .HanWuDi,
            Imagename: "4"
        ),
        Role(
            name: "唐太宗 李世民",
            description: "貞觀之治，納諫如流",
            scenario: .TangTaiZong,
            Imagename: "唐太宗"
        ),
        Role(
            name: "明太祖 朱元璋",
            description: "草莽奮起，洪武新政",
            scenario: .MingTaiZu,
            Imagename: "明太祖"
        ),
        Role(
            name: "明成祖 朱棣",
            description: "靖難稱帝，遷都北京",
            scenario: .MingChengZu,
            Imagename: "明成祖"
        )
    ]

    var body: some View {
        ZStack{
            NavigationStack(path: $path) {
                List {
                    Section(
                        header: Text("選擇您欲代入情境的皇帝 \n明君、昏君、暴君，全憑您的抉擇")
                            .font(.headline)
                    ) {
                        ForEach(roles) { role in
                            NavigationLink(value: role) {
                                RoleRow(role: role)
                            }
                            .listRowBackground(Color.clear)
                        }
                    }
                }            .scrollContentBackground(.hidden)
                    .background {
                        ZStack {
                            LinearGradient(colors: [.blue.opacity(0.10), .indigo.opacity(0.10)],
                                           startPoint: .topLeading, endPoint: .bottomTrailing)
                                .ignoresSafeArea()
                            Image("中國歷史風格背景")
                                .resizable()
                                .scaledToFill()
                                .ignoresSafeArea()
                                .opacity(0.35)
                                .blur(radius: 1.0)
                        }
                    }
                .listStyle(.insetGrouped)
                .navigationTitle("皇帝情境扮演")
                .navigationDestination(for: Role.self) { role in
                    ScenarioRouter(role: role, path: $path)
                }
                .navigationDestination(for: NextStep.self) { step in
                    switch step {
                    case .question(let q):
                        BranchingQuestionView(node: q, path: $path)
                    case .ending(let e):
                        EndingView(ending: e, path: $path)
                    }
                }
            }
        }
    }
}

private struct RoleRow: View {
    let role: Role

    var body: some View {
        ZStack {
            Image(role.Imagename)
                .resizable()
                .scaledToFill()
                .frame(maxWidth: .infinity)
                .frame(height: 350)
                .clipped()
                .opacity(0.7)
                .overlay(
                    LinearGradient(
                        colors: [
                            Color.black.opacity(0.05),
                            Color.black.opacity(0.35)
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .clipShape(RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 6) {
                Text(role.name)
                    .font(.largeTitle)
                    .foregroundStyle(.white)
                    .shadow(radius: 2)

                Text(role.description)
                    .font(.title)
                    .foregroundStyle(.white.opacity(0.9))
                    .lineLimit(2)
                    .shadow(radius: 2)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
        }
        .contentShape(Rectangle())
        .padding(.vertical, 4)
        .listRowInsets(EdgeInsets(top: 8, leading: 0, bottom: 8, trailing: 0))
    }
}

struct ScenarioRouter: View {
    let role: Role
    @Binding var path: NavigationPath

    var body: some View {
        switch role.scenario {
        case .QinShiHuang:
            BranchingQuestionView(node: QinShiHuangFlow.root, path: $path)
                .navigationTitle("如果我是：")
        case .QinErShi:
            BranchingQuestionView(node: QinErShiFlow.root, path: $path)
                .navigationTitle("如果我是：")
        case .HanGaoZhu:
            BranchingQuestionView(node: HanGaoZhuFlow.root, path: $path)
                .navigationTitle("如果我是：")
        case .HanWuDi:
            BranchingQuestionView(node: HanWuDiFlow.root, path: $path)
                .navigationTitle("如果我是：")
        case .TangTaiZong:
            BranchingQuestionView(node: TangTaiZongFlow.root, path: $path)
                .navigationTitle("如果我是：")
        case .MingTaiZu:
            BranchingQuestionView(node: MingTaiZuFlow.root, path: $path)
                .navigationTitle("如果我是：")
        case .MingChengZu:
            BranchingQuestionView(node: MingChengZuFlow.root, path: $path)
                .navigationTitle("如果我是：")
        }
    }
}

enum QinShiHuangFlow {
    static var root: QuestionNode {
        // 結局（圖片一律 nil）
        let e_peace = Ending(title: "結局：守成之君", detail: "終其一生不出兵統一六國，卻留下富足的國家給後世之君，以圖利天下。", imageName: "守成之君")
        let e_littlepeace = Ending(title: "結局：守成之君", detail: "終其一生無法統一天下，但以覆滅些許國家，為後世之君打下基礎。", imageName: "事業未盡")
        let e_loseChance = Ending(title: "結局：錯失良機", detail: "遲疑不決，未能及時返秦，仕途平平，終老他鄉。", imageName: "落魄貴族")
        let e_murderPunish = Ending(title: "結局：以殺人罪下獄", detail: "躁進無謀，鋌而走險，終於觸法下獄，斷送前程。", imageName: "監獄")
        let e_princeTrap = Ending(title: "結局：逐鹿之心敗露", detail: "你於狩獵逞強，王子疑你心懷不軌，遭猜忌排擠。", imageName: "冷宮")
        let e_overburden = Ending(title: "結局：民困國疲，農民起義", detail: "徵收過多稅收，使得農民起義，統一戰爭受阻。", imageName: "農民翻臉")
        let e_unifyButHarsh = Ending(title: "結局：橫掃六國，一統天下", detail: "帶領秦國稱霸中原，覆滅六國，功在千秋。", imageName: "一統天下")
        let e_greatUnification = Ending(title: "結局：與齊國劃江而治", detail: "滅五國，最後與齊國談合，選擇分治東西兩區。", imageName: "劃江而治")

        let Q6A = QuestionNode(
            title: "一統天下最後一里路",
            narrative: "放眼六國，覆滅者有五，\n韓趙魏楚燕皆敗亡，\n齊國無力招架我國攻勢，\n遣使者說和，陛下是否答應？",
            CharacterName: "王\n翦",
            CharacterImage: "樂毅",
            background: "閱兵",
            options: ["不予理會，兵鋒直指臨淄", "答應勸和，與齊國分治東西"],
            nextSteps: [.ending(e_unifyButHarsh), .ending(e_greatUnification)]
        )
        
        let Q5A = QuestionNode(
            title: "統一過程受阻(已滅趙魏)",
            narrative: "稟陛下，兵士於楚國受阻，\n楚國士卒奮力抵抗，\n我軍難以抵抗，\n是否加徵農稅以獎勵三軍？",
            CharacterName: "李\n信",
            CharacterImage: "秦國將軍",
            background: "閱兵",
            options: ["加徵稅收", "暫緩進軍，休養國力"],
            nextSteps: [.ending(e_overburden), .question(Q6A)]
        )

        let Q5B = QuestionNode(
            title: "國力強盛，兵強馬壯",
            narrative: "稟陛下，我國上下齊心。\n軍民一心為統一天下奮戰，\n只等陛下一紙令下，\n請問陛下是否出兵覆滅六國。",
            CharacterName: "李\n斯",
            CharacterImage: "李斯",
            background: "秦國皇宮",
            options: ["傳我令，出兵！兵鋒直指他國都城", "量入為出，統一並非必要"],
            nextSteps: [.question(Q6A), .ending(e_littlepeace)]
        )

        let Q4A = QuestionNode(
            title: "終滅韓國",
            narrative: "於陛下英明決策下，\n終覆滅韓國。\n請問陛下是否繼續進軍趙國，\n最後統一天下?",
            CharacterName: "李\n斯",
            CharacterImage: "李斯",
            background: "秦國皇宮",
            options: ["進軍趙國", "暫緩進軍，富國強兵"],
            nextSteps: [.question(Q5A), .question(Q5B)]
        )
        
        let Q4B = QuestionNode(
            title: "連滅韓趙魏",
            narrative: "加徵農稅使我軍戰力強盛，\n一併付滅韓趙魏三國。\n請問陛下是否繼續進軍他國，\n抑或是暫時休養生息?",
            CharacterName: "李\n斯",
            CharacterImage: "李斯",
            background: "秦國皇宮",
            options: ["兵鋒正盛，繼續進軍他國", "暫緩出兵以調和農民生息"],
            nextSteps: [.question(Q5A), .question(Q5B)]
        )

        let Q3BA = QuestionNode(
            title: "戰事吃緊",
            narrative: "稟陛下，\n前方對韓戰事吃緊，\n是否加徵農稅？\n如此即可解決燃眉之急？",
            CharacterName: "李\n信",
            CharacterImage: "秦國將軍",
            background: "士兵入城",
            options: ["不加農稅，暫緩進軍", "徵收額外稅收以支援前線"],
            nextSteps: [.question(Q4A), .question(Q4B)]
        )
        
        let Q3A = QuestionNode(
            title: "敵國聯盟抵抗",
            narrative: "韓國固然弱小，\n然其求援於趙，\n兵合一處，我軍難以抵擋。\n請問陛下當如何應對？",
            CharacterName: "王\n翦",
            CharacterImage: "樂毅",
            background: "士兵入城",
            options: ["暫緩進軍，以消耗對方實力", "派出間諜離間兩國", "強勢進攻"],
            nextSteps: [.question(Q4A), .question(Q4A), .question(Q3BA)]
        )

        let Q3B = QuestionNode(
            title: "戰事吃緊",
            narrative: "稟陛下，\n前方對韓戰事吃緊，\n是否加徵農稅？\n如此即可解決燃眉之急？",
            CharacterName: "李\n信",
            CharacterImage: "秦國將軍",
            background: "士兵入城",
            options: ["不加農稅，暫緩進軍", "徵收額外稅收以支援前線"],
            nextSteps: [.question(Q4A), .question(Q4A)]
        )
        
        let Q3CA = QuestionNode(
            title: "國內已定",
            narrative: "稟陛下，如今韓國頹弱。\n臣建議兵出函谷關，\n直逼韓國邊境，\n以此稱霸中原。",
            CharacterName: "李\n信",
            CharacterImage: "秦國將軍",
            background: "士兵入城",
            options: ["傳我令，整頓軍力，出兵函谷關", "尚且慢矣，莫急於圖利天下"],
            nextSteps: [.question(Q3B), .ending(e_peace)]
        )

        let Q3C = QuestionNode(
            title: "貪官處理",
            narrative: "陛下整治官吏，\n發現大批貪官，\n試問陛下當如何處置?\n嚴懲不貸抑或是恩威並施?",
            CharacterName: "李\n斯",
            CharacterImage: "李斯",
            background: "中國歷史風格背景",
            options: ["貪腐者，依律當斬", "寬嚴相濟，再犯者定斬不赦"],
            nextSteps: [.question(Q3CA), .question(Q4A)]
        )

        // 第二層
        let Q2A = QuestionNode(
            title: "返秦後，你順利繼承王位",
            narrative: "新王初立，朝局微妙。\n臣斗膽詢問陛下：\n當先修內政，\n抑或先圖外事？",
            CharacterName: "呂\n不\n韋",
            CharacterImage: "呂不韋",
            background: "秦國皇宮",
            options: ["先內後外，整肅吏治", "內外並舉，兵農兼顧", "急攻外敵，建功立威"],
            nextSteps: [.question(Q3C), .question(Q3A), .question(Q3B)]
        )
        let Q2AB = QuestionNode(
            title: "獲得王子信任，而有機會返回秦國",
            narrative: "嬴政為吾之好友。\n而你為秦人，應當返回秦國\n吾雖心裡不捨，\n卻更欲使汝返家。",
            CharacterName: "王\n子",
            CharacterImage: "趙國皇子",
            background: "趙國宮殿",
            options: ["答謝王子並返回秦國", "隱藏鋒芒，居於王子之下"],
            nextSteps: [.question(Q2A), .ending(e_loseChance)]
        )

        let Q2B = QuestionNode(
            title: "受邀與趙國王子共同狩獵",
            narrative: "隨我同獵，\n前方有鹿一頭，\n來人給嬴政弓箭一副，\n使其射之！",
            CharacterName: "王\n子",
            CharacterImage: "趙國皇子",
            background: "獵場",
            options: ["遵命射鹿，求取歡心", "示弱讓功，避其鋒芒", "魯莽逞勇，妄圖弒君"],
            nextSteps: [.ending(e_princeTrap), .question(Q2AB), .ending(e_murderPunish)]
        )

        let Q2C = QuestionNode(
            title: "機會難得，\n是否返回面見秦王",
            narrative: "若久留趙地，則名聲漸淡；\n秦王之位將離你而去。\n不如趁機反秦，\n以面見秦王。",
            CharacterName: "呂\n不\n韋",
            CharacterImage: "呂不韋",
            background: "小巷",
            options: ["返回秦國覲見秦王", "先行安頓觀望"],
            nextSteps: [.question(Q2A), .question(Q2B)]
        )

        // 第一層
        return QuestionNode(
            title: "秦始皇 嬴政",
            narrative: "汝為秦國宗室，為質於趙。\n鄙人願盡綿薄之力，\n助汝返秦、承繼王位。\n事成後勿忘吾之功勞。",
            CharacterName: "呂\n不\n韋",
            CharacterImage: "呂不韋",
            background: "趙國宮殿",
            options: ["結盟呂不韋，伺機返秦"],
            nextSteps: [.question(Q2C)]
        )
    }
}

// 秦二世 胡亥（史實取材：矯詔即位→趙高用事→陳勝吳廣起事→章邯征討→賦役與內鬥）
enum QinErShiFlow {
    static var root: QuestionNode {
        // 結局
        let e_palace = Ending(title: "結局：遭反對勢力聯合推翻", detail: "整治反對勢力手段過猛，遭到群起反叛。", imageName: "宮變")
        let e_happyprince = Ending(title: "結局：安逸王子", detail: "於始皇駕崩後安分守己，終安逸度過一生", imageName: "快樂王子")
        let e_shortHold = Ending(title: "結局：苟延殘喘", detail: "勉力整軍、權宜之計，一時壓制民變，然國本已傷。", imageName: "苟延殘喘")
        let e_split = Ending(title: "結局：群雄割據", detail: "下放權力給地方，使得地方武裝勢力興起，國家面臨崩潰。", imageName: "群雄割據")
        let e_peacecountry = Ending(title: "結局：海內昌平", detail:"雖是篡改遺詔上位，即位後卻勵精圖治，使國家強大安定、海內富足。", imageName: "海內昌盛")

        // 第四層
        let Q4A = QuestionNode(
            title: "人民不堪重負，起兵叛亂",
            narrative: "因徭役過重，人民不滿。\n加之六國餘部作亂，\n全國各地反叛四起。\n陛下當如何應對？",
            CharacterName: "章\n邯",
            CharacterImage: "章邯",
            background: "閱兵",
            options: ["集中精銳，差遣驪山徭役協助作戰", "派遣地方官員自行平亂"],
            nextSteps: [.ending(e_shortHold), .ending(e_split)]
        )

        // 第三層
        let Q3A = QuestionNode(
            title: "國家建設勞民傷財",
            narrative: "阿房宮、皇陵工程複雜大，\n民怨不平，百姓怨聲載道。\n臣建言當暫緩建設，\n使國家休養生息。",
            CharacterName: "言\n官",
            CharacterImage: "秦朝官員",
            background: "秦國皇宮",
            options: ["暫緩工程，安寧百姓", "持續動工，抓緊時間完成"],
            nextSteps: [.ending(e_peacecountry), .question(Q4A)]
        )

        let Q3B = QuestionNode(
            title: "整治反對勢力受阻",
            narrative: "稟陛下，\n包含始皇其餘子嗣，\n欲國家安定，\n必先清除之。",
            CharacterName: "刑\n官",
            CharacterImage: "秦朝官員",
            background: "監牢",
            options: ["為國之安定，必先除之", "朕之手足，不可對之下手"],
            nextSteps: [.ending(e_palace), .question(Q3A)]
        )

        // 第二層
        let Q2A = QuestionNode(
            title: "篡改遺詔順利即位",
            narrative: "新君承繼始皇光輝，\n順利返回咸陽登基，\n國事百廢待舉，\n先處理何事？",
            CharacterName: "李\n斯",
            CharacterImage: "李斯",
            background: "秦國皇宮",
            options: ["重用前朝賢臣", "整治反對勢力"],
            nextSteps: [.question(Q3A), .question(Q3B)]
        )
        
        // 第一層
        return QuestionNode(
            title: "秦二世 胡亥",
            narrative: "始皇駕崩沙丘，\n遺詔指定長子扶蘇即位。\n小的觀王子面相可貴，\n是否篡改遺詔繼承帝位？",
            CharacterName: "趙\n高",
            CharacterImage: "趙高",
            background: "沙丘",
            options: ["與李斯、趙高一同篡改遺詔", "遵從始皇遺詔，使扶蘇即位"],
            nextSteps: [.question(Q2A), .ending(e_happyprince)]
        )
    }
}

// 漢高祖 劉邦（史實取材：鴻門宴→定三秦→約法三章→分封制衡→白登之圍→呂后外戚）
enum HanGaoZhuFlow {
    static var root: QuestionNode {
        // 結局
        let e_defeatbyShawn = Ending(title: "結局：被項羽擊潰", detail: "與無比勇猛的項羽為敵，自身勢力遭到重創，最終敗亡。", imageName: "輸給項羽")
        let e_defeatbyothers = Ending(title: "結局：遭其餘勢力吞併", detail: "於秦末亂世無法獨善其身，遭更大勢力吞併。", imageName: "吞併")
        let e_normalguy = Ending(title: "結局：守法公民", detail: "於天下大亂之際，不為起義事業，居於梟雄之下，安分度過餘生。", imageName: "安分守己")
        let e_splitthemap = Ending(title: "結局：均分天下", detail: "與項羽爭鬥僵持，無法突破，最後雙方議和平分天下。", imageName: "楚河漢界")
        let e_winthebattle = Ending(title: "結局：擊敗項羽，建立大漢", detail: "與項羽爭鬥僵持，無法突破，最後雙方議和平分天下。", imageName: "戰勝項羽")

        // 第五層
        let Q5A = QuestionNode(
            title: "項羽敗局已定",
            narrative: "稟漢王，項羽已被圍困垓下。\n然霸王勇猛無敵，\n我軍士卒不敢上前，\n臣建議加大懸賞。",
            CharacterName: "韓\n信",
            CharacterImage: "韓信",
            background: "千軍萬馬",
            options: ["懸賞獎勵加萬金", "維持現狀，不加懸賞", ],
            nextSteps: [.ending(e_winthebattle), .ending(e_splitthemap)]
        )

        // 第四層
        let Q4A = QuestionNode(
            title: "尋得機會討伐項羽",
            narrative: "臣對漢王有所建言，\n建議漢王另遣韓信分兵，\n於北方另闢戰線，\n使項羽難以兼顧。",
            CharacterName: "張\n良",
            CharacterImage: "張良",
            background: "兵分兩路場景",
            options: ["使韓信與自己同行", "派遣韓信北伐其餘諸侯國"],
            nextSteps: [.ending(e_splitthemap), .question(Q5A)]
        )

        // 第三層
        let Q3A = QuestionNode(
            title: "因事與項羽有矛盾，其邀你赴宴",
            narrative: "稟沛公，\n項王邀請您赴宴於鴻門。\n項王一片真誠，\n只望沛公莫辜負項王好意。",
            CharacterName: "使\n者",
            CharacterImage: "秦國小兵",
            background: "傳信地",
            options: ["赴宴示弱以脫身", "強勢抗衡"],
            nextSteps: [.question(Q4A), .ending(e_defeatbyShawn)]
        )

        // 第二層
        let Q2A = QuestionNode(
            title: "斬白蛇起義",
            narrative: "我軍已初具規模，\n你是否考慮歸於楚懷王，\n以此有所編制，\n嗣後再尋機會另謀出路？",
            CharacterName: "蕭\n何",
            CharacterImage: "蕭何",
            background: "深山",
            options: ["歸順懷王，以謀編制", "獨自發育，抗秦不屈"],
            nextSteps: [.question(Q3A), .ending(e_defeatbyothers)]
        )

        // 第一層
        return QuestionNode(
            title: "漢高祖 劉邦",
            narrative: "大哥，咱們押送徭役逾期，\n按律當斬。\n不如揭竿起義，反抗暴秦，\n謀得一線生機？",
            CharacterName: "樊\n噲",
            CharacterImage: "樊噲",
            background: "深山",
            options: ["揭竿而起，謀取生機", "安分守己，仍盡責押送徭役"],
            nextSteps: [.question(Q2A), .ending(e_normalguy)]
        )
    }
}

// 漢武帝 劉徹（史實取材：馬邑之謀→河西走廊→漠北決戰→鹽鐵官營與平準→獨尊儒術→輪臺詔）
enum HanWuDiFlow {
    static var root: QuestionNode {
        // 結局
        let e_xiongnuVictory = Ending(title: "結局：北伐告捷，開疆擴土", detail: "遠征連戰連捷，開拓河西走廊，漠北一度清野，使漠南無王庭，國威大振！", imageName: "北伐大捷")
        let e_stopthewar = Ending(title: "結局：及時止損", detail: "止戰以讓百姓休養生息，使國庫不至於虧空，然而匈奴隱患未除。", imageName: "百姓復耕")
        let e_xiongnudog = Ending(title: "結局：順從匈奴", detail: "對匈奴一再忍讓，與文景二帝一同累積國立，使人民免於戰爭，卻有失國格。", imageName: "歸順匈奴")

        // 第四層
        let Q4A = QuestionNode(
            title: "漠南之戰大捷",
            narrative: "稟告皇上，我軍北伐連捷，\n匈奴不敢再犯境。\n然卻徘徊於漠北不散，\n請陛下準我北追匈奴。",
            CharacterName: "衛\n青",
            CharacterImage: "衛青",
            background: "寒冷北境",
            options: ["持續北追匈奴", "適可而止，止戰以息"],
            nextSteps: [.ending(e_xiongnuVictory), .ending(e_stopthewar)]
        )


        // 第三層
        let Q3A = QuestionNode(
            title: "漢匈關係決裂",
            narrative: "稟陛下，匈奴大舉犯境。\n末將願領兵出征，\n勢必戰勝匈奴，\n以此報答陛下知遇之恩。",
            CharacterName: "衛\n青",
            CharacterImage: "衛青",
            background: "士兵入城",
            options: ["大舉遠征，出擊北境"],
            nextSteps: [.question(Q4A)]
        )

        // 第二層
        let Q2A = QuestionNode(
            title: "農耕連年豐收，匈奴索要糧食",
            narrative: "稟陛下，匈奴索要糧食，\n恰巧我國糧食豐收，\n民富且糧多，\n是否給予糧食於匈奴？",
            CharacterName: "董\n仲\n舒",
            CharacterImage: "董仲舒",
            background: "會議室",
            options: ["嚴以回絕，決裂漢匈關係", "忍氣吞聲，給予糧食"],
            nextSteps: [.question(Q3A), .ending(e_xiongnudog)]
        )
        let Q2B = QuestionNode(
            title: "儒家思想有成，然外敵環伺",
            narrative: "稟告皇上，歷經文景兩帝，\n我國已然兵精糧足，\n對於匈奴不需再忍讓，\n應派軍出北境攻打匈奴",
            CharacterName: "將\n士",
            CharacterImage: "明朝武將",
            background: "閱兵",
            options: ["派軍出征", "暫緩出兵，維持良好漢匈關係"],
            nextSteps: [.question(Q3A), .question(Q2A)]
        )

        // 第一層
        return QuestionNode(
            title: "漢武帝 劉徹",
            narrative: "稟陛下，歷代皆遵道家，\n然如今國富民強，\n儒家思想利於治國，\n應當予以變革？",
            CharacterName: "董\n仲\n舒",
            CharacterImage: "董仲舒",
            background: "會議室",
            options: ["維持黃老之術", "罷黜百家，獨尊儒術"],
            nextSteps: [.question(Q2A), .question(Q2B)]
        )
    }
}

// 唐太宗 李世民（玄武門之變→貞觀納諫→邊疆策略/內政取捨）
enum TangTaiZongFlow {
    static var root: QuestionNode {
        // 結局
        let e_zhenguanProsper = Ending(title: "結局：貞觀盛世", detail: "於魏徵等賢才輔佐下，廣納諫言、輕徭薄賦、慎刑恤民，國泰民安，史稱貞觀之治。", imageName: "貞觀盛世")
        let e_violentEnding = Ending(title: "結局：殘暴形象難除，不利統治", detail: "以殘暴手段血洗太子府，遭萬民唾棄，雖繼承帝位，卻是暴君形象。", imageName: "逃難貴族")
        let e_PeaceRoyalty = Ending(title: "結局：安享餘生的快樂王爺", detail: "無心爭奪帝位，安於王爺身份，享樂無窮。", imageName: "唐朝貴族")
        let e_ambition = Ending(title: "結局：遭李淵猜忌，無緣帝位", detail: "過早暴露野心，使皇帝有所猜疑，最終無緣帝位。", imageName: "無緣帝位")
        let e_suspect = Ending(title: "結局：有所前科，遭太子提防", detail: "過早暴露野心，使太子有所防備，最終無緣帝位。", imageName: "相互猜疑")
        let e_riot = Ending(title: "結局：將士暴動，遭亂軍沖殺而亡", detail: "過早暴露野心，使太子有所防備，最終無緣帝位。", imageName: "士兵衝城")

        // 第五層
        let Q5A = QuestionNode(
            title: "李淵被迫封你為太子",
            narrative: "稟秦王，如今太子已除，\n其舊部人才濟濟，\n應顯露坦蕩胸襟，\n接納其中人才。",
            CharacterName: "房\n玄\n齡",
            CharacterImage: "房玄齡",
            background: "豪宅",
            options: ["通通抹殺，盡數斬除禍患", "招攬人才，以利統治"],
            nextSteps: [.ending(e_violentEnding), .ending(e_zhenguanProsper)]
        )
        
        // 第四層
        let Q4A = QuestionNode(
            title: "設伏太子奏效",
            narrative: "稟秦王，我部埋伏擒獲太子，\n現關押於監牢之中，\n萬不可錯失良機，\n應藉機除之而後快。",
            CharacterName: "尉\n遲\n恭",
            CharacterImage: "宋朝武將",
            background: "燕王府",
            options: ["下狠手除去太子"],
            nextSteps: [.question(Q5A)]
        )

        let Q4B = QuestionNode(
            title: "太子狀告皇上",
            narrative: "朕知曉你有所功勞，\n本應輔佐太子治國，\n然太子說你有意謀反，此話當真？",
            CharacterName: "李\n淵",
            CharacterImage: "唐高祖李淵",
            background: "豪華宮殿",
            options: ["非也，一切盡是誤會", "父皇不公，吾之才華更適於承繼帝位"],
            nextSteps: [.ending(e_suspect), .ending(e_ambition)]
        )

        let Q4C = QuestionNode(
            title: "太子部下躁動",
            narrative: "太子部下知曉太子被困，\n急於解救太子而暴動，\n現已圍困城門，\n殿下當如何處置？",
            CharacterName: "房\n玄\n齡",
            CharacterImage: "房玄齡",
            background: "燕王府",
            options: ["以太子人頭震懾將士", "以言語跟將士們周旋"],
            nextSteps: [.question(Q5A), .ending(e_riot)]
        )

        // 第三層
        let Q3A = QuestionNode(
            title: "太子步步緊逼",
            narrative: "世民功勞過大，\n危急我繼承帝位，\n為兄建議你好自為之，\n否則休怪我無情。",
            CharacterName: "李\n建\n成",
            CharacterImage: "李建成",
            background: "豪華宮殿",
            options: ["順從太子，收斂鋒芒", "表面答應，私下密謀反擊之策"],
            nextSteps: [.ending(e_PeaceRoyalty), .question(Q4A)]
        )
        
        let Q3B = QuestionNode(
            title: "太子遭遇埋伏",
            narrative: "吾弟世民，我倆本兄弟，\n如今為了帝位僵持於此，\n有傷兄弟之情，不妥，\n能否放下刀槍和談？",
            CharacterName: "李\n建\n成",
            CharacterImage: "李建成",
            background: "燕王府",
            options: ["解除武裝，與太子和談", "先下手為強，射殺太子"],
            nextSteps: [.question(Q4B), .question(Q4C)]
        )

        // 第二層
        let Q2A = QuestionNode(
            title: "設計玄武門之變",
            narrative: "稟秦王，此處適合埋伏，\n待日誘使太子經過，\n我部人馬可於此設伏，\n一舉除去太子。",
            CharacterName: "房\n玄\n齡",
            CharacterImage: "房玄齡",
            background: "亮城門",
            options: ["念及兄弟情誼，不下狠手", "答應計策，並收買城門守將"],
            nextSteps: [.question(Q3A), .question(Q3B)]
        )

        // 第一層
        return QuestionNode(
            title: "唐太宗 李世民",
            narrative: "殿下戰功赫赫，\n可惜並非長子身份，\n應當奮起反抗，\n以此繼承帝位！",
            CharacterName: "房\n玄\n齡",
            CharacterImage: "房玄齡",
            background: "豪華宮殿",
            options: ["設計玄武門之變", "安於現狀"],
            nextSteps: [.question(Q2A), .ending(e_PeaceRoyalty)]
        )
    }
}

// 明太祖 朱元璋（群雄逐鹿→洪武新政→胡藍之獄/里甲衛所）
enum MingTaiZuFlow {
    static var root: QuestionNode {
        // 結局
        let e_monk = Ending(title: "結局：得道高僧", detail: "不受亂世所擾，一心向佛，於佛家修為甚高，成為佛家聖人。", imageName: "得道高僧")
        let e_littleking = Ending(title: "結局：佔山為王，成一方勢力", detail: "攻下山中營寨並建立根據地，於此為王，成地方勢力。", imageName: "佔地為王")
        let e_betargeted = Ending(title: "結局：遭元廷圍攻而亡", detail: "過早稱王，遭元軍圍剿，不敵而亡。", imageName: "蒙古圍攻")
        let e_weak = Ending(title: "結局：擊潰元廷卻無力再征天下", detail: "擊潰元廷後元氣大傷，無法再與群雄爭奪天下。", imageName: "無力再戰")
        let e_rich = Ending(title: "結局：勢力龐大，足以一統天下", detail: "先後消滅兩梟雄，奪得富庶南方，北伐元廷勢在必行。", imageName: "王師")
        let e_defeated = Ending(title: "結局：不敵多方勢力圍攻", detail: "陳友諒偷襲我軍後方，我軍腹背受敵，最終敗亡。", imageName: "農民潰逃")
        let e_splittheworld = Ending(title: "結局：二王共治天下", detail: "與張士誠討伐元廷有功，商議一同治理天下。", imageName: "兩軍議和")

        // 第五層
        let Q5A = QuestionNode(
            title: "消滅最大勁敵",
            narrative: "陳友諒對我軍威脅最大，\n如今被我軍消滅，\n一統天下勢在必得！\n當發兵討伐張士誠！",
            CharacterName: "徐\n達",
            CharacterImage: "徐達",
            background: "沙場",
            options: ["發兵張士誠一統南方", "結盟張士誠共討元廷"],
            nextSteps: [.ending(e_rich), .ending(e_splittheworld)]
        )
        
        let Q5B = QuestionNode(
            title: "奪得富庶資源",
            narrative: "稟大帥，擊潰張士誠後，\n奪得其地盤與財寶，\n以此充實我軍，\n我軍下步當如何？",
            CharacterName: "徐\n達",
            CharacterImage: "徐達",
            background: "財寶",
            options: ["北伐元庭", "西討陳友諒"],
            nextSteps: [.ending(e_defeated), .ending(e_rich)]
        )
        
        // 第四層
        let Q4A = QuestionNode(
            title: "元末群雄爭霸",
            narrative: "稟大帥，我軍四面環敵，\n北有元庭、東有張士誠，\n西有陳友諒虎視眈眈，\n我軍當優先抗擊何者？",
            CharacterName: "徐\n達",
            CharacterImage: "徐達",
            background: "獵場",
            options: ["北伐元庭", "西討陳友諒", "東征張士誠"],
            nextSteps: [.ending(e_weak), .question(Q5A), .question(Q5B)]
        )

        // 第三層
        let Q3A = QuestionNode(
            title: "扶搖直上，一飛沖天",
            narrative: "郭大帥戰亡，\n作為女婿繼承其基業，\n重八你掌管義軍，\n當如何安排起義軍？",
            CharacterName: "馬\n氏",
            CharacterImage: "馬氏",
            background: "小屋",
            options: ["猥瑣發育，緩慢稱王", "優先稱王，與元朝分庭抗禮"],
            nextSteps: [.question(Q4A), .ending(e_betargeted)]
        )

        let Q3B = QuestionNode(
            title: "能力出眾，繼承帥位",
            narrative: "郭大帥馬革裹屍，\n大哥才氣出眾，\n於弟兄之間頗具威望，\n當如何安排起義軍？",
            CharacterName: "徐\n達",
            CharacterImage: "徐達",
            background: "軍營",
            options: ["緩慢稱王，屯兵積糧", "四處攻伐，佔山為王"],
            nextSteps: [.question(Q4A), .ending(e_littleking)]
        )

        // 第二層
        let Q2A = QuestionNode(
            title: "得馬氏青睞",
            narrative: "朱重八三生有幸，\n吾家養女馬氏，\n對汝情有獨鍾，\n你是否願與其結為連理？",
            CharacterName: "郭\n子\n興",
            CharacterImage: "郭子興",
            background: "張燈結綵",
            options: ["與馬氏結為連理", "感情不可強求，不予理睬"],
            nextSteps: [.question(Q3A), .question(Q3B)]
        )

        // 第一層
        return QuestionNode(
            title: "明太祖 朱元璋",
            narrative: "元庭荒淫無度，\n天下奮起反抗之，\n大哥何不隨我參軍，\n謀取生計？",
            CharacterName: "徐\n達",
            CharacterImage: "徐達",
            background: "軍營",
            options: ["安於出家當和尚", "棄文從武，加入紅巾軍"],
            nextSteps: [.ending(e_monk), .question(Q2A)]
        )
    }
}

// 明成祖 朱棣（靖難之役→遷都北京→永樂大典/下西洋/北征）
enum MingChengZuFlow {
    static var root: QuestionNode {
        // 結局
        let e_normalguy = Ending(title: "結局：貶為庶人", detail: "遭建文帝削藩而貶為庶人，一生平庸。", imageName: "落魄皇族")
        let e_betargeted = Ending(title: "結局：遭南軍覆滅", detail: "不敵建文帝，叛亂遭平，無緣帝位。", imageName: "被圍剿")
        let e_kingbutnotgood = Ending(title: "結局：名聲敗壞但奪得帝位", detail: "靖難之役奪得本不屬於自己的皇位，被天下所詬病。", imageName: "非議皇帝")
        let e_badrepetition = Ending(title: "結局：奪得皇位，但敗盡名聲", detail: "假意和談卻進軍南京，不談武德為天下人所不齒。", imageName: "怒斥皇帝")
        let e_thenorthking = Ending(title: "結局：南北分治，統領北方", detail: "與南方建文帝和談，商議共治天下。", imageName: "南北分治")

        // 第四層
        let Q4A = QuestionNode(
            title: "周遭城池全數拿下",
            narrative: "稟燕王，\n周圍城池已盡數拿下，\n南京勢單力薄，\n欲與我軍談和。",
            CharacterName: "張\n玉",
            CharacterImage: "明朝武將",
            background: "中國歷史風格背景",
            options: ["停止進軍，接受談和", "假意接受談和，尋機偷襲進城", "不理會談和，直取南京"],
            nextSteps: [.ending(e_thenorthking), .ending(e_badrepetition), .ending(e_kingbutnotgood)]
        )

        // 第三層
        let Q3A = QuestionNode(
            title: "壯大勢力，進軍南京",
            narrative: "得寧王助力，\n我軍勢力壯大，\n已有實力與朝廷抗衡，\n燕王當直取南京？",
            CharacterName: "張\n玉",
            CharacterImage: "明朝武將",
            background: "千軍萬馬",
            options: ["圍點打圓，逐取周邊城池以包圍南京", "大軍開拔，兵鋒直指南京"],
            nextSteps: [.question(Q4A), .ending(e_kingbutnotgood)]
        )

        // 第二層
        let Q2A = QuestionNode(
            title: "孤掌難鳴",
            narrative: "稟燕王，我軍勢單力薄，\n請燕王說服寧王協助起義，\n以此壯大我軍勢力，\n進軍南京指日可待。",
            CharacterName: "張\n玉",
            CharacterImage: "明朝武將",
            background: "會議室",
            options: ["結盟寧王", "獨鬥南軍"],
            nextSteps: [.question(Q3A), .ending(e_betargeted)]
        )

        // 第一層
        return QuestionNode(
            title: "明成祖 朱棣",
            narrative: "太祖高皇帝病逝，\n如今建文帝即位，\n採取削藩政策危急我方，\n是否奮起反抗？",
            CharacterName: "姚\n廣\n孝",
            CharacterImage: "姚廣孝",
            background: "燕王府",
            options: ["順從削藩政策", "反抗建文朝"],
            nextSteps: [.ending(e_normalguy), .question(Q2A)]
        )
    }
}

#Preview {
    SecondTab()
}
