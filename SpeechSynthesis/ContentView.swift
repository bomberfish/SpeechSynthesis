//
//  ContentView.swift
//  SpeechSynthesis
//
//  Created by Hariz Shirazi on 2025-10-17.
//

import SwiftUI
import ApplicationServices

let defaultVoice = NSSpeechSynthesizer.VoiceName(rawValue: "com.apple.speech.synthesis.voice.Fred")

struct ContentView: View {
    @State private var text: String = "Fitter.\nHappier.\nMore Productive."
    @State private var selectedVoice = defaultVoice
    @State private var pitch: Float
    @State private var rate: Float
    let synth = NSSpeechSynthesizer(voice: defaultVoice)
    
    init() {
        pitch = Float(try! synth?.object(forProperty: .pitchBase) as! NSNumber)
        rate = synth?.rate ?? 150.0
    }
    
    var body: some View {
        HStack {
            TextEditor(text: $text)
            VStack {
                List {
                    Picker("Voice", selection: $selectedVoice) {
                        ForEach(NSSpeechSynthesizer.availableVoices, id: \.self) { voice in
                            Text(NSSpeechSynthesizer.attributes(forVoice: voice)[.name] as? String ?? voice.rawValue)
                                .tag(voice)
                        }
                    }
                    VStack(alignment: .leading) {
                        Text("Pitch")
                        HStack {
                            Slider(value: $pitch, in: 0...100)
                            Text("\(Int(floor(pitch)))")
                        }
                    }
                    VStack(alignment: .leading) {
                        Text("Rate")
                        HStack {
                            Slider(value: $rate, in: 50...350)
                            Text("\(Int(floor(rate)))")
                        }
                    }
                }
                .listStyle(.plain)
                .listRowBackground(Color.clear)
                HStack {
                    Spacer()
                    Button("Speak") {
                        synth?.setVoice(selectedVoice)
                        try? synth?.setObject(pitch, forProperty: .pitchBase)
                        try? synth?.setObject(floor(rate), forProperty: .rate)
                        if !text.isEmpty {
                            synth?.startSpeaking(text)
                        }
                    }
                }
                .padding(8)
            }
        }
    }
}



#Preview {
    ContentView()
}
