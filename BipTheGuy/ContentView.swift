//
//  ContentView.swift
//  BipTheGuy
//
//  Created by Steve on 10/2/25.
//

import SwiftUI
import AVFAudio
struct ContentView: View {
    @State private var audioPlayer: AVAudioPlayer!
    @State private var isFullSize = true
    
    var body: some View {
        VStack {
            Spacer()
            Image("clown")
                .resizable()
                .scaledToFit()
                .scaleEffect(isFullSize ? 1.0 : 0.9)
                .onTapGesture { tapGesture in
                    playSound(soundName: "punchSound")
                    isFullSize = false      // shrink using .scaleEffect
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.3)){
                        isFullSize = true
                    }
                }

            Spacer()
            
            Button {
                // TODO: Button Action here
            } label: {
                Label("Photo Library", systemImage: "photo.fill.on.rectangle.fill")
            }
            

        }
        .padding()
    }
    func playSound(soundName:String) {
        if audioPlayer != nil && audioPlayer.isPlaying{
            audioPlayer.stop()
        }
        guard let soundFile = NSDataAsset(name: soundName) else {
            print("😡 Could not read file named \(soundName)")
            return
        }
        do{
            audioPlayer = try AVAudioPlayer(data: soundFile.data)
            audioPlayer.stop()
            audioPlayer.play()
        } catch {
            print("😡 ERROR: \(error.localizedDescription) creating audioPlayer")
        }
    }
}

#Preview {
    ContentView()
}
