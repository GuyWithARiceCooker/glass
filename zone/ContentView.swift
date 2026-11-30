
import SwiftUI

struct ContentView: View {
    @State private var tint: Color = .blue
    @State private var showPalette = false

    private let colors: [Color] = [
        .blue, .purple, .pink, .orange,
        .green, .cyan, .white
    ]

    var body: some View {
        ZStack(alignment: .topTrailing) {

            // Transparent glass surface
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .fill(.ultraThinMaterial)
                .overlay {
                    RoundedRectangle(cornerRadius: 22)
                        .fill(tint.opacity(0.13))
                }
                .overlay {
                    RoundedRectangle(cornerRadius: 22)
                        .strokeBorder(
                            .white.opacity(0.18),
                            lineWidth: 1
                        )
                }

            // Palette button
            Button {
                withAnimation(.spring(response: 0.3)) {
                    showPalette.toggle()
                }
            } label: {
                Image(systemName: "paintpalette")
                    .font(.system(size: 17, weight: .medium))
                    .foregroundStyle(.primary.opacity(0.8))
                    .frame(width: 38, height: 38)
                    .background(.ultraThinMaterial, in: Circle())
            }
            .buttonStyle(.plain)
            .padding(14)

            // Color selection
            if showPalette {
                VStack(spacing: 10) {
                    ForEach(colors.indices, id: \.self) { index in
                        Circle()
                            .fill(colors[index])
                            .frame(width: 22, height: 22)
                            .overlay {
                                if tint == colors[index] {
                                    Circle()
                                        .strokeBorder(.white, lineWidth: 2)
                                        .padding(-3)
                                }
                            }
                            .onTapGesture {
                                withAnimation(.easeInOut(duration: 0.2)) {
                                    tint = colors[index]
                                    showPalette = false
                                }
                            }
                    }
                }
                .padding(12)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 18))
                .padding(.top, 60)
                .padding(.trailing, 14)
                .transition(.scale.combined(with: .opacity))
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 22))
        .frame(minWidth: 400, minHeight: 300)
        .background(.clear)
    }
}
