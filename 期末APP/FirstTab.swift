//
//  FirstTab.swift
//  期末APP
//
//  Created by 114-1iosClassStudent02 on 2025/11/28.
//

import SwiftUI
import Observation

// 單一題目的資料模型：包含題幹、選項、正確答案索引、解說與可選圖片名稱
struct Question: Identifiable, Equatable {
    let id = UUID()
    let prompt: String
    let options: [String]
    let correctIndex: Int
    let explanation: String
    let imageName: String?
}

// 測驗的狀態與邏輯 ViewModel（使用 Observation 的 @Observable 讓 SwiftUI 可觀察變更）
@Observable
final class QuizViewModel {
    private(set) var questions: [Question] = []
    private(set) var currentIndex: Int = 0
    private(set) var score: Int = 0

    var selectedIndex: Int? = nil
    
    var hasSubmitted: Bool = false
    
    var isFinished: Bool = false

    init() {
        loadQuestions()
    }

    func loadQuestions() {
        
        let fullBank: [Question] = [
            // 1
            Question(
                prompt: "成語「圖窮匕見」與下列哪位人物相關？",
                options: ["荊軻", "專諸", "豫讓", "聶政"],
                correctIndex: 0,
                explanation: "「圖窮匕見」指戰國時荊軻欲刺秦始皇，藏匕首於地圖中，地圖打開至盡頭時，露出匕首。",
                imageName: "荊軻刺秦"
            ),
            // 2
            Question(
                prompt: "越王句踐臥薪嘗膽擊敗吳王夫差，下列何者「並無」其完成此等豐功偉業",
                options: ["伯嚭", "伍子胥", "文種", "範蠡"],
                correctIndex: 1,
                explanation: "伍子胥多次勸吳王夫差除去句踐這等心腹大患，然而夫差不為所動。",
                imageName: "臥薪嘗膽"
            ),
            // 3
            Question(
                prompt: "下列何者不屬於戰國四公子？",
                options: ["孟嘗君田文", "武安君白起", "信陵君魏無忌", "平原君趙勝"],
                correctIndex: 1,
                explanation: "戰國四公子為孟嘗君田文、春申君黃歇、信陵君魏無忌和平原君趙勝。",
                imageName: "戰國四公子"
            ),
            // 4
            Question(
                prompt: "下列何者不屬於戰國四大名將？",
                options: ["白起", "廉頗", "王賁", "李牧"],
                correctIndex: 2,
                explanation: "戰國四大名將出自於〈千字文〉一篇，分別為白起、廉頗、李牧、王翦。",
                imageName: "戰國四大名將"
            ),
            // 5
            Question(
                prompt: "下列何者並非秦國的將領？",
                options: ["王翦", "項燕", "白起", "司馬錯"],
                correctIndex: 1,
                explanation: "項燕（項羽祖父）為楚國將領。",
                imageName: "秦國將領"
            ),
            // 6
            Question(
                prompt: "秦始皇滅亡六國的順序為何？",
                options: ["韓魏趙燕楚齊", "韓趙魏楚燕齊", "趙魏韓齊楚燕", "楚燕齊韓趙魏"],
                correctIndex: 1,
                explanation: "",
                imageName: "戰國七雄"
            ),
            // 7
            Question(
                prompt: "戰國時期百家爭鳴，下列人物與學派的配對何者正確？",
                options: ["鄒衍──陰陽家", "孔子──道家", "老子──儒家", "莊子──墨家"],
                correctIndex: 0,
                explanation: "孔子為儒家學派；老子為道家學派；莊子為道家學派；",
                imageName: nil
            ),
            // 8
            Question(
                prompt: "下列何者曾率領五國聯軍共同伐齊？",
                options: ["田單", "樂毅", "田忌", "孫臏"],
                correctIndex: 1,
                explanation: "公元前284年，樂毅率領燕、秦、趙、韓、魏五國聯軍共同伐齊",
                imageName: nil
            ),
            // 9
            Question(
                prompt: "名法巨作《孫子兵法》是出自何者之手？",
                options: ["孫武", "孫臏", "公孫鞅", "孫中山"],
                correctIndex: 0,
                explanation: "孫武於山中隱居期間編著《孫子兵法》，廣為流傳。",
                imageName: "孫武"
            ),
            // 10
            Question(
                prompt: "公元前403年，韓、趙、魏三氏聯合覆滅哪一勢力並瓜分晉國，\n史稱「三家分晉」？",
                options: ["智氏", "晉氏", "劉氏", "鄭氏"],
                correctIndex: 0,
                explanation: "韓趙魏三家共同剿滅智氏並瓜分晉國",
                imageName: nil
            ),
            // 11
            Question(
                prompt: "下列何者並非春秋五霸之一？",
                options: ["齊桓公", "宋襄公", "秦憲公", "晉文公"],
                correctIndex: 2,
                explanation: "春秋五霸為齊桓公、晉文公、秦穆公、宋襄公、楚莊王",
                imageName: nil
            ),
            // 12
            Question(
                prompt: "漢高祖劉邦擊敗下列何者並建立漢朝？",
                options: ["桓溫", "嬴政", "韓信", "項羽"],
                correctIndex: 3,
                explanation: "劉邦於楚漢之爭中擊敗西楚霸王項羽，建立漢朝。",
                imageName: "項羽"
            ),
            // 13
            Question(
                prompt: "下列何者並非漢初三傑之一？",
                options: ["韓信", "樊噲", "蕭何", "張良"],
                correctIndex: 1,
                explanation: "漢初三傑為韓信、蕭何、張良。",
                imageName: "漢初三傑"
            ),
            // 14
            Question(
                prompt: "下列何者並非漢初三大名將？",
                options: ["彭越", "韓信", "衛青", "英布"],
                correctIndex: 2,
                explanation: "漢初三大名將為韓信、彭越、英布",
                imageName: "三大名將"
            ),
            // 15
            Question(
                prompt: "漢高祖曾於北征匈奴途中被困於白登山，史稱「白登之圍」。請問最後是靠何人賄賂單于老婆而脫困？",
                options: ["蒯徹", "張良", "陳平", "曹參"],
                correctIndex: 2,
                explanation: "陳平於白登之圍時，賄賂單于老婆，使其為漢軍說好話，最後得以脫困。",
                imageName: "陳平"
            ),
            // 16
            Question(
                prompt: "漢武帝時期曾與匈奴全面開戰，下列何者並非當時抗擊匈奴的將領？",
                options: ["衛青", "霍去病", "李廣", "周亞夫"],
                correctIndex: 3,
                explanation: "周亞夫於漢景帝時期平定七國之亂，然而後來官場失利，於獄中絕食而亡。",
                imageName: "周亞夫"
            ),
            // 17
            Question(
                prompt: "下列何者為曹操長子？",
                options: ["曹植", "曹彰", "曹昂", "曹丕"],
                correctIndex: 2,
                explanation: "曹昂於宛城之戰身死，曹丕因此成為曹操的繼承人。",
                imageName: "宛城之戰"
            ),
            // 18
            Question(
                prompt: "有關諸葛亮之故事，何者屬於史實？",
                options: ["空城計", "三顧茅廬", "火燒博望坡", "借東風破曹營"],
                correctIndex: 1,
                explanation: "除三顧茅廬外，其於皆為演義情節。",
                imageName: "三顧茅廬"
            ),
            // 19
            Question(
                prompt: "關於史實中的關雲長，下列何者敘述正確？",
                options: ["武器為青龍偃月刀", "武器為方天畫戟", "陣斬顏良", "周倉為其副手"],
                correctIndex: 2,
                explanation: "關羽武器應為槍類武器；周倉則為虛構人物。",
                imageName: "關羽"
            ),
            // 20
            Question(
                prompt: "關於「完璧歸趙」的敘述，何者錯誤？",
                options: ["廉頗從中立功", "藺相如出使秦國", "時任秦王為秦昭襄王", "秦趙二國圍繞和氏璧展開攻防"],
                correctIndex: 0,
                explanation: "廉頗並未於此立功，為隨後負荊請罪埋下伏筆。",
                imageName: "完璧歸趙"
            ),
            // 21
            Question(
                prompt: "關於鴻門宴敘述，下列何者正確？",
                options: ["項羽安排項莊舞劍", "劉邦藉由尿急而逃離", "樊噲邀請張良入帳", "韓信帶兵在外接應"],
                correctIndex: 1,
                explanation: "項莊舞劍為范增所安排；張良邀請樊噲入帳；韓信此時尚未加入劉邦陣營。",
                imageName: "鴻門宴"
            ),
            // 22
            Question(
                prompt: "關於齊魏爭霸，何者敘述錯誤？",
                options: ["田忌與孫臏為盟友", "龐涓命人割去孫臏的髕骨", "孫臏最終被龐涓擊敗", "孫臏與龐涓最後決戰於馬陵"],
                correctIndex: 2,
                explanation: "孫臏最終戰勝龐涓。",
                imageName: "孫臏"
            ),
            // 23
            Question(
                prompt: "關於商殃的敘述何者錯誤？",
                options: ["最終被腰斬而亡", "作法自斃可用來形容商殃", "於秦國推動變法使秦國強大", "變法觸及既得利益者權力"],
                correctIndex: 0,
                explanation: "商殃最終被車裂而亡，李斯則是遭腰斬而亡。",
                imageName: "商殃"
            ),
            // 24
            Question(
                prompt: "關於秦始皇敘述何者錯誤？",
                options: ["本名嬴政", "曾遭專諸刺殺", "於西元前221年統一六國", "曾於趙國作質子"],
                correctIndex: 1,
                explanation: "秦始皇曾遭荊軻刺殺。",
                imageName: "秦王政"
            ),
            // 25
            Question(
                prompt: "下列何者一開始並非效忠於劉備？",
                options: ["諸葛亮", "趙雲", "關羽", "張飛"],
                correctIndex: 1,
                explanation: "趙雲始為公孫瓚部下。",
                imageName: "趙雲"
            ),
            // 26
            Question(
                prompt: "關於玄武門之變的敘述何者錯誤？",
                options: ["李世民親手射殺太子與齊王", "李淵被迫立李世民為太子", "李世民事後殺害太子子嗣", "李世民招攬太子舊部魏徵"],
                correctIndex: 0,
                explanation: "齊王為李世民部下尉遲敬德所射殺。",
                imageName: "玄武門之變"
            ),
            // 27
            Question(
                prompt: "關於長平之戰的敘述何者錯誤？",
                options: ["趙括被後世譏笑為紙上談兵", "秦軍遭坑殺20萬人", "白起帶領秦軍拿下勝利", "廉頗於陣前被換將"],
                correctIndex: 1,
                explanation: "長平之戰趙軍被秦軍坑殺20萬人。",
                imageName: nil
            ),
            // 28
            Question(
                prompt: "下列何者並非晚清四大名臣？",
                options: ["李鴻章", "左宗棠", "劉銘傳", "曾國藩"],
                correctIndex: 2,
                explanation: "晚清四大名臣為張之洞、曾國藩、左宗棠、李鴻章。",
                imageName: "四大名臣"
            ),
            // 29
            Question(
                prompt: "清初三藩之亂不包含下列何者？",
                options: ["年羹堯", "吳三桂", "尚可喜", "耿精忠"],
                correctIndex: 0,
                explanation: "三藩為平西王吳三桂、靖南王耿精忠、平南王尚可喜。",
                imageName: nil
            ),
            // 30
            Question(
                prompt: "關於明太祖朱元璋的敘述何者錯誤？",
                options: ["曾當過乞丐", "曾出家為僧", "先後擊敗張士誠、陳友諒", "長子朱標較朱元璋早亡"],
                correctIndex: 2,
                explanation: "朱元璋先擊敗陳友諒再擊敗張士誠。",
                imageName: "朱元璋"
            ),
            // 31
            Question(
                prompt: "關於明代皇帝與皇后配對，何者錯誤？",
                options: ["明太祖──馬氏", "明仁宗──徐氏", "明孝宗──張氏", "明神宗──王氏"],
                correctIndex: 1,
                explanation: "明仁宗皇后為張氏。",
                imageName: nil
            ),
            // 32
            Question(
                prompt: "關於項羽的敘述何者錯誤？",
                options: ["自封西楚霸王", "於鴻門宴中斬殺蕭何", "最終自刎烏江", "謀士為范增"],
                correctIndex: 1,
                explanation: "項羽於鴻門宴上放過劉邦一行人。",
                imageName: nil
            ),
            // 33
            Question(
                prompt: "關於韓信的敘述何者錯誤？",
                options: ["曾受河邊漂母送飯", "於劉邦與項羽對峙期間，各別擊破諸侯", "背水一戰擊敗燕國", "最後被呂后所殺"],
                correctIndex: 2,
                explanation: "韓信背水一戰擊敗趙國。",
                imageName: nil
            ),
            // 34
            Question(
                prompt: "滿清於哪位君主在位時期入關？",
                options: ["順治", "皇太極", "康熙", "雍正"],
                correctIndex: 0,
                explanation: "滿清於順治年間入山海關。",
                imageName: nil
            ),
            // 35
            Question(
                prompt: "《尚書》與《春秋》分別大致屬於哪一類文獻？",
                options: ["法家典籍、醫學典籍", "歷史文獻、編年史", "詩歌總集、兵書", "地理志、道教經典"],
                correctIndex: 1,
                explanation: "《尚書》多為上古史料性文獻；《春秋》為魯國編年史，後有《左傳》等傳釋。",
                imageName: nil
            ),
            // 36
            Question(
                prompt: "商周之際的井田制主要反映哪方面的制度？",
                options: ["軍事編制", "土地與賦役制度", "貨幣鑄造制度", "宗教祭祀制度"],
                correctIndex: 1,
                explanation: "井田制是早期土地分配與賦役安排的理想化模式，九井共公田一塊。",
                imageName: nil
            ),
            // 37
            Question(
                prompt: "秦始皇統一後推行車同軌、書同文，其主要目的為？",
                options: ["促進宗教信仰統一", "便於軍隊行軍與文化多樣性", "加強行政效率與交通經濟整合", "增加貴族特權"],
                correctIndex: 2,
                explanation: "度量衡、文字、車軌標準化，利於行政、軍事與經濟運行。",
                imageName: nil
            ),
            // 38
            Question(
                prompt: "漢代察舉制選官依據不包括下列何者？",
                options: ["孝廉", "茂才", "秀才", "進士"],
                correctIndex: 3,
                explanation: "進士為隋唐科舉名目；漢代以孝廉、茂才等察舉推薦人才。",
                imageName: nil
            ),
            // 39
            Question(
                prompt: "東漢末年黨錮之禍主要打擊了哪一群體？",
                options: ["外戚與宦官", "地方豪強", "清流士人", "西域商旅"],
                correctIndex: 2,
                explanation: "黨錮之禍以宦官勢力打擊清議士人，造成政治生態惡化。",
                imageName: nil
            ),
            // 40
            Question(
                prompt: "魏晉南北朝時期九品中正制的核心在於？",
                options: ["按考試成績分九等", "由中正官依門第與名望評定品第", "軍功換取官職", "完全世襲官職"],
                correctIndex: 1,
                explanation: "中正官按士族門第、名望評定，影響仕進，造成士族壟斷。",
                imageName: nil
            ),
            // 41
            Question(
                prompt: "隋煬帝開鑿的大運河主要連通哪兩大區域？",
                options: ["關中與西域", "華北與江南", "四川與雲南", "遼東與朝鮮"],
                correctIndex: 1,
                explanation: "大運河溝通華北糧倉與江南經濟區，利於運輸與統一。",
                imageName: "隋煬帝"
            ),
            // 42
            Question(
                prompt: "唐代貞觀之治與哪位皇帝密切相關？",
                options: ["唐太宗李世民", "唐高祖李淵", "武則天", "唐玄宗李隆基"],
                correctIndex: 0,
                explanation: "貞觀為唐太宗年號，此期政治清明、國力提升。",
                imageName: "秦王李世民"
            ),
            // 43
            Question(
                prompt: "安史之亂中安祿山與史思明原屬何軍鎮？",
                options: ["河東節度", "幽州節度", "朔方節度", "范陽節度"],
                correctIndex: 3,
                explanation: "安祿山為范陽節度使，後與史思明叛亂，動搖唐朝國本。",
                imageName: nil
            ),
            // 44
            Question(
                prompt: "宋代王安石變法不包括下列哪一項？",
                options: ["青苗法", "募役法", "保甲法", "土斷法"],
                correctIndex: 3,
                explanation: "土斷法為南朝梁武帝時期政策；王安石變法含青苗、募役、保甲等。",
                imageName: "王安石"
            ),
            // 45
            Question(
                prompt: "靖康之變後，宋室南渡建立南宋，其首都為？",
                options: ["臨安", "應天", "成都", "江陵"],
                correctIndex: 0,
                explanation: "南宋定都臨安（今杭州），北方為金所據。",
                imageName: nil
            ),
            // 46
            Question(
                prompt: "元代行省制度的主要作用為？",
                options: ["加強地方自治", "分權給貴族世襲", "作為中央派出的地方行政中樞", "僅負責宗教事務"],
                correctIndex: 2,
                explanation: "行省為中央派出機構，統籌地方軍政，後為明清沿用。",
                imageName: nil
            ),
            // 47
            Question(
                prompt: "成吉思汗建立蒙古帝國的時間大致為？",
                options: ["10世紀末", "12世紀末至13世紀初", "14世紀末", "15世紀中葉"],
                correctIndex: 1,
                explanation: "1206年成吉思汗統一蒙古各部，建立蒙古帝國。",
                imageName: "成吉思汗"
            ),
            // 48
            Question(
                prompt: "胡藍之獄發生於哪一朝代？",
                options: ["宋", "元", "明", "清"],
                correctIndex: 2,
                explanation: "明太祖後期肅清功臣的案件之一，稱“胡藍之獄”。",
                imageName: "胡藍黨獄"
            ),
            // 49
            Question(
                prompt: "清代文字獄反映了何種政治特徵？",
                options: ["思想自由擴張", "對言論與學術的高壓控制", "鼓勵學術百花齊放", "地方自治強化"],
                correctIndex: 1,
                explanation: "清初至中期對文字、史學嚴厲審查，形成文字獄。",
                imageName: "文字獄"
            ),
            // 50
            Question(
                prompt: "戊戌變法發生於哪一年？",
                options: ["1895年", "1898年", "1900年", "1911年"],
                correctIndex: 1,
                explanation: "光緒二十四年（1898）戊戌變法，維新運動百日後失敗。",
                imageName: "戊戌變法"
            ),
            // 51
            Question(
                prompt: "太平天國運動首領洪秀全所倡導的宗教觀最接近？",
                options: ["佛教", "伊斯蘭教", "基督宗教的民間化詮釋", "道教內丹學"],
                correctIndex: 2,
                explanation: "洪秀全受基督宗教影響，形成民間化宗教理念與政權。",
                imageName: "太平天國"
            ),
            // 52
            Question(
                prompt: "戚繼光練兵主要針對哪一問題？",
                options: ["北方游牧侵擾", "西南少數民族反叛", "倭寇騷擾沿海", "西域叛亂"],
                correctIndex: 2,
                explanation: "戚繼光於嘉靖年間在浙閩等地剿倭，創鴛鴦陣。",
                imageName: "大明長矛兵"
            ),
            // 53
            Question(
                prompt: "藩鎮割據是唐代哪一事件後加劇的結果？",
                options: ["玄武門之變", "安史之亂", "甘露之變", "黃巢之亂"],
                correctIndex: 1,
                explanation: "安史之亂後中央對節度使控制力下降，藩鎮割據加劇。",
                imageName: "安史之亂"
            ),
            // 54
            Question(
                prompt: "張騫通西域主要發生於哪位皇帝時期？",
                options: ["漢景帝", "漢武帝", "漢宣帝", "漢元帝"],
                correctIndex: 1,
                explanation: "漢武帝時張騫兩次出使西域，開拓絲路交通。",
                imageName: "張騫通西域"
            ),
            // 55
            Question(
                prompt: "王莽改制最終導致哪一結果？",
                options: ["西漢更強盛", "新朝穩定延續", "引發赤眉、綠林起義，西漢—新—東漢更替", "南北朝形成"],
                correctIndex: 2,
                explanation: "王莽新朝改革過急，導致社會動盪，最終被起義推翻，東漢建立。",
                imageName: nil
            ),
            // 56
            Question(
                prompt: "三省六部制正式完善於哪一朝？",
                options: ["隋", "唐", "宋", "元"],
                correctIndex: 1,
                explanation: "隋代肇始，唐代臻於完善，形成中樞政制典範。",
                imageName: nil
            ),
            // 57
            Question(
                prompt: "王陽明心學的核心主張是？",
                options: ["格物致知，知行分離", "致良知，知行合一", "性惡論，法治為上", "無為而治，返樸歸真"],
                correctIndex: 1,
                explanation: "王陽明提出“致良知”“知行合一”，對後世影響深遠。",
                imageName: "王守仁"
            ),
            // 58
            Question(
                prompt: "白溝河之戰與下列哪一對手相關？",
                options: ["遼與北宋", "金與北宋", "元與南宋", "明與蒙古"],
                correctIndex: 1,
                explanation: "1125年金兵南下，與北宋在白溝河作戰，宋軍失利。",
                imageName: nil
            ),
            // 59
            Question(
                prompt: "永樂大典編纂主要在何處進行？",
                options: ["南京", "北京", "西安", "開封"],
                correctIndex: 0,
                explanation: "永樂初年多在南京編纂，後續也有北遷整理的過程。",
                imageName: "永樂大典"
            ),
            // 60
            Question(
                prompt: "辛亥革命直接導致的政治變化為？",
                options: ["清朝改良成功，繼續君主制", "建立中華民國，結束君主專制", "北洋軍閥完全統一中國", "太平天國復辟"],
                correctIndex: 1,
                explanation: "1911年辛亥革命推翻清朝，1912年中華民國成立，終結帝制。",
                imageName: "辛亥革命"
            ),
            // 61
            Question(
                prompt: "《詩經》風、雅、頌三類中，風大致指？",
                options: ["地方民歌", "宮廷雅樂", "宗廟樂歌", "軍旅戰歌"],
                correctIndex: 0,
                explanation: "風為各地民間歌謠；雅為朝廷正聲；頌多為宗廟祭祀樂歌。",
                imageName: nil
            ),
            // 62
            Question(
                prompt: "戰國時期合縱連橫中，合縱策略主旨為？",
                options: ["諸侯各自為政", "聯合六國抗秦", "依附強秦求安", "主張割地求和"],
                correctIndex: 1,
                explanation: "合縱為連橫相對之策，主張六國聯合抗秦；連橫則多為各國與秦單獨結盟。",
                imageName: "戰國七雄"
            ),
            // 63
            Question(
                prompt: "漢武帝時推恩令主要目的在於？",
                options: ["鼓勵封王擴土", "削弱諸侯王勢力", "提高稅率充盈國庫", "放任商賈自由買賣"],
                correctIndex: 1,
                explanation: "推恩令使諸侯王分封子弟，內部分割，藉以削弱諸侯勢力。",
                imageName: nil
            ),
            // 64
            Question(
                prompt: "東漢末年黃巾之亂標誌著什麼趨勢？",
                options: ["佛教全面傳入", "士族門第瓦解", "地方割據與軍閥化加劇", "科舉制度確立"],
                correctIndex: 2,
                explanation: "黃巾之亂後地方軍閥割據，中央權威迅速衰落。",
                imageName: nil
            ),
            // 65
            Question(
                prompt: "三國時期，赤壁之戰的關鍵戰術因素不包括？",
                options: ["聯盟", "火攻", "水戰", "騎射衝鋒"],
                correctIndex: 3,
                explanation: "赤壁為水戰與火攻並用，曹操敗退；騎射衝鋒並非關鍵因素。",
                imageName: nil
            ),
            // 66
            Question(
                prompt: "西晉滅亡後，中原進入五胡十六國，其中不屬於“五胡”的是？",
                options: ["匈奴", "羯", "鮮卑", "回鶻"],
                correctIndex: 3,
                explanation: "五胡通常指匈奴、羯、鮮卑、氐、羌；回鶻為後來勢力。",
                imageName: nil
            ),
            // 67
            Question(
                prompt: "南北朝時期江左風流多指哪一文化現象？",
                options: ["北方游牧文化", "江南士族清談玄學與文采風流", "佛教禪宗興起", "道教天師道壯大"],
                correctIndex: 1,
                explanation: "“江左風流”指江南士族清談、詩文、書畫等文化風尚。",
                imageName: nil
            ),
            // 68
            Question(
                prompt: "隋文帝開皇之治的關鍵政策不包括？",
                options: ["均田制", "租庸調", "三省六部", "募兵制"],
                correctIndex: 3,
                explanation: "募兵制為明代重要兵制；隋文帝以均田、租庸調、三省六部等整頓政制。",
                imageName: "隋文帝"
            ),
            // 69
            Question(
                prompt: "唐代開元盛世主要發生於誰的統治時期？",
                options: ["高宗", "武則天", "中宗", "玄宗"],
                correctIndex: 3,
                explanation: "開元為唐玄宗年號，前期政治清明、經濟文化興盛。",
                imageName: nil
            ),
            // 70
            Question(
                prompt: "唐代科舉進士科崛起帶來的社會影響是？",
                options: ["門第更為固化", "庶族上升空間擴大", "軍功成為唯一仕途", "地方割據立即消失"],
                correctIndex: 1,
                explanation: "進士科使寒門庶族得以入仕，雖未完全打破門第，但上升通道擴大。",
                imageName: nil
            ),
            // 71
            Question(
                prompt: "宋代重文輕武的一個制度表徵是？",
                options: ["科舉廢除", "文官掌兵與樞密院制", "武將世襲化", "募兵完全停止"],
                correctIndex: 1,
                explanation: "宋代以文臣掌兵、樞密院統兵為要，整體取向重文輕武。",
                imageName: "趙匡胤"
            ),
            // 72
            Question(
                prompt: "慶曆新政的主導者是？",
                options: ["范仲淹", "歐陽修", "司馬光", "蘇軾"],
                correctIndex: 0,
                explanation: "慶曆新政以范仲淹為首，歐陽修等參與，推行吏治改革。",
                imageName: nil
            ),
            // 73
            Question(
                prompt: "元代四等人社會劃分中，地位最高者是？",
                options: ["漢人", "南人", "色目人", "蒙古人"],
                correctIndex: 3,
                explanation: "元代社會層級大致為蒙古人、色目人、漢人、南人。",
                imageName: nil
            ),
            // 74
            Question(
                prompt: "明成祖遷都北京後，哪個機構成為皇帝諮議中樞？",
                options: ["中書省", "內閣", "參議院", "都察院"],
                correctIndex: 1,
                explanation: "永樂後中書省廢，內閣成為輔政中樞，透過票擬批紅運作。",
                imageName: "朱棣"
            ),
            // 75
            Question(
                prompt: "清代軍機處設立於哪位皇帝時期？",
                options: ["康熙", "雍正", "乾隆", "嘉慶"],
                correctIndex: 1,
                explanation: "雍正朝設軍機處以便捷決策，成為清後期最高機要機構。",
                imageName: "清世宗"
            ),
            // 76
            Question(
                prompt: "清代康乾盛世不包括下列哪位皇帝？",
                options: ["康熙", "雍正", "乾隆", "道光"],
                correctIndex: 3,
                explanation: "康乾盛世通常指康熙、雍正、乾隆三朝的繁榮局面。",
                imageName: "康乾盛世"
            ),
            // 77
            Question(
                prompt: "鴉片戰爭後簽訂的第一個不平等條約是？",
                options: ["南京條約", "天津條約", "北京條約", "瑷珲條約"],
                correctIndex: 0,
                explanation: "1842年《南京條約》，開埠通商、割讓香港等。",
                imageName: nil
            ),
            // 78
            Question(
                prompt: "洋務運動的口號或理念常被概括為？",
                options: ["中學為體，西學為用", "師夷長技以制夷", "民主共和", "民權自由"],
                correctIndex: 0,
                explanation: "洋務派主張“中學為體、西學為用”，致力於軍工與近代工業建設。",
                imageName: nil
            ),
            // 79
            Question(
                prompt: "戊戌變法的主要領袖不包括？",
                options: ["康有為", "梁啟超", "譚嗣同", "曾國藩"],
                correctIndex: 3,
                explanation: "曾國藩為洋務派先驅，非戊戌維新領袖。",
                imageName: nil
            ),
            // 80
            Question(
                prompt: "辛亥革命後的臨時大總統最初由誰擔任？",
                options: ["孫中山", "袁世凱", "黎元洪", "段祺瑞"],
                correctIndex: 0,
                explanation: "1912年孫中山在南京就任中華民國臨時大總統，後讓位袁世凱。",
                imageName: "臨時大總統"
            ),
            // 81
            Question(
                prompt: "先秦禮樂文明中，禮的核心功能之一是？",
                options: ["單純祭祀", "規範等級秩序與社會行為", "軍事演練", "娛樂百姓"],
                correctIndex: 1,
                explanation: "禮規範等級、親疏、長幼等，維繫社會秩序與倫理。",
                imageName: nil
            ),
            // 82
            Question(
                prompt: "戰國變法中，商鞅在秦國推行的措施不包括？",
                options: ["廢井田、開阡陌", "軍功爵制", "什伍連坐", "郡縣制廢除改封建"],
                correctIndex: 3,
                explanation: "商鞅強化郡縣制與中央集權，非改回分封制。",
                imageName: "商殃"
            ),
            // 83
            Question(
                prompt: "西漢鹽鐵官營與平準均輸主要目的在？",
                options: ["打擊貴族", "壓制商業", "充實國庫、平抑物價", "扶植手工業行會"],
                correctIndex: 2,
                explanation: "由官府壟斷關鍵資源與調節物資，改善財政並平抑價格。",
                imageName: nil
            ),
            // 84
            Question(
                prompt: "東漢黨錮之名的黨原指？",
                options: ["政黨", "朋黨", "讀書人群體被污名化的稱呼", "宮廷樂工團體"],
                correctIndex: 2,
                explanation: "宦官將清議士人誣為“黨人”，遂有黨錮之禍之稱。",
                imageName: nil
            ),
            // 85
            Question(
                prompt: "北宋慶曆新政提出先天下之憂而憂名句者為？",
                options: ["范仲淹", "歐陽修", "王安石", "司馬光"],
                correctIndex: 0,
                explanation: "范仲淹《岳陽樓記》：“先天下之憂而憂，後天下之樂而樂”。",
                imageName: nil
            ),
            // 86
            Question(
                prompt: "南宋名將岳飛之死與哪位權臣關係最密切？",
                options: ["韓世忠", "賈似道", "秦檜", "史彌遠"],
                correctIndex: 2,
                explanation: "秦檜主和，羅織罪名害岳飛，史稱“莫須有”。",
                imageName: "宋高宗"
            ),
            // 87
            Question(
                prompt: "元末明初的朱元璋出身背景多被概括為？",
                options: ["世家大族", "貴族將門", "草莽布衣與僧侶經歷", "海商豪族"],
                correctIndex: 2,
                explanation: "朱元璋有乞丐與僧侶經歷，後起義崛起，建立明朝。",
                imageName: "朱元璋"
            ),
            // 88
            Question(
                prompt: "清初三藩之亂平定後，清廷進一步？",
                options: ["放棄南方", "削藩強干，收回地方兵權", "擴大藩鎮權力", "廢除八旗制度"],
                correctIndex: 1,
                explanation: "吳三桂等敗後，清廷加強中央集權與地方控制。",
                imageName: "清聖祖"
            ),
            // 89
            Question(
                prompt: "同治中興中的軍事支柱主要是？",
                options: ["綠營", "八旗", "湘軍與淮軍", "禁軍"],
                correctIndex: 2,
                explanation: "曾國藩湘軍、李鴻章淮軍為平定太平天國與捻軍主力。",
                imageName: "清穆宗"
            ),
            // 90
            Question(
                prompt: "甲午戰爭後簽訂的條約為？",
                options: ["馬關條約", "辛丑條約", "天津條約", "尼布楚條約"],
                correctIndex: 0,
                explanation: "1895年《馬關條約》，清朝戰敗割地賠款。",
                imageName: "馬關條約"
            ),
            // 91
            Question(
                prompt: "戊戌六君子不包括下列哪一位？",
                options: ["譚嗣同", "林旭", "楊銳", "李鴻章"],
                correctIndex: 3,
                explanation: "六君子為譚嗣同、林旭、楊銳、劉光第、康廣仁、楊深秀。",
                imageName: nil
            ),
            // 92
            Question(
                prompt: "辛丑條約與哪一事件直接相關？",
                options: ["甲午戰爭", "戊戌變法", "庚子事變（義和團運動）", "辛亥革命"],
                correctIndex: 2,
                explanation: "1901年《辛丑條約》為庚子事變後與列強議和之條約。",
                imageName: nil
            ),
            // 93
            Question(
                prompt: "廢科舉、興學堂在清末屬於哪一改革系列？",
                options: ["新政（庚子後新政）", "洋務運動", "百日維新", "戊戌政變"],
                correctIndex: 0,
                explanation: "庚子之後清廷推行新政，廢科舉、興學堂、預備立憲等。",
                imageName: nil
            ),
            // 94
            Question(
                prompt: "二十一條提出於哪一戰爭期間？",
                options: ["甲午戰爭", "第一次世界大戰", "八國聯軍", "日俄戰爭"],
                correctIndex: 1,
                explanation: "1915年日本在一戰期間向北洋政府提出“二十一條”。",
                imageName: nil
            ),
            // 95
            Question(
                prompt: "五四運動爆發於哪一年？",
                options: ["1917年", "1919年", "1921年", "1927年"],
                correctIndex: 1,
                explanation: "1919年五四運動，反對北洋政府外交失敗並提倡新文化。",
                imageName: "五四運動"
            ),
            // 96
            Question(
                prompt: "新文化運動核心口號常被概括為？",
                options: ["民主與科學", "自由與平等", "三民與五權", "禮義廉恥"],
                correctIndex: 0,
                explanation: "胡適、陳獨秀等提倡“民主與科學”，反傳統陋習。",
                imageName: nil
            ),
            // 97
            Question(
                prompt: "北伐對中國近代政治格局的直接影響是？",
                options: ["清帝復辟", "軍閥割據加劇", "名義上統一全國", "列強直接殖民"],
                correctIndex: 2,
                explanation: "1926–1928年北伐使國民政府名義上統一全國，結束北洋軍閥統治。",
                imageName: nil
            ),
            // 98
            Question(
                prompt: "《資治通鑑》的作者是？",
                options: ["司馬遷", "班固", "司馬光", "陳壽"],
                correctIndex: 2,
                explanation: "司馬光主編《資治通鑑》，編年體通史著作。",
                imageName: nil
            ),
            // 99
            Question(
                prompt: "四書不包括下列哪一部？",
                options: ["大學", "中庸", "孟子", "尚書"],
                correctIndex: 3,
                explanation: "四書為《大學》《中庸》《論語》《孟子》，不含《尚書》。",
                imageName: nil
            ),
            // 100
            Question(
                prompt: "焚書坑儒常見於哪位君主的統治敘事中？",
                options: ["秦始皇", "漢武帝", "唐太宗", "宋太祖"],
                correctIndex: 0,
                explanation: "秦始皇時期為統一思想與法制，史載有焚書坑儒之舉（實際情況學界仍有歧義）。",
                imageName: "焚書坑儒"
            )
        ]

        // 隨機選擇 20 題
        let selected = Array(fullBank.shuffled().prefix(20))
        // 初始化
        questions = selected
        currentIndex = 0
        score = 0
        selectedIndex = nil
        hasSubmitted = false
        isFinished = false
    }

    // 目前題目
    var currentQuestion: Question? {
        guard questions.indices.contains(currentIndex) else { return nil }
        return questions[currentIndex]
    }

    // 進度顯示
    var progressText: String {
        "\(currentIndex + 1) / \(questions.count)"
    }

    // 選擇某個選項
    func selectOption(_ index: Int) {
        guard !hasSubmitted else { return }
        selectedIndex = index
    }

    // 提交答案
    func submit() {
        guard !hasSubmitted, let selected = selectedIndex, let q = currentQuestion else { return }
        hasSubmitted = true
        if selected == q.correctIndex {
            score += 5
        }
    }

    // 進入下一題跟結束遊戲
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

    // 重抽
    func restart() {
        loadQuestions()
    }
}

// 切換到結果頁
struct FirstTab: View {
    // 使用 @State 保存 ViewModel 實例，配合 @Observable 自動更新畫面
    @State private var vm = QuizViewModel()

    var body: some View {
        NavigationStack {
            if vm.isFinished {
                // 顯示成績
                ResultView(score: vm.score, total: 100) {
                    vm.restart()
                }
                .navigationTitle("歷史問答")
            } else if let q = vm.currentQuestion {
                // 顯示目前題目頁
                QuizView(
                    question: q,
                    progress: vm.progressText,
                    selectedIndex: vm.selectedIndex,
                    hasSubmitted: vm.hasSubmitted,
                    onSelect: { vm.selectOption($0) },
                    onSubmit: { vm.submit() },
                    onNext: { vm.next() },
                    currentScore: vm.score
                )
                .navigationTitle("歷史問答")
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
    }
}

// 作答頁面
struct QuizView: View {
    let question: Question
    let progress: String
    let selectedIndex: Int?
    let hasSubmitted: Bool
    let onSelect: (Int) -> Void
    let onSubmit: () -> Void
    let onNext: () -> Void
    let currentScore: Int
    @State private var run: Double = 0
    
    @AppStorage("highScore") private var highScore: Int = 0

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // 進度條
                HStack {
                    Text("進度：\(progress)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Spacer()
                    VStack(alignment: .trailing, spacing: 2) {
                        Text("分數：\(currentScore) / 100")
                        Text("最高分：\(highScore)")
                            .foregroundStyle(.secondary)
                    }
                    .font(.subheadline)
                }

                Text(question.prompt)
                    .font(.title2.bold())
                    .padding(.top, 4)

                if let name = question.imageName, !name.isEmpty {
                    Image(name)
                        .resizable()
                        .scaledToFit()

                        .accessibilityLabel(Text("相關圖片"))
                }

                VStack(spacing: 12) {
                    ForEach(Array(question.options.enumerated()), id: \.offset) { idx, option in
                        Button {
                            onSelect(idx)
                        } label: {
                            HStack(alignment: .top, spacing: 8) {
                                Text(option)
                                    .multilineTextAlignment(.leading)
                                Spacer()
                            }
                            .padding()
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                        
                        .background(backgroundColor(for: idx))
                        .foregroundStyle(.primary)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(borderColor(for: idx), lineWidth: 2)
                        )
                        .disabled(hasSubmitted)
                    }
                }

                if hasSubmitted {
                    Text("解說：\(question.explanation)")
                        .font(.callout)
                        .foregroundStyle(.primary)
                        .padding(.top, 4)
                }

                Spacer(minLength: 8)

                HStack {
                    if !hasSubmitted {
                        Button {
                            onSubmit()
                        } label: {
                            Text("提交答案")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent)
                        .disabled(selectedIndex == nil)
                    } else {
                        Button {
                            onNext()
                        } label: {
                            Text("下一題")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent)
                    }
                }
            }
            .padding()
        }
        .background{
            Image("背景2")
                .opacity(0.4)
        }
    }

    private func backgroundColor(for idx: Int) -> Color {
        if !hasSubmitted {
            return (selectedIndex == idx) ? Color.blue.opacity(0.15) : Color(.systemBackground)
        } else {
            if idx == question.correctIndex {
                return Color.green.opacity(0.2)
            } else if selectedIndex == idx {
                return Color.red.opacity(0.2)
            } else {
                return Color(.systemBackground)
            }
        }
    }

    private func borderColor(for idx: Int) -> Color {
        if !hasSubmitted {
            return (selectedIndex == idx) ? .blue : Color.secondary.opacity(0.3)
        } else {
            if idx == question.correctIndex {
                return .green
            } else if selectedIndex == idx {
                return .red
            } else {
                return Color.secondary.opacity(0.3)
            }
        }
    }
}

struct ResultView: View {
    let score: Int
    let total: Int
    let onRestart: () -> Void
    
    @AppStorage("highScore") private var highScore: Int = 0
    
    var body: some View {
        VStack(spacing: 20) {
            Text("完成！")
                .font(.largeTitle.bold())
            
            Text("你的分數：\(score) / \(total)")
                .font(.title2)
            
            // 正確率
            let percentage = max(0, min(100, Int(Double(score) / Double(total) * 100.0)))
            Text("正確率：\(percentage)%")
                .foregroundStyle(.secondary)
            
            // 顯示最高分
            Text("最高分：\(highScore)")
                .font(.headline)
                .padding(.top, 4)
            
            Button {
                onRestart()
            } label: {
                Text("再玩一次")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            
            Spacer()
        }
        .padding()
        .onAppear {
            // 更新最高分
            if score > highScore {
                highScore = score
            }
        }
    }
}

#Preview {
    FirstTab()
}
