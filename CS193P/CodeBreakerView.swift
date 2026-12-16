//
//  CodeBreakerView.swift
//  CS193P
//
//  Created by MacBook on 21/10/2026.
//




import SwiftUI

struct CodeBreakerView: View {
    // MARK: Data In
    @Environment(\.words) var words
    
    // MARK: Data Owned by Me
    @State private var game = CodeBreaker()
    @State private var selection: Int = 0
    @State private var wordLength = 5 // Selected secret word length
    
    // MARK: - Body
    
    var body: some View {
        VStack(spacing: 12) {
            // Choose the secret word length
            Picker("Word length", selection: $wordLength) {
                ForEach(3...6, id: \.self) { length in
                    Text("\(length)")
                        .tag(length)
                }
            }
            .pickerStyle(.segmented)
            
            // Restart the game with an animation
            Button("Restart") {
                withAnimation(.easeInOut(duration: 0.3)) {
                    restartGame()
                }
            }
            .buttonStyle(.bordered)
            
            view(for: game.masterCode)
            
            ScrollView {
                if !game.isOver {
                    view(for: game.guess)
                }
                
                // Show previous attempts with animated transitions
                ForEach(game.attempts.indices.reversed(), id: \.self) { index in
                    view(for: game.attempts[index])
                        .transition(.move(edge: .top).combined(with: .opacity))
                }
            }
            
            // Display the QWERTY keyboard
            PegChooser(choices: game.pegChoices) { peg in
                game.setGuessPeg(peg, at: selection)
                selection = (selection + 1) % game.masterCode.pegs.count
            }
        }
        .padding()
        // Restart when the selected word length changes
        .onChange(of: wordLength) {
            restartGame()
        }
        // Set a random word when the dictionary finishes loading
        .onChange(of: words.count, initial: true) {
            if game.attempts.count == 0 && words.count > 0 {
                if let word = words.random(length: wordLength) {
                    game.masterCode.word = word
                }
            }
        }
    }
    
    // Check the guessed word before submitting it
    var guessButton: some View {
        Button("Guess") {
            let checker = UITextChecker()
            
            if checker.isAWord(game.guess.word.lowercased()) {
                withAnimation {
                    game.attemptGuess()
                    selection = 0
                }
            }
        }
        .font(.system(size: 24, weight: .semibold))
        .buttonStyle(.borderedProminent)
        .padding(5)
    }
    
    // Start a new game and reset the selection
    func restartGame() {
        game = CodeBreaker(numberOfPegs: wordLength)
        selection = 0
        
        if let word = words.random(length: wordLength) {
            game.masterCode.word = word
        }
    }
    
    func view(for code: Code) -> some View {
        HStack(spacing: 8) {
            CodeView(code: code, selection: $selection)

            if code.kind == .guess {
                guessButton
                    .fixedSize()
            }
        }
    }
}

extension Color {
    static func gray(_ brightness: CGFloat) -> Color {
        return Color(hue: 148/360, saturation: 0, brightness: brightness)
    }
}

#Preview {
    CodeBreakerView()
}




