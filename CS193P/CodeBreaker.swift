
//
//  CodeBreaker.swift
//  CodeBreakerApp
//
//  Created by MacBook on 09/11/2026.
//

import Foundation

typealias Peg = String

struct CodeBreaker {
    var masterCode: Code
    var guess: Code
    var attempts: [Code] = []
    let pegChoices: [Peg]
    
    // Initialize the game with a selected word length and QWERTY letters
    init(numberOfPegs: Int = 5, pegChoices: [Peg] = "QWERTYUIOPASDFGHJKLZXCVBNM".map { String($0)}) {
        self.pegChoices = pegChoices
        masterCode = Code(kind: .master(isHidden: true), numberOfPegs: numberOfPegs)
        guess = Code(kind: .guess, numberOfPegs: numberOfPegs)
        masterCode.randomize(from: pegChoices)
        print(masterCode)
    }
    
    // Check whether the game has been won
    var isOver: Bool {
        attempts.last?.pegs == masterCode.pegs
    }
    
    // Save the guess, calculate matches and check for a win
    mutating func attemptGuess() {
        var attempt = guess
        attempt.kind = .attempt(guess.match(against: masterCode))
        attempts.append(attempt)
        guess.reset()
        if isOver {
            masterCode.kind = .master(isHidden: false)
        }
    }
    
    // Set a selected letter at the given position
    mutating func setGuessPeg(_ peg: Peg, at index: Int) {
        guard guess.pegs.indices.contains(index) else { return }
        guess.pegs[index] = peg
    }
    
    // Move to the next letter in the choices
    mutating func changeGuessPeg(at index: Int) {
        let existingPeg = guess.pegs[index]
        if let indexOfExistingPegInPegChoices = pegChoices.firstIndex(of: existingPeg) {
            let newPeg = pegChoices[(indexOfExistingPegInPegChoices + 1) % pegChoices.count]
            guess.pegs[index] = newPeg
        } else {
            guess.pegs[index] = pegChoices.first ?? Code.missingPeg
        }
    }
}
