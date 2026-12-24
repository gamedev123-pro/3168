
import SwiftUI

struct ContentView: View {
    @State private var menuOpen = true
    @State private var esp = true
    @State private var nameTags = true
    @State private var aimAssist = false

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                ARGameView(
                    showESP: esp,
                    showNames: nameTags
                )
                .ignoresSafeArea()

                VStack {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("LIGHT WARS AR")
                                .font(.title2.bold())
                                .foregroundStyle(.red)

                            Text("REALITY TRAINING MODE")
                                .font(.caption2.bold())
                                .foregroundStyle(.white)
                        }

                        Spacer()

                        Circle()
                            .fill(.green)
                            .frame(width: 9, height: 9)
                        Text("AR")
                            .foregroundStyle(.white)
                    }
                    .padding()
                    .background(.black.opacity(0.75))

                    Spacer()

                    Text("TAP THE FLOOR TO PLACE A ROBOT")
                        .font(.caption.bold())
                        .foregroundStyle(.white)
                        .padding(12)
                        .background(.black.opacity(0.75))
                        .clipShape(Capsule())
                        .padding(.bottom, 24)
                }
                .ignoresSafeArea(edges: .top)

                if menuOpen {
                    VStack(spacing: 16) {
                        HStack {
                            Text("SHADOW PANEL")
                                .font(.headline.bold())
                                .foregroundStyle(.red)

                            Spacer()

                            Text("V2")
                                .foregroundStyle(.white)
                        }

                        Divider().overlay(.red)

                        setting("ESP TARGETS", value: $esp)
                        setting("NAME TAGS", value: $nameTags)
                        setting("AIM ASSIST DEMO", value: $aimAssist)

                        Text("PRIVATE AR SANDBOX")
                            .font(.caption2)
                            .foregroundStyle(.gray)
                    }
                    .padding(18)
                    .frame(width: 270)
                    .background(.black.opacity(0.94))
                    .clipShape(RoundedRectangle(cornerRadius: 18))
                    .overlay {
                        RoundedRectangle(cornerRadius: 18)
                            .stroke(.red, lineWidth: 1.5)
                    }
                    .shadow(color: .red.opacity(0.35), radius: 20)
                }

                VStack {
                    Spacer()
                    HStack {
                        Spacer()

                        Button {
                            withAnimation(.spring()) {
                                menuOpen.toggle()
                            }
                        } label: {
                            Image(systemName: "scope")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundStyle(.white)
                                .frame(width: 58, height: 58)
                                .background(.red)
                                .clipShape(Circle())
                                .shadow(color: .red.opacity(0.6), radius: 12)
                        }
                        .padding(.trailing, 22)
                        .padding(.bottom, 90)
                    }
                }
            }
            .frame(width: geometry.size.width,
                   height: geometry.size.height)
        }
        .preferredColorScheme(.dark)
    }

    private func setting(
        _ title: String,
        value: Binding<Bool>
    ) -> some View {
        Toggle(title, isOn: value)
            .font(.caption.bold())
            .tint(.red)
            .foregroundStyle(.white)
    }
}
