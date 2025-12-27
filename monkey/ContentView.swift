//
//  ContentView.swift
//  monkey
//
//  Created by 114-1iosClassStudent01 on 2025/12/27.
//

import SwiftUI
import AVFoundation
import Combine


class AudioManager: ObservableObject {
    static let shared = AudioManager()
    private init() {}
    
    private var player: AVAudioPlayer?
    @Published var volume: Float = 0.5 { didSet { player?.volume = volume } }
    @Published var isPlaying: Bool = false
    
    func playBGM(soundName: String?) {
        
        guard let name = soundName else {
            stopBGM()
            return
        }
        
       
        guard let url = Bundle.main.url(forResource: name, withExtension: "m4a") else {
            print("找不到音效檔案: \(name)")
            return
        }

        do {
            if player?.url == url && isPlaying { return } //
            player = try AVAudioPlayer(contentsOf: url)
            player?.numberOfLoops = -1
            player?.volume = volume
            player?.prepareToPlay()
            player?.play()
            self.isPlaying = true
        } catch { print("播放失敗: \(error)") }
    }
    
    func stopBGM() {
        player?.stop()
        isPlaying = false
    }
}
struct     ContentView: View {
   
    @State private var isOn: Bool = false
    @State private var timer: AnyCancellable?
    @ObservedObject private var audio = AudioManager.shared
    @State private var showAlert = false
    @State private var alertTitle = ""
    @AppStorage("tmm") var tm: Int = 0
    @State private var shakeOffset: CGFloat = 0
    @State private var blurAmount: CGFloat = 0
    @State private var imageOpacity: Double = 0
    @State private var isExploding: Bool = false
    var body: some View
    {
       
        
        ZStack
        {
            
            Color.black
                .ignoresSafeArea(edges: .all)
            
            RoundedRectangle(cornerRadius: 12).foregroundStyle(Color(red: 0.60, green: 0.08, blue: 0.12)
)
                .frame(width: 100, height: 750)
            
            RoundedRectangle(cornerRadius: 12).foregroundStyle(Color(red: 0.60, green: 0.08, blue: 0.12)
)
                .frame(width: 100, height: 750)
                .offset(x: -130)
            RoundedRectangle(cornerRadius: 12).foregroundStyle(Color(red: 0.60, green: 0.08, blue: 0.12)
)
                .frame(width: 100, height: 750)
                .offset(x: 130)
            RoundedRectangle(cornerRadius: 5).foregroundStyle(Color(red: 0.08, green: 0.32, blue: 0.22))
                .frame(width: 360, height: 70)
            RoundedRectangle(cornerRadius: 5).foregroundStyle(Color(red: 0.08, green: 0.32, blue: 0.22))
                .frame(width: 360, height: 70)
                .offset(y: 340)
            RoundedRectangle(cornerRadius: 5).foregroundStyle(Color(red: 0.08, green: 0.32, blue: 0.22))
                .frame(width: 360, height: 70)
                .offset(y: -340)
            Text("炸彈")
                .font(.system(size:70, weight: .bold, design: .monospaced))
                .offset(y: -340)
            Text("會爆炸喔")
                .font(.system(size:70, weight: .bold, design: .monospaced))
                .offset(y: 340)
            VStack(spacing: 60){
                
           
            Text(timestring(from: tm))
                .font(.system(size: 90, weight: .bold, design: .monospaced))
                .padding()
                .foregroundStyle(.red)
                .background(RoundedRectangle(cornerRadius: 12).foregroundStyle(.black))
                .padding(.leading, 5)
                VStack(spacing: 70){
                    HStack(spacing: 40)
                    {
                        Button(isOn ? "暫停" : "開始" )
                        {
                            if isOn
                            {
                                pause()
                            }
                            else
                            {
                                start()
                            }
                        }  .font(.system(size: 25, weight: .bold, design: .monospaced))
                            .foregroundStyle(.white)
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 30)
                                    .fill(Color.gray)
                                    .shadow(radius: 5)
                                    .frame(width: 100, height: 100)
                            )
                            .glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30))
                        Button("reset")
                        {
                            reset()
                        }  .font(.system(size: 25, weight: .bold, design: .monospaced))
                            .foregroundStyle(.white)
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 30)
                                    .fill(Color.gray)
                                    .shadow(radius: 5)
                                    .frame(width: 100, height: 100)
                            )
                            .glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30))
                    }.padding(.leading, 30)
                    HStack(spacing: 60)
                    {
                        
                        
                        Button("30秒")
                        {
                            pause()
                            isOn = false
                            tm += 30
                        }  .font(.system(size: 25, weight: .bold, design: .monospaced))
                            .padding()
                            .foregroundStyle(.white)
                        
                            .background(
                                RoundedRectangle(cornerRadius: 30)
                                    .fill(Color.gray)
                                    .shadow(radius: 5)
                                    .frame(width: 100, height: 100)
                            )
                            .glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30))
                        Button("1分")
                        {
                            pause()
                            isOn = false
                            tm += 60
                        }  .font(.system(size: 25, weight: .bold, design: .monospaced))
                            .padding()
                            .foregroundStyle(.white)
                        
                        
                            .background(
                                RoundedRectangle(cornerRadius: 30)
                                    .fill(Color.gray)
                                    .shadow(radius: 5)
                                    .frame(width: 100, height: 100)
                            )
                            .glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30))
                        
                        
                    }.padding(.leading, 5)
                    HStack(spacing: 60)
                    {
                        
                        Button("5分")
                        {
                            pause()
                            isOn = false
                            tm += 300
                        }  .font(.system(size: 25, weight: .bold, design: .monospaced))
                            .padding()
                            .foregroundStyle(.white)
                            .background(
                                RoundedRectangle(cornerRadius: 30)
                                    .fill(Color.gray)
                                    .shadow(radius: 5)
                                    .frame(width: 100, height: 100)
                            )
                            .glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30))
                        Button("10分")
                        {
                            pause()
                            isOn = false
                            tm += 600
                        }  .font(.system(size: 25, weight: .bold, design: .monospaced))
                            .padding()
                            .foregroundStyle(.white)
                            .background(
                                RoundedRectangle(cornerRadius: 30)
                                    .fill(Color.gray)
                                    .shadow(radius: 5)
                                    .frame(width: 100, height: 100)
                            )
                            .glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30))
                    }.padding(.leading, 20)
                }.background(RoundedRectangle(cornerRadius: 30)
                    .fill(Color.black)
                    .shadow(radius: 5)
                    .frame(width: 300, height: 400).offset(x:8))
                .padding(.leading, -10)
            
        }
            Image("m")
                .blur(radius: blurAmount)
                    .opacity(imageOpacity)
                    .offset(x: shakeOffset)
        } .alert( "monkey",isPresented:$showAlert){
            Button("確定")
            {
               
                isExploding = false
               
                        withAnimation(.easeInOut(duration: 1.5)) {
                            imageOpacity = 0
                            blurAmount = 15
                        }
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                    audio.stopBGM()
                   
                }
               
               
            }
        }
        
        
    }
    func start(){
        guard tm > 0 else {return}
        isOn = true
        timer = Timer
            .publish(every: 1, on: .main, in: .common )
            .autoconnect()
            .sink{ _ in
                if tm > 0{
                    tm -= 1
                }
                else
                {
                    isOn = false
                    timer?.cancel()
                    audio.playBGM(soundName: "monkey")
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                        showAlert = true
                       
                    }
                    
                    shakeTube()
                }
                   
            }
        
    }
    func pause(){
        isOn = false
        timer?.cancel()
    }
    func reset() {
        isOn = false
        timer?.cancel()
        tm = 0
    }
    func shakeTube() {
        isExploding = true

           
            withAnimation(.easeOut(duration: 1.5)) {
                blurAmount = 0
                imageOpacity = 1.0
            }

           
            Timer.scheduledTimer(withTimeInterval: 0.08, repeats: true) { timer in
                if !isExploding {
                    timer.invalidate()
                    shakeOffset = 0
                } else {
                    shakeOffset = (shakeOffset == 0) ? 12 : -12
                }
            }
        
       
    }
}
func timestring (from second: Int) ->String {
    let m = second / 60
    let s = second % 60
    return String(format: "%02d:%02d", m, s)
}





#Preview {
    ContentView()
}
