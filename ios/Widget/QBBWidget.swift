import SwiftUI
import WidgetKit

struct ThoughtEntry: TimelineEntry {
    let date: Date
    let thought: String
}

struct ThoughtProvider: TimelineProvider {
    func placeholder(in context: Context) -> ThoughtEntry {
        ThoughtEntry(date: .now, thought: DailyThought.all[0])
    }

    func getSnapshot(in context: Context, completion: @escaping (ThoughtEntry) -> Void) {
        let now = Date()
        completion(ThoughtEntry(date: now, thought: DailyThought.forDate(now)))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<ThoughtEntry>) -> Void) {
        let now = Date()
        let calendar = Calendar.current
        let start = calendar.startOfDay(for: now)
        var entries = [ThoughtEntry(date: now, thought: DailyThought.forDate(now))]
        for offset in 1...7 {
            if let day = calendar.date(byAdding: .day, value: offset, to: start) {
                entries.append(ThoughtEntry(date: day, thought: DailyThought.forDate(day)))
            }
        }
        completion(Timeline(entries: entries, policy: .atEnd))
    }
}

struct ThoughtWidgetView: View {
    @Environment(\.widgetFamily) private var family
    let entry: ThoughtEntry

    var body: some View {
        Group {
            if family == .accessoryRectangular {
                VStack(alignment: .leading, spacing: 2) {
                    Text("QBB · DAILY THOUGHT")
                        .font(.caption2.weight(.semibold))
                        .widgetAccentable()
                    Text(entry.thought)
                        .font(.caption)
                        .lineLimit(3)
                        .minimumScaleFactor(0.65)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
            } else {
                VStack(alignment: .leading, spacing: 8) {
                    Text("QBB · DAILY THOUGHT")
                        .font(.caption2.weight(.semibold))
                        .tracking(1)
                        .widgetAccentable()
                    Spacer(minLength: 0)
                    Text(entry.thought)
                        .font(.system(family == .systemSmall ? .subheadline : .title3, design: .serif))
                        .minimumScaleFactor(0.65)
                        .lineLimit(family == .systemSmall ? 7 : 5)
                    Spacer(minLength: 0)
                }
                .foregroundStyle(Color(red: 0.16, green: 0.23, blue: 0.17))
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
            }
        }
        .containerBackground(for: .widget) {
            Color(red: 0.89, green: 0.91, blue: 0.85)
        }
    }
}

@main
struct QBBWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "QBB.DailyThought", provider: ThoughtProvider()) { entry in
            ThoughtWidgetView(entry: entry)
        }
        .configurationDisplayName("QBB Daily Thought")
        .description("A little perspective, every day.")
        .supportedFamilies([.systemSmall, .systemMedium, .accessoryRectangular])
    }
}
