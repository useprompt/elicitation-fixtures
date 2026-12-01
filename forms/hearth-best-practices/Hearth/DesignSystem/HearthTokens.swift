import SwiftUI

enum HearthTokens {
    static let background = Color("HearthBackground")
    static let backgroundLift = Color("HearthBackgroundLift")
    static let surface = Color("HearthSurface")
    static let stroke = Color("HearthStroke")
    static let textPrimary = Color("HearthTextPrimary")
    static let textSecondary = Color("HearthTextSecondary")
    static let accent = Color("HearthAccent")
    static let onAccent = Color("HearthOnAccent")
    static let accentSoft = Color("HearthAccentSoft")
    static let herb = Color("HearthHerb")
    static let danger = Color("HearthDanger")
    static let dangerSoft = Color("HearthDangerSoft")

    static let display = Font.system(size: 40, weight: .bold, design: .serif)
    static let title = Font.system(size: 26, weight: .semibold, design: .serif)
    static let section = Font.system(size: 13, weight: .semibold, design: .default)
    static let body = Font.system(size: 16, weight: .regular, design: .default)
    static let bodyStrong = Font.system(size: 16, weight: .semibold, design: .default)
    static let caption = Font.system(size: 13, weight: .medium, design: .default)
    static let button = Font.system(size: 16, weight: .semibold, design: .default)

    static let spaceXS: CGFloat = 4
    static let spaceSM: CGFloat = 8
    static let separation: CGFloat = 12
    static let spaceMD: CGFloat = 16
    static let spaceLG: CGFloat = 24
    static let spaceXL: CGFloat = 32

    static let corner: CGFloat = 18
    static let cornerSmall: CGFloat = 10
    static let rule: CGFloat = 2
    static let avatar: CGFloat = 72
    static let thumb: CGFloat = 56
}
