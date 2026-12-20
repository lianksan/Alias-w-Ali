import Foundation
import AVFoundation
import UIKit

@Observable
class AudioManager {
    static let shared = AudioManager()
    
    private var bgPlayer: AVAudioPlayer?
    private var btn1Player: AVAudioPlayer?
    private var btn2Player: AVAudioPlayer?
    private var countdownPlayer: AVAudioPlayer?
    private var correctPlayer: AVAudioPlayer?
    private var skipPlayer: AVAudioPlayer?
    private var swipePlayer: AVAudioPlayer?
    
    private var tickPlayer: AVAudioPlayer?
    private var finishPlayer: AVAudioPlayer?
    private var roundStartPlayer: AVAudioPlayer?
    private var alienTouchPlayer: AVAudioPlayer?
    private var fanfarePlayer: AVAudioPlayer?

    private(set) var isPlaying = false

    private init() {
        configureAudioSession()
        setupAllAudio()
    }

    private func configureAudioSession() {
        do {
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(.ambient)
            try session.setActive(true)
        } catch {
            print("Audio session setup failed: \(error)")
        }
    }

    private func setupAllAudio() {
        bgPlayer = loadAudio(named: "bg-track", ext: "m4a", loops: -1)
        correctPlayer = loadAudio(named: "soundGuessed", loops: 0)
        skipPlayer = loadAudio(named: "soundSkipped", loops: 0)
        btn1Player = loadAudio(named: "beep", loops: 0)
        btn2Player = loadAudio(named: "click", loops: 0)
        countdownPlayer = loadAudio(named: "countdown", loops: 0)
        swipePlayer = loadAudio(named: "swipe", loops: 0)
        
        tickPlayer = loadAudio(named: "tic", loops: 0)
        finishPlayer = loadAudio(named: "timerFinal", loops: 0)
        roundStartPlayer = loadAudio(named: "roundStart", loops: 0)
        alienTouchPlayer = loadAudio(named: "alienTouch", loops: 0)
        
        fanfarePlayer = loadAudio(named: "fanfare", loops: 0)
    }

    // MARK: - Audio loading

    private func loadAudio(named name: String, ext: String = "wav", loops: Int) -> AVAudioPlayer? {
        guard let url = Bundle.main.url(forResource: name, withExtension: ext) else {
            print("Audio file \(name) not found")
            return nil
        }
        do {
            let player = try AVAudioPlayer(contentsOf: url)
            player.numberOfLoops = loops
            player.prepareToPlay()
            return player
        } catch {
            print("Error loading \(name): \(error)")
            return nil
        }
    }

    // MARK: - Background music

    func toggleMusic() {
        isPlaying.toggle()
        
        if isPlaying {
            bgPlayer?.play()
        } else {
            bgPlayer?.pause()
        }
    }

    func stop() {
        isPlaying = false
        bgPlayer?.stop()
    }

    // MARK: - SFX

    func playCorrect() {
        correctPlayer?.play()
        vibrate()
    }

    func playSkip() {
        skipPlayer?.play()
        vibrate()
    }
    
    func playButton1() {
        btn1Player?.play()
        vibrate()
    }
    
    func playButton2() {
        btn2Player?.play()
        vibrate()
    }
    
    func playStart() {
        roundStartPlayer?.play()
        vibrate()
    }
    
    func playTouch() {
        alienTouchPlayer?.play()
        vibrate()
    }

    // MARK: - Haptics

    private func vibrate() {
        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
    }
    
    private func vibrate2() {
        UIImpactFeedbackGenerator(style: .heavy).impactOccurred()
    }
    
    func playTick() {
        tickPlayer?.play()
    }

    func playFinish() {
        finishPlayer?.play()
        vibrate()
    }
    
    func playFanfare() {
        fanfarePlayer?.play()
        vibrate2()
    }
    
    func playSwipe() {
        swipePlayer?.play()
    }
    
    func playCountdown() {
        countdownPlayer?.play()
    }

}
