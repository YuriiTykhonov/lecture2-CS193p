
//
//  PegView.swift
//  CodeBreakerApp
//
//  Created by MacBook on 29/11/2026.
//

import SwiftUI

struct PegView: View {
    let peg: Peg
    let match: Match?

    // Set the background color based on the match result
    var backgroundColor: Color {
        switch match {
        case .exact:
            return .green
        case .inexact:
            return .yellow
        case .nomatch:
            return .gray
        case nil:
            return Color(.systemBackground)
        }
    }

    // Choose a readable text color
    var textColor: Color {
        switch match {
        case nil:
            return .primary
        case .inexact:
            return .black
        default:
            return .white
        }
    }

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                Circle()
                    .fill(backgroundColor)
                    .overlay {
                        Circle()
                            .stroke(.gray.opacity(0.35), lineWidth: 1)
                    }
                    .shadow(color: .black.opacity(0.12), radius: 2, x: 0, y: 2)

                // Display the letter inside the circle
                Text(peg)
                    .font(.system(
                        size: min(geometry.size.width * 0.42, 28),
                        weight: .bold
                    ))
                    .foregroundStyle(textColor)
            }
        }
        .aspectRatio(1, contentMode: .fit)
    }
}

#Preview {
    PegView(peg: "A", match: nil)
        .frame(width: 80, height: 80)
}
