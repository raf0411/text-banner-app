//
//  CircleButton.swift
//  TextBanner
//
//  Created by Raissa Raffi Darmawan on 13/12/26.
//

import SwiftUI

struct CircleButton: View {
    let onPressed: () -> Void
    let icon: String
    let color: Color
    
    var body: some View {
        Button(action: onPressed, label: {
            Image(icon)
        })
        .padding()
        .background(
            Circle()
                .fill(color)
                .stroke(.black, lineWidth: 5)
        )
    }
}

#Preview {
    CircleButton(onPressed: {}, icon: "edit", color: .blue1)
}
