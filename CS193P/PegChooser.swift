
//
//  PegChooser.swift
//  CodeBreakerApp
//
//  Created by MacBook on 01/12/2026.
//

import SwiftUI

struct PegChooser: View {
    
    // MARK: Data In
    let choices: [Peg]
    
    // MARK: Data Out Function
    var onChoose: ((Peg) -> Void)?

    // MARK: - Body
    
    var body: some View {
        // Arrange the letters in three QWERTY rows
        VStack(spacing: 8) {
            HStack(spacing: 5) {
                ForEach(choices.filter { "QWERTYUIOP".contains($0) }, id: \.self) { peg in
                    button(for: peg)
                }
            }
            
            HStack(spacing: 5) {
                ForEach(choices.filter { "ASDFGHJKL".contains($0) }, id: \.self) { peg in
                    button(for: peg)
                }
            }
            
            HStack(spacing: 5) {
                ForEach(choices.filter { "ZXCVBNM".contains($0) }, id: \.self) { peg in
                    button(for: peg)
                }
            }
        }
        .padding(.horizontal, 4)
    }
    
    // Create a button for each letter
    func button(for peg: Peg) -> some View {
        Button {
            // Animate the selection when a letter is pressed
            withAnimation(.easeInOut(duration: 0.12)) {
                onChoose?(peg)
            }
        } label: {
            PegView(peg: peg, match: nil)
                .frame(maxWidth: .infinity)
                .aspectRatio(1, contentMode: .fit)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    PegChooser(choices: "QWERTYUIOPASDFGHJKLZXCVBNM".map { String($0) })
}
