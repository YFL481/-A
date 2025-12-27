import Foundation
import AVFoundation
import Combine
import SwiftUI

final class MusicPlayerManager: ObservableObject {
    static let shared = MusicPlayerManager()
    
    private var player: AVPlayer?
    private var endObserver: NSObjectProtocol?
    private var tempFileURL: URL?
    
    @Published var isPlaying: Bool = false
    @Published var volume: Float = 0.7 // 0.0 ~ 1.0
    
    private init() {
        configureAudioSession()
    }
    
    private func configureAudioSession() {
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default, options: [])
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {
            print("AudioSession error: \(error)")
        }
    }

    func startFromBundle(fileName: String, withExtension ext: String, loop: Bool = true) {
        guard let url = Bundle.main.url(forResource: fileName, withExtension: ext) else {
            print("Bundle audio not found: \(fileName).\(ext)")
            return
        }
        start(from: url, loop: loop)
    }
    
    func startFromDataAsset(named name: String, loop: Bool = true) {
        guard let dataAsset = NSDataAsset(name: name) else {
            print("DataAsset not found: \(name)")
            return
        }
        do {
            let fileExt = inferAudioFileExtension(from: dataAsset.data) ?? "mp3"
            let tempURL = FileManager.default.temporaryDirectory
                .appendingPathComponent("asset-\(UUID().uuidString).\(fileExt)")
            try dataAsset.data.write(to: tempURL, options: .atomic)
            
            cleanupTempFileIfNeeded()
            tempFileURL = tempURL
            
            start(from: tempURL, loop: loop)
        } catch {
            print("Write temp audio failed: \(error)")
        }
    }
    
    func start(fromURL url: URL, loop: Bool = true) {
        start(from: url, loop: loop)
    }

    func start(fromString urlString: String, loop: Bool = true) {
        guard let url = URL(string: urlString) else {
            print("Invalid URL string: \(urlString)")
            return
        }
        start(from: url, loop: loop)
    }
    
    func play() {
        player?.play()
        isPlaying = true
    }
    
    func pause() {
        player?.pause()
        isPlaying = false
    }
    
    func toggle() {
        isPlaying ? pause() : play()
    }
    
    func setVolume(_ value: Float) {
        volume = max(0, min(1, value))
        player?.volume = volume
    }

    
    private func start(from url: URL, loop: Bool) {
        removeObservers()
        
        let item = AVPlayerItem(url: url)
        let player = AVPlayer(playerItem: item)
        player.volume = volume
        self.player = player
        
        if loop {
            endObserver = NotificationCenter.default.addObserver(
                forName: .AVPlayerItemDidPlayToEndTime,
                object: item,
                queue: .main
            ) { [weak self] _ in
                self?.player?.seek(to: .zero)
                self?.player?.play()
            }
        }
        
        player.play()
        isPlaying = true
    }
    
    private func removeObservers() {
        if let endObserver {
            NotificationCenter.default.removeObserver(endObserver)
            self.endObserver = nil
        }
    }
    
    private func cleanupTempFileIfNeeded() {
        if let tempFileURL {
            try? FileManager.default.removeItem(at: tempFileURL)
            self.tempFileURL = nil
        }
    }
    
    deinit {
        removeObservers()
        cleanupTempFileIfNeeded()
        try? AVAudioSession.sharedInstance().setActive(false)
    }
    
    private func inferAudioFileExtension(from data: Data) -> String? {
        // MPEG（MP3）常見 header: 0xFF 0xFB / 0xFF 0xF3 / 0xFF 0xF2
        if data.count >= 2 {
            let b0 = data[data.startIndex]
            let b1 = data[data.startIndex + 1]
            if b0 == 0xFF && (b1 == 0xFB || b1 == 0xF3 || b1 == 0xF2) {
                return "mp3"
            }
        }
        if data.count >= 2 {
            let b0 = data[data.startIndex]
            let b1 = data[data.startIndex + 1]
            if b0 == 0xFF && (b1 == 0xF1 || b1 == 0xF9) {
                return "aac"
            }
        }
        if let range = data.firstRange(of: Data("ftyp".utf8)), range.lowerBound < 64 {
            return "m4a"
        }
        return nil
    }
}
