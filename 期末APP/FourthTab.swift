//
//  FourthTab.swift
//  期末APP
//
//  Created by 114-1iosClassStudent02 on 2025/12/11.
//

import SwiftUI

// MARK: - Model

struct Emperor: Identifiable {
    let id = UUID()
    let name: String
    let abilities: [Ability]
    let portraitImageName: String?
    let dramaImageName: String?
    let description: String
}

extension Emperor {
    var wikipediaURL: URL? {
        let base = "https://zh.m.wikipedia.org/wiki/"
        guard let encoded = name.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) else {
            return nil
        }
        return URL(string: base + encoded)
    }
}

struct Ability: Identifiable {
    let id = UUID()
    let title: String
    let value: Double
}

struct HorizontalBarChart: View {
    let abilities: [Ability]
    let maxValue: Double

    init(abilities: [Ability], maxValue: Double = 100) {
        self.abilities = abilities
        self.maxValue = maxValue
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            ForEach(abilities) { ability in
                BarRow(title: ability.title, value: ability.value, maxValue: maxValue)
            }
        }
        .accessibilityElement(children: .contain)
    }
}

struct BarRow: View {
    let title: String
    let value: Double
    let maxValue: Double

    var ratio: Double {
        guard maxValue > 0 else { return 0 }
        return min(max(value / maxValue, 0), 1)
    }

    var body: some View {
        HStack(alignment: .center, spacing: 10) {
            Text(title)
                .font(.caption)
                .frame(width: 42, alignment: .leading)

            GeometryReader { geo in
                let barWidth = geo.size.width
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 6)
                        .fill(Color.gray.opacity(0.15))

                    RoundedRectangle(cornerRadius: 6)
                        .fill(LinearGradient(colors: [Color.blue.opacity(0.85), Color.indigo.opacity(0.6)],
                                             startPoint: .leading, endPoint: .trailing))
                        .frame(width: barWidth * ratio)
                        .animation(.easeOut(duration: 0.35), value: ratio)
                }
            }
            .frame(height: 14)

            Text("\(Int(value))")
                .font(.caption2)
                .foregroundStyle(.secondary)
                .frame(width: 32, alignment: .trailing)
        }
        .frame(height: 22)
    }
}

struct MiniAbilityBars: View {
    let abilities: [Ability]

    private var topThree: [Ability] {
        Array(abilities.sorted { $0.value > $1.value }.prefix(3))
    }

    var body: some View {
        HStack(spacing: 6) {
            ForEach(topThree) { ability in
                HStack(spacing: 4) {
                    Text(ability.title)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                    GeometryReader { geo in
                        let width = max(10, (geo.size.width) * min(max(ability.value / 100, 0), 1))
                        RoundedRectangle(cornerRadius: 4)
                            .fill(LinearGradient(colors: [.blue.opacity(0.9), .indigo.opacity(0.7)],
                                                 startPoint: .leading, endPoint: .trailing))
                            .frame(width: width, height: 6)
                    }
                    .frame(width: 50, height: 6)
                }
                .padding(.horizontal, 6)
                .padding(.vertical, 4)
                .background(.ultraThinMaterial, in: Capsule())
                .overlay(
                    Capsule().strokeBorder(.white.opacity(0.15))
                )
            }
        }
    }
}

struct EmperorDetailView: View {
    let emperor: Emperor

    var body: some View {
        ScrollView {
            VStack(alignment: .center, spacing: 18) {

                Text(emperor.name)
                    .font(.largeTitle.bold())
                    .frame(maxWidth: .infinity, alignment: .center)

                HStack(alignment: .top, spacing: 16) {
                    // 畫像
                    Group {
                        if let portrait = emperor.portraitImageName, !portrait.isEmpty {
                            Image(portrait)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 170)
                                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                                .shadow(color: .black.opacity(0.15), radius: 8, x: 0, y: 6)
                                .accessibilityLabel(Text("畫像"))
                        } else {
                            ZStack {
                                RoundedRectangle(cornerRadius: 16, style: .continuous)
                                    .fill(Color.gray.opacity(0.15))
                                Text(String(emperor.name.prefix(1)))
                                    .font(.largeTitle.bold())
                                    .foregroundStyle(.secondary)
                            }
                            .frame(width: 170, height: 170)
                            .shadow(color: .black.opacity(0.1), radius: 6, x: 0, y: 4)
                        }
                    }

                    // 長條圖
                    VStack(alignment: .leading, spacing: 10) {
                        Text("能力")
                            .font(.title2.bold())
                            .frame(maxWidth: .infinity, alignment: .leading)

                        HorizontalBarChart(abilities: emperor.abilities)
                    }
                    .padding(14)
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .strokeBorder(.white.opacity(0.15))
                    )
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .frame(maxWidth: .infinity, alignment: .center)

                if let drama = emperor.dramaImageName, !drama.isEmpty {
                    VStack(alignment: .center, spacing: 10) {
                        Text("人物繪像")
                            .font(.title2.bold())
                            .frame(maxWidth: .infinity, alignment: .center)
                        Image(drama)
                            .resizable()
                            .scaledToFit()
                            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                            .shadow(color: .black.opacity(0.15), radius: 8, x: 0, y: 6)
                    }
                    .padding(14)
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .strokeBorder(.white.opacity(0.15))
                    )
                    .frame(maxWidth: .infinity, alignment: .center)
                }

                VStack(alignment: .leading, spacing: 10) {
                    Text("介紹")
                        .font(.title2.bold())
                        .frame(maxWidth: .infinity, alignment: .center)
                    Text(emperor.description)
                        .font(.title3)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.leading)
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .strokeBorder(.white.opacity(0.15))
                )
                .frame(maxWidth: .infinity, alignment: .center)

                // 維基百科連結
                if let url = emperor.wikipediaURL {
                    Link(destination: url) {
                        HStack(spacing: 8) {
                            Image(systemName: "safari")
                            Text("在維基百科閱讀更多")
                                .fontWeight(.semibold)
                        }
                        .font(.body)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                        .frame(maxWidth: .infinity)
                        .background(.blue.opacity(0.15), in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .strokeBorder(.white.opacity(0.2))
                        )
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(Text("前往維基百科 \(emperor.name) 條目"))
                }
            }
            .padding()
        }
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
        .navigationTitle(emperor.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct EmperorRow: View {
    let emperor: Emperor

    var body: some View {
        HStack(spacing: 12) {
            if let img = emperor.portraitImageName, !img.isEmpty {
                Image(img)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 54, height: 54)
                    .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                    .shadow(color: .black.opacity(0.08), radius: 4, x: 0, y: 3)
            } else {
                ZStack {
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .fill(Color.gray.opacity(0.2))
                    Text(String(emperor.name.prefix(1)))
                        .font(.headline)
                        .foregroundStyle(.secondary)
                }
                .frame(width: 54, height: 54)
            }

            VStack(alignment: .leading, spacing: 6) {
                Text(emperor.name)
                    .font(.headline)

                MiniAbilityBars(abilities: emperor.abilities)
            }
        }
        .padding(.vertical, 6)
    }
}


struct FourthTab: View {
    @State private var searchText: String = ""

    private let emperors: [Emperor] = [
        Emperor(
            name: "秦始皇",
            abilities: [
                Ability(title: "軍事", value: 98),
                Ability(title: "政務", value: 95),
                Ability(title: "改革", value: 100),
                Ability(title: "內政", value: 65),
                Ability(title: "外交", value: 80)
            ],
            portraitImageName: "秦始皇",
            dramaImageName: "秦王政",
            description: "秦始皇（前259年2月18日—前210年7月11日），嬴姓，名政，史書多稱秦王政或始皇帝。他出生於趙國首都邯鄲，是秦莊襄王之子。十三歲繼位秦國君主，親政後，他採納遠交近攻的策略，重用李斯、尉繚等人才，以驚人的速度和魄力，從公元前230年至前221年，先後滅韓、魏、楚、燕、趙、齊六國，完成了中國歷史上的首次大一統。統一六國後，秦王政認為傳統的「王」稱號不足以彰顯其功業，遂創造了「皇帝」這一至高無上的新稱號，自稱「始皇帝」，意在成為萬世帝業的開創者。這是中國歷史上第一個使用「皇帝」稱號的君主。在制度建設上，秦始皇奠定了中國兩千餘年專制政治的基本格局。他廢除了西周以來的分封制，在地方上全面推行郡縣制，將全國分為三十六郡，郡下設縣，所有地方官員都由中央直接任免，建立了高度集中的中央集權制度。中央設三公九卿，協助皇帝處理政務，使皇權達到前所未有的高度。"
        ),

        Emperor(
            name: "漢高祖",
            abilities: [
                Ability(title: "軍事", value: 85),
                Ability(title: "政務", value: 92),
                Ability(title: "改革", value: 80),
                Ability(title: "內政", value: 95),
                Ability(title: "外交", value: 70)
            ],
            portraitImageName: "漢高祖",
            dramaImageName: "劉邦畫像",
            description: "漢高祖劉邦（前256年或前247年—前195年），字季，是中國歷史上首位平民出身的皇帝。他開創了長達四百餘年的漢朝基業，對漢民族的形成與漢文化的發展有著奠基性的貢獻。劉邦出身沛縣農家，早年任秦朝的泗水亭長（相當於現在的派出所所長）。他性格豁達、不拘小節，且具備極強的人格魅力。秦亡後，劉邦被實力強大的項羽封為漢王，困於巴蜀漢中。隨後爆發了為期四年的楚漢戰爭。儘管劉邦在軍事才華上不及項羽，且在戰爭初期多次戰敗，但他具備卓越的政治智慧與用人藝術。劉邦的一生極具傳奇色彩。他雖然有時表現得「流氓氣」十足（如辱罵儒生、逃亡時推兒女下車），但他具備知人善任、虛心納諫的領袖特質。他深知自己的局限性，並能讓不同背景的才俊為其效力。"
        ),
        Emperor(
            name: "漢文帝",
            abilities: [
                Ability(title: "軍事", value: 70),
                Ability(title: "政務", value: 92),
                Ability(title: "改革", value: 86),
                Ability(title: "內政", value: 94),
                Ability(title: "外交", value: 78)
            ],
            portraitImageName: "漢文帝",
            dramaImageName: "漢文帝畫像",
            description: "漢文帝劉恆（前203年－前157年），是漢高祖劉邦的第四子，西漢第五位皇帝。如果說秦始皇代表了威嚴與擴張，漢高祖代表了開創與爭霸，那麼漢文帝則代表了仁慈、節儉與休養生息。他在位二十三年，與其子漢景帝共同開創了中國歷史上第一個盛世——「文景之治」。漢文帝死後廟號為「太宗」，他是西漢少數擁有廟號的皇帝之一。他以「德」化民，使漢朝在經歷秦末戰亂後，迅速恢復了元氣。史書形容當時的社會「京師之錢累巨萬，貫朽而不可校；太倉之粟陳陳相因，充溢露積於外，至腐敗不可食」。他用一種近乎「柔性」的力量，穩固了漢朝的根基，也為後來的漢武帝大刀闊斧的開疆拓土積攢了雄厚的物質資本。"
        ),
        Emperor(
            name: "漢武帝",
            abilities: [
                Ability(title: "軍事", value: 75),
                Ability(title: "政務", value: 96),
                Ability(title: "改革", value: 90),
                Ability(title: "內政", value: 100),
                Ability(title: "外交", value: 82)
            ],
            portraitImageName: "漢武帝",
            dramaImageName: "漢武帝畫像",
            description: "漢武帝劉徹（前156年－前87年），是西漢第七位皇帝。他在位長達54年，是中國歷史上在位時間最長的皇帝之一（僅次於清朝康熙、乾隆）。如果說漢文帝、漢景帝是透過「守成」積累財富，那麼漢武帝則是將這些財富轉化為「擴張」與「變革」的動力。他使漢朝進入了鼎盛時期，但也因晚年的窮兵黩武而留下了複雜的歷史評價。漢武帝是一位極具矛盾魅力的皇帝。他既是偉大的開拓者，也是嚴酷的獨裁者。他奠定了中國兩千年來「外儒內法」（表面尊儒，實則用法家手段統治）的政治格局，讓「漢」這個字，從此成為一個民族與文明的永恆標籤。"
        ),

        Emperor(
            name: "漢光武帝",
            abilities: [
                Ability(title: "軍事", value: 98),
                Ability(title: "政務", value: 94),
                Ability(title: "改革", value: 85),
                Ability(title: "內政", value: 95),
                Ability(title: "外交", value: 88)
            ],
            portraitImageName: "漢光武帝",
            dramaImageName: "漢光武帝畫像",
            description: "漢光武帝劉秀（前5年－57年），字文叔，是東漢的開國皇帝。如果說中國歷史上有哪位皇帝的一生像是「開了外掛」的小說男主角，那非劉秀莫屬。他不僅是一位傑出的軍事家和政治家，更因其優良的品格、儒雅的氣質以及對功臣的寬厚，被許多史學家稱為中國歷史上「政治評價最接近完美」的皇帝。劉秀的一生幾乎沒有污點：他對妻子陰麗華始終如一，對部下推心置腹，對百姓仁慈寬厚。他以一介布衣，在亂世中憑藉才幹與德行重建了漢室江山。史學家嚴耕望曾評價，劉秀是中國歷史上唯一一個能將「開國皇帝」與「守成之主」的優點完美結合的領袖。"
        ),

        Emperor(
            name: "漢昭烈帝",
            abilities: [
                Ability(title: "軍事", value: 78),
                Ability(title: "政務", value: 85),
                Ability(title: "改革", value: 70),
                Ability(title: "內政", value: 90),
                Ability(title: "外交", value: 92)
            ],
            portraitImageName: "劉備",
            dramaImageName: "漢昭烈帝",
            description: "漢昭烈帝劉備（161年－223年），字玄德，是三國時期蜀漢的開國皇帝。在《三國演義》的渲染下，他被塑造成仁義的化身；而在真實歷史中，他則是一位擁有驚人毅力、卓越梟雄氣概與極強人格魅力的領袖。他從一介「織席販履」的沒落皇族，歷經無數次失敗與流亡，最終在六十歲高齡時稱帝，建立蜀漢。雖然蜀漢是三國中實力最弱的一方，但劉備在亂世中豎起的仁義旗幟，使其成為後世文學與歷史中最受同情的英雄人物。"
        ),

        Emperor(
            name: "隋煬帝",
            abilities: [
                Ability(title: "軍事", value: 78),
                Ability(title: "政務", value: 70),
                Ability(title: "改革", value: 95),
                Ability(title: "內政", value: 30),
                Ability(title: "外交", value: 85)
            ],
            portraitImageName: "隋煬帝",
            dramaImageName: "楊廣",
            description: "隋煬帝楊廣（569年－618年），是隋朝的第二位皇帝。他是中國歷史上最具爭議性的君主之一。在傳統史書中，他常被描繪成暴虐、荒淫、敗家的典型「亡國之君」；然而在現代史觀下，他所推行的多項宏大工程，卻對中國後世兩千年的發展產生了不可磨滅的貢獻。"
        ),

        Emperor(
            name: "唐太宗",
            abilities: [
                Ability(title: "軍事", value: 100),
                Ability(title: "政務", value: 98),
                Ability(title: "改革", value: 90),
                Ability(title: "內政", value: 96),
                Ability(title: "外交", value: 98)
            ],
            portraitImageName: "唐太宗",
            dramaImageName: "秦王李世民",
            description: "唐太宗李世民（598年－649年），是唐朝第二位皇帝。他是中國歷史上最受推崇的帝王之一，被視為「明君」的典範。他不僅是一位軍事天才，更是一位深諳治國之道的政治家。他在位期間開創了著名的「貞觀之治」，為大唐兩百多年的基業奠定了最堅實的基礎。儘管晚年他也曾有過征討高句麗失利或迷信丹藥的遺憾，但瑕不掩瑜。他開創的開明、包容、強大的大唐氣象，至今仍是中華文明最引以為傲的記憶。"
        ),
        Emperor(
            name: "唐高宗",
            abilities: [
                Ability(title: "軍事", value: 96),
                Ability(title: "政務", value: 88),
                Ability(title: "改革", value: 85),
                Ability(title: "內政", value: 92),
                Ability(title: "外交", value: 95)
            ],
            portraitImageName: "唐高宗",
            dramaImageName: "李治",
            description: "唐高宗李治（628年－683年），是唐朝第三位皇帝。在傳統印象中，他常被塑造成夾在強勢父親（唐太宗）與強悍妻子（武則天）之間的「軟弱」君主。然而，現代史學界對其評價已大幅翻轉。事實上，他在位三十四年期間，不僅守住了「貞觀之治」的成果，更開創了「永徽之治」，並使唐朝的版圖達到了歷史上的最高峰。後世常因武則天奪位而責備李治「昏懦」，但若看其統治數據：大唐疆域最廣、人口增長迅速、法制健全。清代史學家王夫之曾為其平反，認為他具備「寬仁之德」與「剛斷之志」。"
        ),
        Emperor(
            name: "唐玄宗",
            abilities: [
                Ability(title: "軍事", value: 82),
                Ability(title: "政務", value: 85),
                Ability(title: "改革", value: 88),
                Ability(title: "內政", value: 80),
                Ability(title: "外交", value: 90)
            ],
            portraitImageName: "唐玄宗",
            dramaImageName: "李隆基",
            description: "唐玄宗李隆基（685年－762年），又稱唐明皇。他是唐朝在位時間最長的皇帝（44年），也是一位將大唐推向人類文明巔峰，卻又親手將其推向深淵的悲劇英雄。他的一生完美詮釋了何謂「虎頭蛇尾」：前半生精明強幹，開創了史稱「開元盛世」的黃金時代；後半生荒廢政事，引發了扭轉大唐國運的「安史之亂」。唐玄宗是中國皇帝中最具傳奇色彩的人物。他有開國者的剛毅，有守成者的睿智，卻也有亡國者的昏聵。"
        ),

        Emperor(
            name: "宋太祖",
            abilities: [
                Ability(title: "軍事", value: 92),
                Ability(title: "政務", value: 95),
                Ability(title: "改革", value: 94),
                Ability(title: "內政", value: 96),
                Ability(title: "外交", value: 75)
            ],
            portraitImageName: "宋太祖",
            dramaImageName: "趙匡胤",
            description: "宋太祖趙匡胤（927年－976年），是北宋的開國皇帝。在中國歷代開國君主中，他以「不嗜殺」和「崇文抑武」著稱。他結束了自唐末以來長達七十多年的「五代十國」大分裂局面，並通過一系列高明的政治手段，解決了中國歷史上長久以來的軍閥割據難題，開啟了文化極度繁榮的大宋王朝。宋太祖趙匡胤是一位具備「高度政治智慧」的領袖。他以武將身份結束武人政治，以開國皇帝身份開創文治格局。"
        ),
        Emperor(
            name: "宋欽宗",
            abilities: [
                Ability(title: "軍事", value: 20),
                Ability(title: "政務", value: 40),
                Ability(title: "改革", value: 15),
                Ability(title: "內政", value: 30),
                Ability(title: "外交", value: 10)
            ],
            portraitImageName: "宋欽宗",
            dramaImageName: "趙桓",
            description: "宋欽宗趙桓（1100年－1156年），是北宋最後一位皇帝。他在位時間極短（僅約一年多），卻經歷了中國歷史上最慘烈的變局——「靖康之禍」。他在歷史上常被視為一個平庸、軟弱且倒霉的「背鍋者」，在父皇宋徽宗留下的爛攤子中掙扎，最終在金人的鐵蹄下結束了北宋的統治。關於欽宗的死因，民間流傳著一個悲慘的故事：據《大槐安國志》記載，金朝海陵王完顏亮強迫年邁的欽宗參加賽馬比賽，欽宗不慎墜馬，被亂馬踩踏而死。雖然史學界對此說法仍有爭議，但其客死異鄉的悲涼事實是不爭的。"
        ),
        Emperor(
            name: "宋高宗",
            abilities: [
                Ability(title: "軍事", value: 65),
                Ability(title: "政務", value: 88),
                Ability(title: "改革", value: 80),
                Ability(title: "內政", value: 82),
                Ability(title: "外交", value: 60)
            ],
            portraitImageName: "宋高宗",
            dramaImageName: "趙構",
            description: "宋高宗趙構（1107年－1187年），是南宋的開國皇帝。他在歷史上的評價極其兩極：一方面，他在北宋滅亡的廢墟中重建了宋朝，並在金人的窮追猛打下保住了華夏文化的血脈，開創了南宋長達150餘年的基業；另一方面，他因主導「紹興和議」、殺害民族英雄岳飛，被後世打上了「軟弱、自私、投降主義」的烙印。清代史學家評價趙構「有開創之功，無收復之志」。"
        ),

        Emperor(
            name: "元太祖",
            abilities: [
                Ability(title: "軍事", value: 100),
                Ability(title: "政務", value: 85),
                Ability(title: "改革", value: 92),
                Ability(title: "內政", value: 70),
                Ability(title: "外交", value: 95)
            ],
            portraitImageName: "元太祖",
            dramaImageName: "鐵木真",
            description: "元太祖成吉思汗（1162年－1227年），本名孛兒只斤·鐵木真。他是蒙古帝國的開創者，也是世界歷史上最具影響力的軍事家與征服者之一。他將四分五裂的蒙古諸部統一起來，建立了一個橫跨歐亞大陸的龐大帝國。雖然「元朝」的國號是由他的孫子忽必烈所定，但鐵木真被尊為元朝的奠基者，廟號太祖。他是毛澤東筆下的「一代天驕，成吉思汗，只識彎弓射大雕」，也是哈佛大學評選的「千禧年風雲人物」。"
        ),
        Emperor(
            name: "元世祖",
            abilities: [
                Ability(title: "軍事", value: 92),
                Ability(title: "政務", value: 88),
                Ability(title: "改革", value: 94),
                Ability(title: "內政", value: 75),
                Ability(title: "外交", value: 96)
            ],
            portraitImageName: "元世祖",
            dramaImageName: "忽必烈",
            description: "元世祖忽必烈（1215年－1294年），是蒙古帝國的第五位大汗，也是元朝的開國皇帝。他是成吉思汗之孫、拖雷之子。在中國歷史上，他是一位極具傳奇色彩的跨文化統治者——他既是北方草原的蒙古大汗，又是遵循中原傳統的漢式皇帝。他正式將蒙古帝國轉型為中原王朝，並完成了自唐末以來長達三百多年的大一統。"
        ),

        Emperor(
            name: "明太祖",
            abilities: [
                Ability(title: "軍事", value: 98),
                Ability(title: "政務", value: 92),
                Ability(title: "改革", value: 88),
                Ability(title: "內政", value: 80),
                Ability(title: "外交", value: 85)
            ],
            portraitImageName: "明太祖",
            dramaImageName: "朱元璋",
            description: "明太祖朱元璋（1328年－1398年），字國瑞，原名朱重八，是明朝的開國皇帝。他在中國歷史上擁有極其獨特的地位——他是繼漢高祖劉邦之後，第二位出身平民、且是唯一一位真正意義上「從赤貧中崛起」的開國君主。他終結了元朝在中國中原的統治，恢復了漢人政權，並建立了一套高度集權、影響後世五百年的政治體制。朱元璋是一位性格極其複雜的皇帝。他結束了長年的戰亂，恢復了漢人文化與尊嚴，建立了一個穩定、廉潔（初期）且國力強盛的帝國。清代史學家評價他：「雄才大略，效法漢高。」他的一生，是中國歷史上最強大的人格意志與歷史偶然性相結合的範例。"
        ),
        Emperor(
            name: "明成祖",
            abilities: [
                Ability(title: "軍事", value: 98),
                Ability(title: "政務", value: 88),
                Ability(title: "改革", value: 95),
                Ability(title: "內政", value: 78),
                Ability(title: "外交", value: 100)
            ],
            portraitImageName: "明成祖",
            dramaImageName: "朱棣",
            description: "明成祖朱棣（1360年－1424年），明太祖朱元璋第四子，明朝第三位皇帝。他在位二十二年（1402年－1424年），年號「永樂」。他是中國歷史上少有的「雄才大略」之主，雖然其帝位來自於一場血腥的奪嫡戰爭，但他統治期間國力極其強盛，開創了被後世譽為「永樂盛世」的輝煌局面。明成祖朱棣是一位充滿矛盾的帝王。他性格強悍、剛愎，甚至冷酷，但他的政治遺產——北京的定都、故宮的營建、大運河的疏濬、大典的編纂、南海的開拓——每一項都深刻地塑造了今日中國的面貌。清朝康熙皇帝曾給予他「治隆唐宋」的極高評價。他使大明帝國在政治、軍事、經濟和文化上都達到了全盛，無愧於「永樂大帝」的稱號。"
        ),
        Emperor(
            name: "明英宗",
            abilities: [
                Ability(title: "軍事", value: 15),
                Ability(title: "政務", value: 45),
                Ability(title: "改革", value: 40),
                Ability(title: "內政", value: 50),
                Ability(title: "外交", value: 35)
            ],
            portraitImageName: "明英宗",
            dramaImageName: "朱祁鎮",
            description: "明英宗朱祁鎮（1427年－1464年），是明朝的第六位與第八位皇帝。他在中國歷史上是一個極其特殊的存在：他曾兩度登基，中間經歷了慘烈的軍事失敗、長達一年的敵營俘虜生涯，以及七年的幽禁歲月。他的一生，既是大明帝國從「永樂、宣德盛世」走向「轉向衰落」的關鍵點，也是一段充滿戲劇性與爭議的人性故事。明英宗的一生是悲劇性的。他生於太平盛世，卻因虛榮與盲目將國家推向深淵。然而，他在經歷了人生的巔峰與谷底後，能在臨終前廢除殉葬，展現了其內心深處的一抹溫情。"
        ),
        Emperor(
            name: "明神宗",
            abilities: [
                Ability(title: "軍事", value: 85),
                Ability(title: "政務", value: 60),
                Ability(title: "改革", value: 92),
                Ability(title: "內政", value: 55),
                Ability(title: "外交", value: 90)
            ],
            portraitImageName: "明神宗",
            dramaImageName: "朱翊鈞",
            description: "明神宗朱翊鈞（1563年－1620年），年號萬曆，是明朝在位時間最長的皇帝（長達48年）。他在中國歷史上是一個極其矛盾且充滿爭議的人物。他統治的前十年，開創了輝煌的「萬曆中興」；隨後卻因與文官集團的決裂，開始了長達近三十年的「不開朝會、不批奏摺」的怠政生涯。史學界對其評價極為嚴苛，明末清初的思想家甚至感嘆：「明之亡，實亡於神宗。」明神宗死後，他的定陵是目前唯一被正式考古挖掘的明代帝王陵墓。從中出土的金絲翼善冠和無數珍寶，見證了當時精緻的文明水平。"
        ),
        Emperor(
            name: "明思宗",
            abilities: [
                Ability(title: "軍事", value: 45),
                Ability(title: "政務", value: 65),
                Ability(title: "改革", value: 40),
                Ability(title: "內政", value: 35),
                Ability(title: "外交", value: 40)
            ],
            portraitImageName: "崇禎帝",
            dramaImageName: "朱由檢",
            description: "明思宗朱由檢（1611年－1644年），年號崇禎，是大明帝國最後一位統治全國的皇帝。與歷史上許多荒淫、昏庸的亡國之君不同，崇禎是一位極其勤政、節儉且自律的君主。他即位時，大明已是滿目瘡痍、病入膏肓，儘管他兢兢業業十七年，試圖力挽狂瀾，最終仍未能阻止帝國的覆滅，自縊於煤山，成為中國歷史上最具悲劇色彩的帝王之一。崇禎皇帝是一位「非亡國之君，而當亡國之運」的悲劇人物。史學家評價他「日昃不食，宵衣旰食」，幾乎每天工作到深夜。然而，他的勤奮往往用在細枝末節的猜忌與懲罰上，而非戰略性的改革。面對崩潰的經濟、肆虐的瘟疫與強大的外敵，當時的大明已非人力所能挽救。崇禎以身殉國的結局，為漢人最後一個大一統正統王朝劃下了充滿哀戚的句點。"
        ),

        Emperor(
            name: "清太祖",
            abilities: [
                Ability(title: "軍事", value: 98),
                Ability(title: "政務", value: 85),
                Ability(title: "改革", value: 90),
                Ability(title: "內政", value: 60),
                Ability(title: "外交", value: 82)
            ],
            portraitImageName: "清太祖",
            dramaImageName: "努爾哈赤",
            description: "清太祖努爾哈赤（1559年－1626年），愛新覺羅氏，是後金（清朝前身）的開國大汗，也是大清帝國的實際奠基者。他以「十三副遺甲」起兵，憑藉卓越的軍事才能與政治手腕，統一百年來紛亂不休的女真各部，建立了威震東亞的「八旗制度」，開啟了清朝取代明朝的歷史序幕。努爾哈赤是典型的「草莽英雄」與「開國雄主」。他終結了女真各部長期內鬥的慘狀，建立了一個強大且統一的政權，為兒子皇太極改國號為「清」以及後來的入關打下了堅實基礎。為了穩固統治，他在遼東地區曾推行「殺遼民」、「佔房地」等極端政策，造成了漢人與女真人初期嚴重的矛盾。他被後世清朝皇帝尊為「太祖高皇帝」，其畫像與牌位始終佔據清代宗廟最顯赫的位置。"
        ),
        Emperor(
            name: "清聖祖",
            abilities: [
                Ability(title: "軍事", value: 96),
                Ability(title: "政務", value: 95),
                Ability(title: "改革", value: 92),
                Ability(title: "內政", value: 90),
                Ability(title: "外交", value: 98)
            ],
            portraitImageName: "清聖祖",
            dramaImageName: "玄燁繪像",
            description: "清聖祖康熙皇帝（1654年－1722年），名愛新覺羅·玄燁，是清朝入關後的第二位皇帝。他在位長達61年（1661年－1722年），是中國歷史上在位時間最長的皇帝。康熙帝不僅是一位傑出的軍事统帥，更是一位擁有深厚文化修養與前瞻戰略眼光的政治家。他親手終結了明清交替以來的混亂局面，開創了「康乾盛世」的輝煌序幕。康熙帝是一位勤政、好學、寬仁且深謀遠慮的領袖。他解決了清朝入關後的一系列生存危機，實現了滿、漢、蒙、藏的多民族統一，奠定了現代中國版圖的基礎。儘管晚年出現了吏治腐敗與財政虧空，但他所建立的制度架構，為其子雍正的改革與孫乾隆的鼎盛提供了絕對的資本。"
        ),
        Emperor(
            name: "清高宗",
            abilities: [
                Ability(title: "軍事", value: 92),
                Ability(title: "政務", value: 85),
                Ability(title: "改革", value: 75),
                Ability(title: "內政", value: 80),
                Ability(title: "外交", value: 60)
            ],
            portraitImageName: "清高宗",
            dramaImageName: "弘曆",
            description: "清高宗乾隆皇帝（1711年－1799年），名愛新覺羅·弘曆，是清朝入關後的第四位皇帝。他在位六十年，禪位後又當了三年太上皇，實際掌權長達六十三年，是中國歷史上壽命最長（88歲）且掌握實權時間最久的皇帝。他統治的時期，大清帝國達到了軍事、經濟與疆域的最高峰，與其祖父康熙、父親雍正共同開創了「康乾盛世」。乾隆皇帝是中國歷史上最「幸運」也最「複雜」的皇帝。他繼承了康、雍兩朝積攢的雄厚財富與穩固政權，不必像其父雍正那樣辛苦改革。他是盛世的創造者，也是盛世的毀滅者。他使清朝疆域達到1300多萬平方公里，但也因晚年的好大喜功、奢侈無度與封閉守舊，將大清推向了下坡路。史學界普遍認為，乾隆朝是中國封建社會最後的輝煌，也是隨後近代百年屈辱史的伏筆。"
        ),
        Emperor(
            name: "清遜帝",
            abilities: [
                Ability(title: "軍事", value: 5),
                Ability(title: "政務", value: 20),
                Ability(title: "改革", value: 45),
                Ability(title: "內政", value: 15),
                Ability(title: "外交", value: 25)
            ],
            portraitImageName: "清遜帝",
            dramaImageName: "溥儀",
            description: "清遜帝溥儀（1906年－1967年），名愛新覺羅·溥儀，字耀之，號浩然。他是大清帝國的第十二位皇帝，也是中國歷史上最後一位皇帝，史稱「末代皇帝」。溥儀的一生極具戲劇性與悲劇色彩，他三次登基、三次退位，在軍閥混戰、抗日戰爭與新中國成立的時代洪流中，從至高無上的「真龍天子」最終轉變為一名自食其力的普通公民。溥儀是歷史轉折點上的遺老。他自幼被推上王座，又在政治旋渦中被各方勢力利用，其人生路徑很大程度上是被歷史慣性所推動。他對皇權的執念使其在抗日戰爭中站在了民族的對立面，留下了難以抹滅的負面評價。他最終以平民身份終老，象徵著一個舊時代的徹底結束。"
        )
    ]

    private var filteredEmperors: [Emperor] {
        guard !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return emperors
        }
        return emperors.filter {
            $0.name.localizedCaseInsensitiveContains(searchText)
            || $0.description.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {
        NavigationStack {
            List {
                if !searchText.isEmpty {
                    Section {
                        Text("共找到 \(filteredEmperors.count) 位")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                    .listRowBackground(Color.clear)
                }

                Section {
                    ForEach(filteredEmperors) { emperor in
                        NavigationLink {
                            EmperorDetailView(emperor: emperor)
                        } label: {
                            EmperorRow(emperor: emperor)
                        }
                        .listRowBackground(
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .fill(.ultraThinMaterial)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                                        .strokeBorder(.white.opacity(0.12))
                                )
                        )
                    }
                } header: {
                    Text("著名皇帝介紹")
                        .font(.headline)
                        .foregroundStyle(.secondary)
                }
            }
            .listStyle(.insetGrouped)
            .scrollContentBackground(.hidden)
            .background {
                ZStack {
                    LinearGradient(colors: [.blue.opacity(0.10), .indigo.opacity(0.10)],
                                   startPoint: .topLeading, endPoint: .bottomTrailing)
                        .ignoresSafeArea()
                    Image("頁面四背景")
                        .resizable()
                        .scaledToFill()
                        .ignoresSafeArea()
                        .opacity(0.35)
                        .blur(radius: 1.0)
                }
            }
            .navigationTitle("著名皇帝介紹")
            .searchable(text: $searchText, placement: .navigationBarDrawer(displayMode: .automatic), prompt: "搜尋皇帝")
        }
    }
}

#Preview {
    FourthTab()
}
