//
//  ScoreImage.swift
//  Project II
//
//  Created by Leo Fablo Silalahi on 11/03/26.
//

import SwiftUI

struct ScoreView: View {
    var score: Int
    
    var body: some View{
        Text("Score: \(score)")
            .font(.title)
            .foregroundStyle(.black)
            .padding(.horizontal,30)
            .padding(.vertical,12)
            .background(.white)
            .clipShape(Capsule())
            .overlay(Capsule().stroke(.gray.opacity(0.3), lineWidth: 2))
    }
}
