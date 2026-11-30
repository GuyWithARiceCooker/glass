
import SwiftUI
import AppKit

struct ContentView: View {
    @State private var tint: Color = .cyan
    @State private var showPalette = false

    private let colors: [Color] = [
        .cyan,
        .blue,
        .purple,
        .pink,
        .orange,
        .green,
        .yellow,
        .white
    ]

    var body: some View {
        ZStack(alignment: .topTrailing) {

            // Full-window translucent glass
            Rectangle()
                .fill(.ultraThinMaterial)
                .overlay {
                    Rectangle()
                        .fill(tint.opacity(0.09))
                }
                .ignoresSafeArea()

            // Palette button
            Button {
                withAnimation(.spring(response: 0.3)) {
                    showPalette.toggle()
                }
            } label: {
                Image(systemName: "paintpalette")
                    .font(.system(size: 22, weight: .medium))
                    .foregroundStyle(.primary.opacity(0.75))
                    .frame(width: 44, height: 44)
                    .background(.ultraThinMaterial, in: Circle())
            }
            .buttonStyle(.plain)
            .padding(.top, 54)
            .padding(.trailing, 24)

            // Palette
            if showPalette {
                VStack(spacing: 12) {
                    ForEach(colors.indices, id: \.self) { index in
                        Circle()
                            .fill(colors[index])
                            .frame(width: 23, height: 23)
                            .overlay {
                                Circle()
                                    .strokeBorder(.white.opacity(0.8), lineWidth: 1)
                            }
                            .onTapGesture {
                                withAnimation(.easeInOut(duration: 0.25)) {
                                    tint = colors[index]
                                    showPalette = false
                                }
                            }
                    }
                }
                .padding(14)
                .background(
                    .ultraThinMaterial,
                    in: RoundedRectangle(cornerRadius: 20)
                )
                .padding(.top, 105)
                .padding(.trailing, 25)
                .transition(.scale.combined(with: .opacity))
            }
        }
        .frame(minWidth: 450, minHeight: 350)
        .background(WindowConfigurator())
    }
}

// Configure the actual macOS window
struct WindowConfigurator: NSViewRepresentable {

    func makeNSView(context: Context) -> NSView {
        let view = NSView()

        DispatchQueue.main.async {
            guard let window = view.window else { return }

            window.titlebarAppearsTransparent = true
            window.titleVisibility = .hidden

            window.styleMask.insert(.fullSizeContentView)

            window.isOpaque = false
            window.backgroundColor = .clear
            window.hasShadow = true

            window.titlebarSeparatorStyle = .none
        }

        return view
    }

    func updateNSView(_ nsView: NSView, context: Context) {}
}
