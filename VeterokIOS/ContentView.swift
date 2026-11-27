import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    @State private var checkedIn = false

    private let ink = Color(red: 0.118, green: 0.204, blue: 0.204)
    private let mutedInk = Color(red: 0.435, green: 0.506, blue: 0.490)
    private let cream = Color(red: 1.0, green: 0.976, blue: 0.953)
    private let teal = Color(red: 0.157, green: 0.400, blue: 0.369)

    private let inspirations = [
        Inspiration(title: "窗边的十分钟", subtitle: "给自己一段留白", color: Color(red: 0.898, green: 0.835, blue: 0.741)),
        Inspiration(title: "散步去看海", subtitle: "把心交给远方", color: Color(red: 0.788, green: 0.882, blue: 0.875)),
        Inspiration(title: "一杯热茶", subtitle: "慢下来就很好", color: Color(red: 0.941, green: 0.816, blue: 0.753))
    ]

    private let tabs: [(title: String, icon: String)] = [
        ("首页", "house"),
        ("发现", "safari"),
        ("收藏", "bookmark"),
        ("我的", "person")
    ]

    var body: some View {
        ZStack {
            cream.ignoresSafeArea()
            VStack(spacing: 0) {
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 0) {
                        header
                        greeting
                            .padding(.top, 28)
                        dailyBreath
                            .padding(.top, 20)
                        sectionTitle(title: "今日灵感", action: "查看全部")
                            .padding(.top, 28)
                        inspirationRow
                            .padding(.top, 12)
                        sectionTitle(title: "我的 VETEROK", action: "管理")
                            .padding(.top, 28)
                        appBadge
                            .padding(.top, 12)
                    }
                    .padding(.horizontal, 22)
                    .padding(.top, 22)
                    .padding(.bottom, 24)
                }
                bottomBar
            }
        }
        .preferredColorScheme(.light)
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("VETEROK")
                    .font(.system(size: 14, weight: .bold, design: .rounded))
                    .tracking(2)
                    .foregroundStyle(teal)
                Text("轻轻生活，慢慢发光")
                    .font(.system(size: 13, weight: .regular, design: .rounded))
                    .foregroundStyle(ink)
            }
            Spacer()
            Text("林")
                .font(.system(size: 16, weight: .bold, design: .rounded))
                .foregroundStyle(.white)
                .frame(width: 42, height: 42)
                .background(Color(red: 0.894, green: 0.706, blue: 0.482), in: Circle())
        }
    }

    private var greeting: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("早上好，朋友")
                .font(.system(size: 14, weight: .regular, design: .rounded))
                .foregroundStyle(mutedInk)
            Text("给今天留一点风")
                .font(.system(size: 30, weight: .bold, design: .rounded))
                .foregroundStyle(ink)
        }
    }

    private var dailyBreath: some View {
        ZStack(alignment: .topTrailing) {
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(LinearGradient(colors: [teal, Color(red: 0.310, green: 0.576, blue: 0.506)], startPoint: .leading, endPoint: .trailing))
            VStack(alignment: .leading, spacing: 0) {
                Text("DAILY BREATH")
                    .font(.system(size: 11, weight: .bold, design: .rounded))
                    .tracking(1.8)
                    .foregroundStyle(Color(red: 0.725, green: 0.871, blue: 0.820))
                Text("今天也可以只做好一件小事。")
                    .font(.system(size: 21, weight: .semibold, design: .rounded))
                    .foregroundStyle(.white)
                    .padding(.top, 8)
                Text("记录当下的心情，让微风替你收藏。")
                    .font(.system(size: 13, weight: .regular, design: .rounded))
                    .foregroundStyle(Color(red: 0.851, green: 0.933, blue: 0.902))
                    .padding(.top, 7)
                Button {
                    checkedIn = true
                } label: {
                    Text(checkedIn ? "已完成今日记录 ✓" : "记录此刻")
                        .font(.system(size: 15, weight: .bold, design: .rounded))
                        .foregroundStyle(teal)
                        .padding(.horizontal, 18)
                        .frame(height: 42)
                        .background(.white, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
                }
                .buttonStyle(.plain)
                .padding(.top, 16)
            }
            .padding(22)
            Text("✦")
                .font(.system(size: 40, weight: .regular, design: .rounded))
                .foregroundStyle(Color(red: 0.725, green: 0.871, blue: 0.820))
                .padding(.top, 12)
                .padding(.trailing, 20)
        }
        .frame(maxWidth: .infinity)
        .frame(minHeight: 190)
    }

    private var inspirationRow: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(inspirations) { item in
                    VStack(alignment: .leading, spacing: 0) {
                        Text("✺")
                            .font(.system(size: 26, weight: .regular, design: .rounded))
                            .foregroundStyle(.white.opacity(0.85))
                        Spacer()
                        Text(item.title)
                            .font(.system(size: 16, weight: .bold, design: .rounded))
                            .foregroundStyle(ink)
                        Text(item.subtitle)
                            .font(.system(size: 12, weight: .regular, design: .rounded))
                            .foregroundStyle(ink.opacity(0.65))
                            .padding(.top, 4)
                    }
                    .padding(16)
                    .frame(width: 168, height: 160, alignment: .topLeading)
                    .background(item.color, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
                }
            }
        }
    }

    private func sectionTitle(title: String, action: String) -> some View {
        HStack {
            Text(title)
                .font(.system(size: 20, weight: .bold, design: .rounded))
                .foregroundStyle(ink)
            Spacer()
            Text(action)
                .font(.system(size: 12, weight: .semibold, design: .rounded))
                .foregroundStyle(teal)
        }
    }

    private var appBadge: some View {
        HStack(spacing: 14) {
            Image("apple")
                .resizable()
                .scaledToFill()
                .frame(width: 104, height: 70)
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
            VStack(alignment: .leading, spacing: 3) {
                Text("VETEROK 伴手礼")
                    .font(.system(size: 15, weight: .bold, design: .rounded))
                    .foregroundStyle(ink)
                Text("把今天的好心情保存下来")
                    .font(.system(size: 12, weight: .regular, design: .rounded))
                    .foregroundStyle(mutedInk)
            }
            Spacer()
            Image(systemName: "bookmark")
                .font(.system(size: 20, weight: .regular))
                .foregroundStyle(teal)
        }
        .padding(14)
        .background(.white, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
    }

    private var bottomBar: some View {
        HStack {
            ForEach(Array(tabs.enumerated()), id: \.offset) { index, tab in
                Button {
                    selectedTab = index
                } label: {
                    VStack(spacing: 3) {
                        Image(systemName: tab.icon)
                            .font(.system(size: 22, weight: .regular))
                        Text(tab.title)
                            .font(.system(size: 11, weight: .regular, design: .rounded))
                    }
                    .foregroundStyle(selectedTab == index ? teal : mutedInk.opacity(0.65))
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.top, 10)
        .padding(.bottom, 8)
        .background(.white)
    }
}

private struct Inspiration: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let color: Color
}

#Preview {
    ContentView()
}
