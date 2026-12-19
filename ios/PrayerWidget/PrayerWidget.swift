import SwiftUI
import WidgetKit

// Five prayers, the next one highlighted, live countdown.
// Data comes from Dart (PrayerWidget.push): epoch seconds, 5 per day.

private let group = "group.com.alhads.tarikalquran"

/// UI labels in the app's language, saved by Dart (PrayerWidget.push).
/// Arabic until the app has run once with this version.
private struct Labels {
  let defaults = UserDefaults(suiteName: group)
  private func read(_ k: String, _ ar: String) -> String { defaults?.string(forKey: k) ?? ar }
  var lang: String { read("widget_lang", "ar") }
  var names: [String] {
    read("widget_names", "الفجر,الظهر,العصر,المغرب,العشاء").components(separatedBy: ",")
  }
  var next: String { read("widget_next", "الصلاة القادمة") }
  var after: String { read("widget_in", "بعد") }
  var open: String { read("widget_open", "افتح التطبيق لتحديث المواقيت") }
}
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

private func timeFmt(_ lang: String) -> DateFormatter {
  let f = DateFormatter()
  f.locale = Locale(identifier: lang)
  f.timeStyle = .short
  return f
}

/// Widget gallery text follows the device language (the app isn't running).
private func galleryText() -> (String, String) {
  switch Locale.preferredLanguages.first?.prefix(2) {
  case "ar": return ("مواقيت الصلاة", "الصلاة القادمة والعد التنازلي لها")
  case "id": return ("Jadwal Salat", "Salat berikutnya dan hitung mundurnya")
  case "ms": return ("Waktu Solat", "Solat seterusnya dan kiraan detiknya")
  default: return ("Prayer Times", "The next prayer with a countdown")
  }
}

struct PrayerWidgetView: View {
  @Environment(\.widgetFamily) var family
  let entry: PrayerEntry
  private let l = Labels()
  private var names: [String] { l.names }
  private var fmt: DateFormatter { timeFmt(l.lang) }

  var body: some View {
    if #available(iOSApplicationExtension 16.0, *), family.isAccessory {
      lock  // lock screen: the system draws the background
        .environment(\.layoutDirection, l.lang == "ar" ? .rightToLeft : .leftToRight)
    } else {
      home
    }
  }

  @available(iOSApplicationExtension 16.0, *)
  @ViewBuilder private var lock: some View {
    if let i = entry.nextIndex {
      switch family {
      case .accessoryInline:
        Text("\(names[i % 5]) \(fmt.string(from: entry.times[i]))")
          .lockBackground(Color.clear)
      case .accessoryCircular:
        VStack(spacing: 0) {
          Image(systemName: "moon.stars.fill").font(.caption2)
          Text(names[i % 5]).font(.caption2.bold()).minimumScaleFactor(0.6).lineLimit(1)
          Text(fmt.string(from: entry.times[i])).font(.caption2).minimumScaleFactor(0.6).lineLimit(1)
        }
        .lockBackground(AccessoryWidgetBackground())
      default:
        VStack(alignment: .leading, spacing: 1) {
          Text(l.next).font(.caption2).opacity(0.7)
          Text("\(names[i % 5]) · \(fmt.string(from: entry.times[i]))").font(.headline).lineLimit(1)
          Text(entry.times[i], style: .timer).font(.body.monospacedDigit())
            .environment(\.layoutDirection, .leftToRight)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .lockBackground(Color.clear)
      }
    } else {
      Text(l.open).font(.caption2).lockBackground(Color.clear)
    }
  }

  private var home: some View {
    Group {
      if let i = entry.nextIndex {
        if family == .systemSmall { small(i) } else { medium(i) }
      } else {
        Text(l.open)
          .font(.footnote.bold()).foregroundColor(.white).multilineTextAlignment(.center)
      }
    }
    .environment(\.layoutDirection, l.lang == "ar" ? .rightToLeft : .leftToRight)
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
      Text(l.next).font(.caption2).foregroundColor(.white.opacity(0.7))
      Text(names[i % 5]).font(.title2.bold()).foregroundColor(.white)
      countdown(i)
      Spacer(minLength: 0)
      Text(fmt.string(from: entry.times[i])).font(.caption).foregroundColor(.white.opacity(0.7))
    }
    .frame(maxWidth: .infinity, alignment: .leading)
  }

  private func medium(_ i: Int) -> some View {
    let next = i % 5, day = i - next
    return VStack(spacing: 10) {
      HStack(spacing: 6) {
        Text(names[next]).font(.headline.bold()).foregroundColor(.white)
        Text(l.after).font(.caption).foregroundColor(.white.opacity(0.7))
        countdown(i).fixedSize()
        Spacer(minLength: 0)
      }
      HStack(spacing: 4) {
        ForEach(0..<5, id: \.self) { p in
          let on = p == next
          VStack(spacing: 2) {
            Text(names[p]).font(.caption2).foregroundColor(on ? teal : .white.opacity(0.7))
            Text(fmt.string(from: entry.times[day + p]))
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

extension WidgetFamily {
  var isAccessory: Bool {
    if #available(iOSApplicationExtension 16.0, *) {
      return self == .accessoryInline || self == .accessoryCircular || self == .accessoryRectangular
    }
    return false
  }
}

extension View {
  /// Lock screen: no padding on iOS 16, the system already insets it.
  @ViewBuilder func lockBackground<B: View>(_ b: B) -> some View {
    if #available(iOS 17.0, *) {
      containerBackground(for: .widget) { b }
    } else {
      background(b)
    }
  }

  @ViewBuilder func widgetBackground<B: View>(_ b: B) -> some View {
    if #available(iOS 17.0, *) {
      containerBackground(for: .widget) { b }
    } else {
      padding().background(b)
    }
  }
}

@main
struct Widgets: WidgetBundle {
  var body: some Widget {
    PrayerWidget()
    DailyWidget()
  }
}

struct PrayerWidget: Widget {
  var body: some WidgetConfiguration {
    StaticConfiguration(kind: "PrayerWidget", provider: Provider()) { entry in
      PrayerWidgetView(entry: entry)
    }
    .configurationDisplayName(galleryText().0)
    .description(galleryText().1)
    .supportedFamilies(families)
  }

  private var families: [WidgetFamily] {
    if #available(iOSApplicationExtension 16.0, *) {
      return [.systemSmall, .systemMedium, .accessoryRectangular, .accessoryCircular, .accessoryInline]
    }
    return [.systemSmall, .systemMedium]
  }
}

// MARK: - Ayah of the day

/// Written by DailyWidget (lib/features/daily/daily_widget.dart): a week of
/// ayahs keyed by local date, plus today's khatma portion.
private struct DailyData: Decodable {
  struct Day: Decodable { let d: String; let text: String; let ref: String }
  let title: String
  let open: String
  let rtl: Bool
  let wird: String?
  let days: [Day]

  static func load() -> DailyData? {
    guard let raw = UserDefaults(suiteName: group)?.string(forKey: "daily_widget"),
          let data = raw.data(using: .utf8) else { return nil }
    return try? JSONDecoder().decode(DailyData.self, from: data)
  }
}

private func dayKey(_ d: Date) -> String {
  let f = DateFormatter()
  f.locale = Locale(identifier: "en_US_POSIX")
  f.dateFormat = "yyyy-MM-dd"
  return f.string(from: d)
}

struct DailyEntry: TimelineEntry {
  let date: Date
  fileprivate let data: DailyData?
}

struct DailyProvider: TimelineProvider {
  func placeholder(in context: Context) -> DailyEntry { DailyEntry(date: Date(), data: nil) }

  func getSnapshot(in context: Context, completion: @escaping (DailyEntry) -> Void) {
    completion(DailyEntry(date: Date(), data: DailyData.load()))
  }

  func getTimeline(in context: Context, completion: @escaping (Timeline<DailyEntry>) -> Void) {
    let data = DailyData.load()
    let cal = Calendar.current
    let today = cal.startOfDay(for: Date())
    // one entry per day the payload covers, each starting at midnight
    let entries = [DailyEntry(date: Date(), data: data)] + (1..<7).compactMap { n in
      cal.date(byAdding: .day, value: n, to: today).map { DailyEntry(date: $0, data: data) }
    }
    completion(Timeline(entries: entries, policy: .atEnd))
  }
}

struct DailyWidgetView: View {
  let entry: DailyEntry

  var body: some View {
    let data = entry.data
    let rtl = data?.rtl ?? true
    let day = data?.days.first { $0.d == dayKey(entry.date) }
    VStack(alignment: .leading, spacing: 6) {
      Text(data?.title ?? "آية اليوم").font(.caption.bold()).foregroundColor(Color(red: 1, green: 0.84, blue: 0.31))
      if let day = day {
        Text(day.text)
          .font(.system(size: 17)).foregroundColor(.white)
          // Arabic always sits right: that is "leading" only in an RTL layout
          .multilineTextAlignment(rtl ? .leading : .trailing).minimumScaleFactor(0.6)
          .frame(maxWidth: .infinity, alignment: rtl ? .leading : .trailing)
        Spacer(minLength: 0)
        Text(day.ref).font(.caption).foregroundColor(.white.opacity(0.7))
      } else {
        Spacer(minLength: 0)
        Text(data?.open ?? "افتح التطبيق").font(.footnote.bold()).foregroundColor(.white)
        Spacer(minLength: 0)
      }
      if let wird = data?.wird {
        Text(wird).font(.caption.bold()).foregroundColor(.white)
          .padding(.horizontal, 10).padding(.vertical, 4)
          .background(Capsule().fill(Color.white.opacity(0.18)))
      }
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    .environment(\.layoutDirection, rtl ? .rightToLeft : .leftToRight)
    .widgetBackground(LinearGradient(
      colors: [Color(red: 0, green: 0.30, blue: 0.25), Color(red: 0, green: 0.47, blue: 0.42)],
      startPoint: .topLeading, endPoint: .bottomTrailing))
  }
}

struct DailyWidget: Widget {
  var body: some WidgetConfiguration {
    let ar = Locale.preferredLanguages.first?.hasPrefix("ar") ?? false
    return StaticConfiguration(kind: "DailyWidget", provider: DailyProvider()) { entry in
      DailyWidgetView(entry: entry)
    }
    .configurationDisplayName(ar ? "آية اليوم" : "Ayah of the Day")
    .description(ar ? "آية اليوم وورد ختمتك" : "Today's ayah and your khatma portion")
    .supportedFamilies([.systemMedium, .systemLarge])
  }
}
