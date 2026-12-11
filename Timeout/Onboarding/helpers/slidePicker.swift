import SwiftUI
import Inject


struct SlidePicker: View {
    @ObserveInjection private var inject
    var minNumber: Int = 1
    var maxNumber: Int = 100
    var step: Int = 1
    var unit: String? = nil
    var majorEvery: Int = 5

    @Binding var currentNumber: Int

    private let tickWidth: CGFloat = 2
    private let tickSpacing: CGFloat = 14


    private var values: [Int] {
        Array(stride(from: minNumber, through: maxNumber, by: step))
    }

    var body: some View {
        VStack(spacing: 28){
            VStack {
                Text("\(currentNumber)")
                    .font(.custom("BricolageGrotesque-Bold", size: 80))
                    .contentTransition(.numericText(value: Double(currentNumber)))
                    .animation(.snappy, value: currentNumber)

                if let unit {
                    Text(unit)
                        .font(.custom("BricolageGrotesque-Regular", size: 16))
                        .foregroundStyle(.gray)
                }
            }

            
            GeometryReader {geo in
                ScrollViewReader { proxy in 
                     ScrollView(.horizontal) {
                        HStack(spacing: tickSpacing) {
                            ForEach(values, id:\.self) { value in
                                tick(for: value)
                            }
                        }
                        .scrollTargetLayout()
                    }
                    .scrollIndicators(.hidden)
                    .scrollTargetBehavior(.viewAligned)
                    .scrollPosition(id: Binding(
                        get: {currentNumber},
                        set: {if let new = $0 {currentNumber = new}}
                    ), anchor: .center)
                    .contentMargins(.horizontal, geo.size.width / 2 - tickWidth / 2, for: .scrollContent)
                    .onAppear {
                        DispatchQueue.main.async {
                            proxy.scrollTo(currentNumber, anchor: .center)
                        }
                    }
                    .mask(
                        LinearGradient(
                            stops: [
                                .init(color: .clear, location: 0),
                                .init(color: .black, location: 0.25),
                                .init(color: .black, location: 0.75),
                                .init(color: .clear, location: 1)
                            ],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .overlay(alignment: .top, content: {
                        Capsule()
                            .fill(Color(hex: 0x2B63F0))
                            .frame(width: 4, height: 44)
                            .offset(y: -4)
                    })
                }
            }
            .frame(height: 70)
        }
        .sensoryFeedback(trigger: currentNumber){_, newValue in 
            isMajor(newValue) ? .impact(weight: .medium) : .selection
        }
        .enableInjection()
        
    }

    private func isMajor(_ value: Int) -> Bool {
        value % majorEvery == 0
    }

    private func tick(for value: Int) -> some View {
        let major = isMajor(value)

        return VStack(spacing: 8) {
            Capsule()
                .fill(.white.opacity(major ? 0.8 : 0.3))
                .frame(width: tickWidth, height: major ? 36: 20)
                .frame(height: 36, alignment: .top)

            Text(major ? "\(value)" : "")
                .font(.custom("BricolageGrotesque-Regular", size: 12))
                .foregroundStyle(.gray)
                .fixedSize()
        }   
        .frame(width: tickWidth)
        .id(value)
    }
}