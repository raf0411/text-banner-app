//
//  EditModeView.swift
//  TextBanner
//
//  Created by Raissa Raffi Darmawan on 15/12/26.
//

import SwiftUI

struct EditModeView: View {
    @Binding var text: String
    @Binding var textColor: Color
    @Binding var isShowingExitFullScreenButton: Bool
    @Binding var isFullScreen: Bool
    @Binding var isBold: Bool
    @Binding var isUnderline: Bool
    @Binding var isItalic: Bool
    @Binding var isShowTextColors: Bool
    @Binding var isShowBackgroundColors: Bool
    @Binding var backgroundColor: Color
    @Binding var isShowingEditing: Bool
    @Binding var textDraft: String
    
    var body: some View {
        VStack {
            Spacer()
            
            Text(text)
                .font(.largeTitle)
                .foregroundStyle(textColor)
                .multilineTextAlignment(.center)
                .padding()
                .bold(isBold)
                .underline(isUnderline)
                .italic(isItalic)
                
            Spacer()
            
            VStack(alignment: .leading, spacing: 32) {
                // Text colors
                if isShowTextColors {
                    HStack {
                        ForEach(textColors, id: \.self) { color in
                            Button(action: {
                                textColor = color
                                
                            }, label: {
                                Circle()
                                    .fill(color)
                                    .stroke(.white, lineWidth: textColor == color ? 3 : 0)
                                    .frame(width: 30)
                            })
                        }
                    }
                    .padding()
                    .background(
                       RoundedRectangle(cornerRadius: 32)
                        .fill(.blue2)
                        .stroke(.black, lineWidth: 4)
                    )
                }
                
                // Background colors
                if isShowBackgroundColors {
                    HStack {
                        ForEach(colors, id: \.self) { color in
                            Button(action: {
                                backgroundColor = color
                                
                            }, label: {
                                Circle()
                                    .fill(color)
                                    .stroke(.white, lineWidth: backgroundColor == color ? 3 : 0)
                                    .frame(width: 30)
                            })
                        }
                    }
                    .padding()
                    .background(
                       RoundedRectangle(cornerRadius: 32)
                        .fill(.blue2)
                        .stroke(.black, lineWidth: 4)
                    )
                }
                
                HStack(spacing: 16) {
                    CircleButton(onPressed: {
                        isShowingEditing = true
                    }, icon: "edit", color: .blue1)
                    
                    CircleButton(onPressed: {
                        isShowBackgroundColors.toggle()
                        isShowTextColors = false
                    }, icon: "background_color", color: .green3)
                    
                    CircleButton(onPressed: {
                        isShowTextColors.toggle()
                        isShowBackgroundColors = false
                    }, icon: "text_color", color: .red1)
                    
                    Button(action: {
                        isFullScreen.toggle()
                        AppDelegate.orientationLock = .landscape
                    }, label: {
                        Image(isFullScreen ? "exit_full_screen" : "view_full_screen")
                    })
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(.yellow1)
                            .stroke(.black, lineWidth: 4)
                    )
                }
                
                HStack(spacing: 16) {
                    FontStyleButton(onPressed: {
                        isBold.toggle()
                    }, icon: "bold", isOn: $isBold)
                    FontStyleButton(onPressed: {
                        isItalic.toggle()
                    }, icon: "italic", isOn: $isItalic)
                    FontStyleButton(onPressed: {
                        isUnderline.toggle()
                    }, icon: "underline", isOn: $isUnderline)
                }
            }
        }
        .sheet(
            isPresented: $isShowingEditing,
            onDismiss: {
                isShowingEditing = false
            }
        ) {
            NavigationStack {
                ZStack {
                    backgroundColor.opacity(0.8)
                        .ignoresSafeArea()
                    
                    VStack {
                        HStack {
                            TextField(text: $textDraft, axis: .vertical, label: {
                                Text("Enter your text here...")
                                    .foregroundStyle(.white.opacity(0.8))
                            })
                            .padding(.horizontal, 16)
                            .padding(.vertical, 64)
                            .background(RoundedRectangle(cornerRadius: 16).fill(.blue2).stroke(.black, lineWidth: 5))
                            .font(.title)
                            .foregroundStyle(.white)
                        }
                        .padding(24)
                        
                        CircleButton(onPressed: {
                            textDraft = ""
                        }, icon: "bin", color: .red1)
                    }
                    .toolbar {
                        ToolbarItem(placement: .cancellationAction) {
                            Button(action: {
                                textDraft = text
                                isShowingEditing.toggle()
                            }, label: {
                                Image(systemName: "xmark")
                            })
                        }
                        
                        ToolbarItem(placement: .confirmationAction) {
                            Button(action: {
                                isShowingEditing.toggle()
                                text = textDraft
                            }, label: {
                                Image(systemName: "checkmark")
                            })
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    EditModeView(
        text: .constant("This is a text."), textColor: .constant(.white), isShowingExitFullScreenButton: .constant(true), isFullScreen: .constant(false), isBold: .constant(true), isUnderline: .constant(false), isItalic: .constant(false), isShowTextColors: .constant(true), isShowBackgroundColors: .constant(true), backgroundColor: .constant(.background), isShowingEditing: .constant(false), textDraft: .constant("This is a text.")
    )
}
