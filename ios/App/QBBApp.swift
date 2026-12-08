import SwiftUI

@main
struct QBBApp: App {
    var body: some Scene {
        WindowGroup {
            TimelineView(.everyMinute) { context in
                ScrollView {
                    VStack(alignment: .leading, spacing: 22) {
                        Text("QUIETLY BECOMING BETTER")
                            .font(.caption.weight(.semibold))
                            .tracking(2)
                        Text("A little better, a little more you.")
                            .font(.largeTitle.weight(.medium))
                        VStack(alignment: .leading, spacing: 12) {
                            Text("A THOUGHT FOR TODAY")
                                .font(.caption.weight(.semibold))
                            Text(DailyThought.forDate(context.date))
                                .font(.system(.title2, design: .serif))
                        }
                        .padding(22)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color(red: 0.83, green: 0.87, blue: 0.80), in: RoundedRectangle(cornerRadius: 22))
                        Link(destination: URL(string: "https://darcyallen95-hue.github.io/QBB/")!) {
                            Text("Open QBB journal")
                                .fontWeight(.semibold)
                                .frame(maxWidth: .infinity, minHeight: 48)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(Color(red: 0.25, green: 0.35, blue: 0.27))
                        Text("Add QBB Daily Thought from the iPhone widget gallery. Your existing web journal remains separate; this app does not import or change your entries.")
                            .font(.footnote)
                    }
                    .foregroundStyle(Color(red: 0.16, green: 0.23, blue: 0.17))
                    .padding(24)
                }
                .background(Color(red: 0.96, green: 0.94, blue: 0.91).ignoresSafeArea())
            }
        }
    }
}
