import SwiftUI
import Charts

struct ChartView: View {
    @State private var selectedDay: String?

    var body: some View {
        Chart {
            ForEach(records) { record in
                BarMark(
                    x: .value("Day", record.day.rawValue),
                    y: .value("Minutes", record.minutes)
                )
                .foregroundStyle(
                    by: .value("Type", record.type.rawValue)
                )
                .opacity(
                    selectedDay == nil || selectedDay == record.day.rawValue ? 1 : 0.5
                )
                .annotation(position: .overlay) {
                    Text("\(record.minutes)")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundStyle(.white)
                }
            }
            if let selectedDay {
                RuleMark(x: .value("Day", selectedDay))
                    .zIndex(-1)
                    .annotation(
                        position: .top,
                        overflowResolution: .init(
                            x: .fit(to: .chart),
                            y: .disabled
                        )
                    ) {
                        VStack {
                            Text(selectedDay.uppercased())
                                .font(.title2)
                                .foregroundStyle(.white)
                                .fixedSize()
                        }
                        .padding()
                        .background {
                            RoundedRectangle(cornerRadius: 16)
                                .fill(.green.gradient)
                        }
                    }
            }
        }
        .chartXSelection(value: $selectedDay.animation(.easeInOut))
        .chartYScale(range: .plotDimension(padding: 16))
        .chartYAxisLabel("Minutes")
        .padding()
        .safeAreaPadding(.top)
    }
}

enum DayOfWeek: String {
    case mon, tue, wed, thu, fri, sat, sun
}

enum SleepType: String {
    case light, deep
    case rapidEyeMovement = "rapid eye movement"
}

struct SleepData: Identifiable {
    let id = UUID().uuidString
    let day: DayOfWeek
    let minutes: UInt
    let type: SleepType
}


let records: [SleepData] = [
    SleepData(day: .mon, minutes: 180, type: .light),
    SleepData(day: .mon, minutes: 180, type: .deep),
    SleepData(day: .mon, minutes: 180, type: .rapidEyeMovement),

    SleepData(day: .tue, minutes: 60, type: .light),
    SleepData(day: .tue, minutes: 240, type: .deep),
    SleepData(day: .tue, minutes: 60, type: .rapidEyeMovement),

    SleepData(day: .wed, minutes: 60, type: .light),
    SleepData(day: .wed, minutes: 240, type: .deep),
    SleepData(day: .wed, minutes: 90, type: .rapidEyeMovement),

    SleepData(day: .thu, minutes: 30, type: .light),
    SleepData(day: .thu, minutes: 180, type: .deep),
    SleepData(day: .thu, minutes: 240, type: .rapidEyeMovement),

    SleepData(day: .fri, minutes: 60, type: .light),
    SleepData(day: .fri, minutes: 180, type: .deep),
    SleepData(day: .fri, minutes: 240, type: .rapidEyeMovement),

    SleepData(day: .sat, minutes: 120, type: .light),
    SleepData(day: .sat, minutes: 180, type: .deep),
    SleepData(day: .sat, minutes: 90, type: .rapidEyeMovement),

    SleepData(day: .sun, minutes: 120, type: .light),
    SleepData(day: .sun, minutes: 240, type: .deep),
    SleepData(day: .sun, minutes: 60, type: .rapidEyeMovement),
]

#Preview {
    ChartView()
}
