//
//  ContentView.swift
//  Project II
//
//  Created by Leo Fablo Silalahi on 25/02/26.
//

import SwiftUI

struct ContentView: View {
    
    @State private var countries = ["Estonia" , "France" , "Germany" , "Ireland" , "Italy" , "Nigeria" , "Poland" , "Spain" , "UK" , "Ukraine" , "US"].shuffled()
    @State private var correctAnswer = Int.random(in: 0...2)
    @State private var showingScore = false
    @State private var scoreTitle = ""
    @State private var score = 0
    
    var body: some View {
        ZStack{
            Color.blue.ignoresSafeArea()
            VStack(spacing: 30){
                VStack{
                    Text("Tap the flag of")
                    Text(countries[correctAnswer])
                }
                
                // Untuk menrandom negara
                // Bikin tiga button
                
                ForEach(0..<3){
                    number in Button {
                         flagTapped(number)
                    } label: {
                        FlagImage(country: countries[number])
                    }
                }
                ScoreView(score: score)
            }
        }
        .alert(scoreTitle, isPresented: $showingScore){
            Button("Countinue", action: askQUestion)
        }
    }
    // fungsi untuk ngecek apakah apakah benar nama negara dan bendera yang di tap user//
    // Ngecek fungsi dari flag
    
    func flagTapped(_ number: Int){
        if number == correctAnswer {
            scoreTitle = "Correct"
            score += 1
        } else {
            scoreTitle = "Wrong! That was the flag of \(countries[number])"
            score -= 1
        }
        showingScore = true
    }
    
    // fungsi untuk membuat/memanggil random yang baru
    func askQUestion(){
        countries.shuffle()
        correctAnswer = Int.random(in: 0...2)
    }
}

#Preview {
    ContentView()
}
