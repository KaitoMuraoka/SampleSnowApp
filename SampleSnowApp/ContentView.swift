//
//  ContentView.swift
//  SampleSnowApp
//
//  Created by KaitoMuraoka on 2025/10/18.
//

import SwiftUI
import SpriteKit

struct ContentView: View {
    var body: some View {
        ZStack {
            // 画面全体に雨を降らせたいので GeometryReader で画面サイズを取得する
            GeometryReader { geometry in
                SpriteView(
                    scene: self.createSnowParticleScene(size: geometry.size),
                    options: [.allowsTransparency]
                ).ignoresSafeArea(.all)
            }
            
            VStack {
                Image(systemName: "globe")
                    .imageScale(.large)
                    .foregroundStyle(.tint)
                Text("Hello, world!")
                    .foregroundStyle(.background)
            }
            .padding()
        }
    }
    
    private func createSnowParticleScene(size: CGSize) -> SKScene {
        guard let emitterNode = SKEmitterNode(fileNamed: "MyParticle") else { return SKScene(size: size) }
        let scene = SKScene(size: size)
        scene.addChild(emitterNode)
        scene.anchorPoint = .init(x: 0.5, y: 1)
        return scene
    }
}

#Preview {
    ContentView()
}
