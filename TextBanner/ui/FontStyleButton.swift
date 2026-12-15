//
//  FontStyleButton.swift
//  TextBanner
//
//  Created by Raissa Raffi Darmawan on 13/12/26.
//

import SwiftUI

struct FontStyleButton: View {
    let onPressed: () -> Void
    let icon: String
    
    @Binding var isOn: Bool
    
    var body: some View {
        Button(action: onPressed, label: {
            Image(icon)
        })
        .padding(18)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(isOn ? .green4 : .blue2)
                .stroke(.black, lineWidth: 5)
        )
    }
}

#Preview {
    FontStyleButton(onPressed: {}, icon: "bold", isOn: .constant(true))
}
