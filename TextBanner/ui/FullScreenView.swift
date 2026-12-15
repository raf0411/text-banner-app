//
//  FullScreenView.swift
//  TextBanner
//
//  Created by Raissa Raffi Darmawan on 15/12/26.
//

import SwiftUI

struct FullScreenView: View {
    @Binding var text: String
    @Binding var textColor: Color
    @Binding var isShowingExitFullScreenButton: Bool
    @Binding var isFullScreen: Bool
    @Binding var isBold: Bool
    @Binding var isUnderline: Bool
    @Binding var isItalic: Bool
    
    var body: some View {
        Text(text)
            .font(.largeTitle)
            .foregroundStyle(textColor)
            .multilineTextAlignment(.center)
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .overlay(alignment: .topTrailing) {
                if isShowingExitFullScreenButton {
                    Button(action: {
                        isFullScreen.toggle()
                        AppDelegate.orientationLock = .portrait
                    }, label: {
                        Image(systemName: isFullScreen ? "arrow.down.right.and.arrow.up.left" : "arrow.up.left.and.arrow.down.right")
                            .foregroundStyle(.black)
                    })
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(.yellow1)
                            .stroke(.black, lineWidth: 4)
                    )
                    .padding(8)
                    .opacity(0.3)
                } else {
                    
                }
            }
            .bold(isBold)
            .underline(isUnderline)
            .italic(isItalic)
    }
}

#Preview {
    ZStack {
        Color.background
            .ignoresSafeArea()
        
        FullScreenView(
            text: .constant("This is a text"), textColor: .constant(.white), isShowingExitFullScreenButton: .constant(true), isFullScreen: .constant(true), isBold: .constant(false), isUnderline: .constant(false), isItalic: .constant(false)
        )
    }
}
