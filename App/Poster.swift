import SwiftUI

struct Poster: View {
    let style: Screening.Artwork

    var body: some View {
        ZStack {
            switch style {
            case .lighthouse:
                Color(red: 0.93, green: 0.38, blue: 0.25)
                Circle().fill(Color.yellow.opacity(0.8)).frame(width: 49).offset(x: 15, y: -22)
                Rectangle().fill(Color.white).frame(width: 11, height: 51).offset(x: -11, y: 8)
                Rectangle().fill(Color.black).frame(width: 17, height: 7).offset(x: -11, y: -19)
                sea
            case .orchard:
                Color(red: 0.98, green: 0.82, blue: 0.47)
                Ellipse().fill(Color(red: 0.15, green: 0.34, blue: 0.18))
                    .frame(width: 26, height: 13).rotationEffect(.degrees(-26)).offset(x: 12, y: -26)
                pear
            case .midnight:
                Color(red: 0.15, green: 0.1, blue: 0.32)
                Circle().fill(Color.pink).frame(width: 41).offset(x: 7, y: -10)
                skyline
            case .mountain:
                Color(red: 0.6, green: 0.83, blue: 0.84)
                Circle().fill(Color.white).frame(width: 30).offset(x: -11, y: -21)
                Rectangle().fill(Color.teal).frame(width: 63, height: 63)
                    .rotationEffect(.degrees(45)).offset(x: 16, y: 27)
                Rectangle().fill(Color.indigo).frame(width: 55, height: 55)
                    .rotationEffect(.degrees(45)).offset(x: -16, y: 44)
            }
        }
        .frame(width: 72, height: 98)
        .clipShape(RoundedRectangle(cornerRadius: 9, style: .continuous))
        .accessibilityHidden(true)
    }

    private var sea: some View {
        ZStack {
            Rectangle().fill(Color.indigo).frame(width: 96, height: 40)
                .rotationEffect(.degrees(-14)).offset(y: 44)
            Rectangle().fill(Color.black.opacity(0.7)).frame(width: 98, height: 28)
                .rotationEffect(.degrees(12)).offset(y: 43)
        }
    }

    private var pear: some View {
        ZStack {
            Circle().frame(width: 47).offset(y: 15)
            Ellipse().frame(width: 30, height: 45)
        }
        .foregroundColor(Color(red: 0.42, green: 0.56, blue: 0.15))
    }

    private var skyline: some View {
        HStack(alignment: .bottom, spacing: 3) {
            ForEach([31, 49, 19, 27, 42], id: \.self) { height in
                Rectangle().frame(width: 13, height: CGFloat(height))
            }
        }
        .foregroundColor(.black)
        .offset(y: 26)
    }
}
