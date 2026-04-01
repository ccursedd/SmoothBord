import SwiftUI

struct ContentView: View {
    @State private var isLoading = true
    @State private var progress: CGFloat = 0.0

    var body: some View {
        ZStack {
            VStack(spacing: 30) {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.green)
                    .scaleEffect(isLoading ? 0 : 1)
                    .animation(.spring(response: 0.6, dampingFraction: 0.7), value: isLoading)

                Text("Welcome to SmoothBord!")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .opacity(isLoading ? 0 : 1)
                    .animation(.easeOut(duration: 0.5).delay(0.2), value: isLoading)

                Text("Your app is ready")
                    .font(.title3)
                    .foregroundColor(.secondary)
                    .opacity(isLoading ? 0 : 1)
                    .animation(.easeOut(duration: 0.5).delay(0.4), value: isLoading)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(
                LinearGradient(
                    colors: [.white, .gray.opacity(0.1)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )

            if isLoading {
                LoadingView(progress: $progress)
                    .transition(.opacity)
                    .onAppear { startLoading() }
            }
        }
    }

    private func startLoading() {
        Timer.scheduledTimer(withTimeInterval: 0.02, repeats: true) { timer in
            withAnimation(.easeInOut(duration: 0.1)) {
                if progress < 1.0 {
                    progress += 0.01
                } else {
                    timer.invalidate()
                    withAnimation(.easeOut(duration: 0.6)) {
                        isLoading = false
                    }
                }
            }
        }
    }
}

struct LoadingView: View {
    @Binding var progress: CGFloat

    var body: some View {
        ZStack {
            Color.black.opacity(0.3)
                .ignoresSafeArea()
                .background(.ultraThinMaterial)

            VStack(spacing: 40) {
                ZStack {
                    Circle()
                        .stroke(
                            LinearGradient(colors: [.blue.opacity(0.3), .purple.opacity(0.3)],
                                           startPoint: .topLeading, endPoint: .bottomTrailing),
                            lineWidth: 8
                        )
                        .frame(width: 120, height: 120)

                    Circle()
                        .trim(from: 0, to: progress)
                        .stroke(
                            LinearGradient(colors: [.blue, .purple, .pink],
                                           startPoint: .topLeading, endPoint: .bottomTrailing),
                            style: StrokeStyle(lineWidth: 8, lineCap: .round)
                        )
                        .frame(width: 120, height: 120)
                        .rotationEffect(.degrees(-90))
                        .animation(.easeInOut, value: progress)

                    Circle()
                        .fill(
                            LinearGradient(colors: [.blue.opacity(0.2), .purple.opacity(0.2)],
                                           startPoint: .topLeading, endPoint: .bottomTrailing)
                        )
                        .frame(width: 80, height: 80)

                    Image(systemName: "arrow.triangle.2.circlepath")
                        .font(.system(size: 40, weight: .light))
                        .foregroundStyle(
                            LinearGradient(colors: [.blue, .purple],
                                           startPoint: .top, endPoint: .bottom)
                        )
                        .rotationEffect(.degrees(progress * 360))
                }

                VStack(spacing: 12) {
                    Text("Loading SmoothBord")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)

                    Text("Please wait...")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    VStack(spacing: 8) {
                        GeometryReader { geometry in
                            ZStack(alignment: .leading) {
                                Rectangle()
                                    .fill(Color.gray.opacity(0.2))
                                    .frame(height: 4)
                                    .cornerRadius(2)
                                Rectangle()
                                    .fill(LinearGradient(colors: [.blue, .purple],
                                                         startPoint: .leading, endPoint: .trailing))
                                    .frame(width: geometry.size.width * progress, height: 4)
                                    .cornerRadius(2)
                                    .animation(.easeInOut, value: progress)
                            }
                        }
                        .frame(width: 200, height: 4)

                        Text("\(Int(progress * 100))%")
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .monospacedDigit()
                    }
                }
                .padding(.horizontal)
            }
            .padding(40)
            .background(
                RoundedRectangle(cornerRadius: 30)
                    .fill(.regularMaterial)
                    .shadow(color: .black.opacity(0.2), radius: 20, x: 0, y: 10)
            )
            .padding(20)
        }
    }
}

#Preview {
    ContentView()
}
