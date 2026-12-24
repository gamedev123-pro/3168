
import SwiftUI

struct ContentView: View {
    @State private var menuOpen = true
    @State private var aimAssist = false
    @State private var esp = true
    @State private var nameTags = true
    @State private var silentAim = false
    @State private var radius = 75.0

    @State private var buttonPosition = CGPoint(x: 320, y: 300)

    var body: some View {
        GeometryReader { geo in
            ZStack {
                Color(red: 0.035, green: 0.025, blue: 0.03)
                    .ignoresSafeArea()

                VStack(spacing: 18) {
                    Text("SHADOW PANEL")
                        .font(.system(size: 29, weight: .black))
                        .foregroundColor(.red)

                    Text("PRIVATE TRAINING SANDBOX")
                        .font(.caption.bold())
                        .foregroundColor(.gray)

                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.black)
                            .overlay {
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(.red.opacity(0.6), lineWidth: 2)
                            }

                        VStack(spacing: 18) {
                            Text("TARGET ARENA")
                                .foregroundColor(.red)
                                .font(.headline)

                            target(name: "BOT ALPHA", x: -65, y: -35)
                            target(name: "BOT BETA", x: 65, y: 35)

                            Text("SIMULATED TARGETS ONLY")
                                .font(.caption2)
                                .foregroundColor(.gray)
                        }
                    }
                    .frame(height: 250)

                    Spacer()

                    Text("SHADOW PANEL • v1.0")
                        .foregroundColor(.gray)
                        .font(.caption)
                }
                .padding(.top, 60)
                .padding(.horizontal, 20)

                if menuOpen {
                    menu
                        .frame(width: 290)
                        .position(
                            x: geo.size.width / 2,
                            y: geo.size.height / 2
                        )
                        .transition(.scale.combined(with: .opacity))
                }

                Button {
                    withAnimation(.spring()) {
                        menuOpen.toggle()
                    }
                } label: {
                    Image(systemName: "scope")
                        .font(.system(size: 25, weight: .bold))
                        .foregroundColor(.white)
                        .frame(width: 58, height: 58)
                        .background(
                            Circle().fill(Color.red)
                        )
                        .overlay {
                            Circle().stroke(.white.opacity(0.7), lineWidth: 1)
                        }
                        .shadow(color: .red.opacity(0.6), radius: 12)
                }
                .position(buttonPosition)
                .gesture(
                    DragGesture().onChanged { value in
                        buttonPosition = CGPoint(
                            x: min(max(35, value.location.x), geo.size.width - 35),
                            y: min(max(60, value.location.y), geo.size.height - 60)
                        )
                    }
                )
            }
            .onAppear {
                buttonPosition = CGPoint(
                    x: geo.size.width - 55,
                    y: geo.size.height - 100
                )
            }
        }
        .preferredColorScheme(.dark)
    }

    var menu: some View {
        VStack(spacing: 15) {
            HStack {
                Text("SHADOW PANEL")
                    .font(.headline.bold())
                    .foregroundColor(.red)

                Spacer()

                Text("DEMO")
                    .font(.caption.bold())
                    .foregroundColor(.red)
            }

            Divider().overlay(.red.opacity(0.5))

            setting("Aim Assist", subtitle: "Practice targeting",
                    value: $aimAssist)

            setting("ESP", subtitle: "Highlight sandbox targets",
                    value: $esp)

            setting("Name Tags", subtitle: "Display target names",
                    value: $nameTags)

            setting("Silent Aim Simulation",
                    subtitle: "Private sandbox demonstration",
                    value: $silentAim)

            Divider().overlay(.red.opacity(0.5))

            VStack(alignment: .leading) {
                HStack {
                    Text("Target Radius")
                    Spacer()
                    Text("\(Int(radius))%")
                        .foregroundColor(.red)
                }

                Slider(value: $radius, in: 10...100)
                    .tint(.red)
            }

            Button {
                aimAssist = false
                esp = false
                nameTags = false
                silentAim = false
                radius = 75
            } label: {
                Text("RESET SETTINGS")
                    .font(.caption.bold())
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.red.opacity(0.8))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
        }
        .padding(18)
        .background(Color(red: 0.09, green: 0.055, blue: 0.06))
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .overlay {
            RoundedRectangle(cornerRadius: 20)
                .stroke(.red, lineWidth: 1.5)
        }
        .shadow(color: .red.opacity(0.25), radius: 20)
    }

    func setting(
        _ title: String,
        subtitle: String,
        value: Binding<Bool>
    ) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.system(size: 14, weight: .bold))

                Text(subtitle)
                    .font(.system(size: 10))
                    .foregroundColor(.gray)
            }

            Spacer()

            Toggle(title, isOn: value)
                .labelsHidden()
                .tint(.red)
        }
    }

    func target(name: String, x: CGFloat, y: CGFloat) -> some View {
        VStack(spacing: 5) {
            if nameTags {
                Text(name)
                    .font(.caption.bold())
                    .foregroundColor(.red)
            }

            Circle()
                .stroke(esp ? .red : .gray, lineWidth: 2)
                .frame(width: 45, height: 45)
                .overlay {
                    Circle()
                        .fill(.red.opacity(0.25))
                        .frame(width: 12, height: 12)
                }
        }
        .offset(x: x, y: y)
    }
}

#Preview {
    ContentView()
}
