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
        HStack {
            ForEach(choices, id: \.self) { peg in
                Button {
                    onChoose?(peg)
                } label: {
                    PegView(peg: peg)
                }
            }
        }
    }
}

#Preview {
    PegChooser(choices: [Color.red, .blue, .green, .yellow]) { peg in
        print("chose \(peg)")
    }
        .padding()
}
