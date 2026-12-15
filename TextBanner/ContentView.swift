import SwiftUI

struct ContentView: View {
    @State var text: String = "This is the text"
    @State var textDraft: String = ""
    @State var isShowingEditing: Bool = false
    @State var isBold: Bool = false
    @State var isItalic: Bool = false
    @State var isUnderline: Bool = false
    @State var isFullScreen: Bool = false
    @State var isShowingExitFullScreenButton: Bool = true
    @State var backgroundColor: Color = Color.background
    @State var textColor: Color = Color.white
    @State var isShowBackgroundColors: Bool = false
    @State var isShowTextColors: Bool = false
        
    var body: some View {
        ZStack {
            backgroundColor
                .ignoresSafeArea()
            
            if isFullScreen {
                FullScreenView(text: $text, textColor: $textColor, isShowingExitFullScreenButton: $isShowingExitFullScreenButton, isFullScreen: $isFullScreen, isBold: $isBold, isUnderline: $isUnderline, isItalic: $isUnderline)
                    .onAppear {
                        UIApplication.shared.isIdleTimerDisabled = true
                    }
                    .onDisappear {
                        UIApplication.shared.isIdleTimerDisabled = false
                    }
            } else {
                EditModeView(text: $text, textColor: $textColor, isShowingExitFullScreenButton: $isShowingExitFullScreenButton, isFullScreen: $isFullScreen, isBold: $isBold, isUnderline: $isUnderline, isItalic: $isItalic, isShowTextColors: $isShowTextColors, isShowBackgroundColors: $isShowBackgroundColors, backgroundColor: $backgroundColor, isShowingEditing: $isShowingEditing, textDraft: $textDraft)
            }
        }
        .onAppear() {
            textDraft = text
        }
    }
}


#Preview {
    ContentView()
}
