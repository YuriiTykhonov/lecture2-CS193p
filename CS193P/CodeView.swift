
//
//  CodeView.swift
//  CodeBreakerApp
//
//  Created by MacBook on 30/11/2026.
//

import SwiftUI

struct CodeView: View {
    // MARK: Data In
    let code: Code
    
    // MARK: Data Shared with Me
    @Binding var selection: Int
    
    // MARK: - Body
    
    var body: some View {
        HStack(spacing: 2) {
            ForEach(code.pegs.indices, id: \.self) { index in
                PegView(
                    peg: code.pegs[index],
                    match: code.matches?[index]
                )
                // Identify each letter by its value
                .id(code.pegs[index])
                
                // Animate letters when they appear or disappear
                .transition(.scale.combined(with: .opacity))
                .frame(maxWidth: .infinity)
                .aspectRatio(1, contentMode: .fit)
                .padding(1)
                
                // Highlight the currently selected letter
                .background {
                    if selection == index, code.kind == .guess {
                        Selection.shape
                            .foregroundStyle(Selection.color)
                    }
                }
                
                // Cover the master word while it is hidden
                .overlay {
                    Selection.shape
                        .foregroundStyle(code.isHidden ? Color.gray : .clear)
                }
                
                // Select a letter position when tapped
                .onTapGesture {
                    if code.kind == .guess {
                        selection = index
                    }
                }
            }
        }
        // Animate the selection when moving between letters
        .animation(.easeInOut(duration: 0.2), value: selection)
    }
    
    struct Selection {
        static let border: CGFloat = 2
        static let cornerRadius: CGFloat = 10
        static let color: Color = Color.gray(0.85)
        static let shape = RoundedRectangle(cornerRadius: cornerRadius)
    }
}
