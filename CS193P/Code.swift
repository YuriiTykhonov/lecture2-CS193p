
//
//  Code.swift
//  CodeBreakerApp
//
//  Created by MacBook on 28/11/2026.
//

import Foundation

struct Code {
    var kind: Kind
    var pegs: [Peg]
    
    static let missingPeg: Peg = ""
    
    // Initialize a code with the selected number of letters
    init(kind: Kind, numberOfPegs: Int = 5) {
        self.kind = kind
        pegs = Array(repeating: Code.missingPeg, count: numberOfPegs)
    }
    
    enum Kind: Equatable {
        case master(isHidden: Bool)
        case guess
        case attempt([Match])
        case unknown
    }
    
    // Fill the code with random letters
    mutating func randomize(from pegChoices: [Peg]) {
        for index in pegs.indices {
            pegs[index] = pegChoices.randomElement() ?? Code.missingPeg
        }
    }
    
    // Convert between an array of letters and a word
    var word: String {
        get {
            pegs.joined()
        }
        set {
            pegs = newValue.map { String($0) }
        }
    }
    
    // Check whether the master word is hidden
    var isHidden: Bool {
        switch kind {
        case .master(let isHidden): return isHidden
        default: return false
        }
    }
    
    // Clear all letters from the code
    mutating func reset() {
        pegs = Array(repeating: Code.missingPeg, count: pegs.count)
    }
    
    // Return match results for an attempt
    var matches: [Match]? {
        switch kind {
        case .attempt(let matches): return matches
        default: return nil
        }
    }
    
    // Compare the guessed word with the master word
    func match(against otherCode: Code) -> [Match] {
        var pegsToMatch = otherCode.pegs
        
        let backwardsExactMatches = pegs.indices.reversed().map { index in
            if pegsToMatch.count > index, pegsToMatch[index] == pegs[index] {
                pegsToMatch.remove(at: index)
                return Match.exact
            } else {
                return .nomatch
            }
        }
        
        let exactMatches = Array(backwardsExactMatches.reversed())
        
        return pegs.indices.map { index in
            if exactMatches[index] != .exact,
               let matchIndex = pegsToMatch.firstIndex(of: pegs[index]) {
                pegsToMatch.remove(at: matchIndex)
                return .inexact
            } else {
                return exactMatches[index]
            }
        }
    }
}
