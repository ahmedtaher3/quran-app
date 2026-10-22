import SwiftUI
import WidgetKit

// Five prayers, the next one highlighted, live countdown.
// Data comes from Dart (PrayerWidget.push): epoch seconds, 5 per day.

private let group = "group.com.ahmedtaher.quran"
private let names = ["الفجر", "الظهر", "العصر", "المغرب", "العشاء"]
private let teal = Color(red: 0, green: 0.41, blue: 0.36)

struct PrayerEntry: TimelineEntry {
  let date: Date
  let times: [Date]

  /// Index of the next prayer in `times`, or nil when there's no data.
  var nextIndex: Int? { times.firstIndex { $0 > date } }
}

struct Provider: TimelineProvider {
  private func load() -> [Date] {
    let raw = UserDefaults(suiteName: group)?.string(forKey: "prayer_times") ?? ""
    return raw.split(separator: ",").compactMap { Double($0) }.map { Date(timeIntervalSince1970: $0) }
  }

  func placeholder(in context: Context) -> PrayerEntry {
    let now = Date()
    return PrayerEntry(date: now, times: (1...5).map { now.addingTimeInterval(Double($0) * 10800) })
  }

  func getSnapshot(in context: Context, completion: @escaping (PrayerEntry) -> Void) {
    let t = load()
    completion(t.isEmpty ? placeholder(in: context) : PrayerEntry(date: Date(), times: t))
  }

  func getTimeline(in context: Context, completion: @escaping (Timeline<PrayerEntry>) -> Void) {
    let t = load()
    let now = Date()
    // one entry now, then one at each of the next 10 prayers so the highlight moves
    let upcoming = t.filter { $0 > now }.prefix(10)
    let entries = [PrayerEntry(date: now, times: t)] + upcoming.map { PrayerEntry(date: $0, times: t) }
    completion(Timeline(entries: entries, policy: .atEnd))
  }
}

private let timeFmt: DateFormatter = {
  let f = DateFormatter()
  f.locale = Locale(identifier: "ar")
  f.timeStyle = .short
  return f
}()

struct PrayerWidgetView: View {
  @Environment(\.widgetFamily) var family
  let entry: PrayerEntry

  var body: some View {
    Group {
      if let i = entry.nextIndex {
        if family == .systemSmall { small(i) } else { medium(i) }
      } else {
        Text("افتح التطبيق لتحديث المواقيت")
          .font(.footnote.bold()).foregroundColor(.white).multilineTextAlignment(.center)
      }
    }
    .environment(\.layoutDirection, .rightToLeft)
    .widgetBackground(LinearGradient(
      colors: [Color(red: 0, green: 0.30, blue: 0.25), Color(red: 0, green: 0.47, blue: 0.42)],
      startPoint: .topLeading, endPoint: .bottomTrailing))
  }

  private func countdown(_ i: Int) -> some View {
    Text(entry.times[i], style: .timer)
      .font(.system(.title3, design: .rounded).monospacedDigit().bold())
      .foregroundColor(Color(red: 1, green: 0.84, blue: 0.31))
      .environment(\.layoutDirection, .leftToRight)
  }

  private func small(_ i: Int) -> some View {
    VStack(alignment: .leading, spacing: 4) {
      Text("الصلاة القادمة").font(.caption2).foregroundColor(.white.opacity(0.7))
      Text(names[i % 5]).font(.title2.bold()).foregroundColor(.white)
      countdown(i)
      Spacer(minLength: 0)
      Text(timeFmt.string(from: entry.times[i])).font(.caption).foregroundColor(.white.opacity(0.7))
    }
    .frame(maxWidth: .infinity, alignment: .leading)
  }

  private func medium(_ i: Int) -> some View {
    let next = i % 5, day = i - next
    return VStack(spacing: 10) {
      HStack(spacing: 6) {
        Text(names[next]).font(.headline.bold()).foregroundColor(.white)
        Text("بعد").font(.caption).foregroundColor(.white.opacity(0.7))
        countdown(i).fixedSize()
        Spacer(minLength: 0)
      }
      HStack(spacing: 4) {
        ForEach(0..<5, id: \.self) { p in
          let on = p == next
          VStack(spacing: 2) {
            Text(names[p]).font(.caption2).foregroundColor(on ? teal : .white.opacity(0.7))
            Text(timeFmt.string(from: entry.times[day + p]))
              .font(.caption.bold()).minimumScaleFactor(0.7).lineLimit(1)
              .foregroundColor(on ? teal : .white)
          }
          .frame(maxWidth: .infinity)
          .padding(.vertical, 6)
          .background(RoundedRectangle(cornerRadius: 12).fill(on ? Color.white : Color.clear))
        }
      }
    }
  }
}

extension View {
  @ViewBuilder func widgetBackground<B: View>(_ b: B) -> some View {
    if #available(iOS 17.0, *) {
      containerBackground(for: .widget) { b }
    } else {
      padding().background(b)
    }
  }
}

@main
struct PrayerWidget: Widget {
  var body: some WidgetConfiguration {
    StaticConfiguration(kind: "PrayerWidget", provider: Provider()) { entry in
      PrayerWidgetView(entry: entry)
    }
    .configurationDisplayName("مواقيت الصلاة")
    .description("الصلاة القادمة والعد التنازلي لها")
    .supportedFamilies([.systemSmall, .systemMedium])
  }
}
