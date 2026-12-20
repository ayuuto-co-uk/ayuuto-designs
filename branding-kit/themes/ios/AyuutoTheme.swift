import SwiftUI
import UIKit

enum AyuutoTheme {
    private static func dynamic(light: UIColor, dark: UIColor) -> Color {
        Color(UIColor { traits in
            traits.userInterfaceStyle == .dark ? dark : light
        })
    }

    // Official Somali Flag Anchor Colours
    static let somaliBlue = Color(red: 0x41/255, green: 0x8F/255, blue: 0xDE/255) // #418FDE
    static let pureWhite  = Color.white                                           // #FFFFFF

    // Adaptive Semantic Tokens
    static let primaryText = dynamic(
        light: UIColor(red: 0x1B/255, green: 0x5E/255, blue: 0xA8/255, alpha: 1), // #1B5EA8
        dark:  UIColor(red: 0x73/255, green: 0xB3/255, blue: 0xF2/255, alpha: 1)  // #73B3F2
    )
    static let primaryContainer = dynamic(
        light: UIColor(red: 0xEB/255, green: 0xF4/255, blue: 0xFD/255, alpha: 1), // #EBF4FD
        dark:  UIColor(red: 0x13/255, green: 0x34/255, blue: 0x58/255, alpha: 1)  // #133458
    )
    static let background = dynamic(
        light: UIColor(red: 1.00, green: 1.00, blue: 1.00, alpha: 1),             // #FFFFFF
        dark:  UIColor(red: 0x0B/255, green: 0x16/255, blue: 0x22/255, alpha: 1)  // #0B1622
    )
    static let surface = dynamic(
        light: UIColor(red: 0xF5/255, green: 0xF9/255, blue: 0xFE/255, alpha: 1), // #F5F9FE
        dark:  UIColor(red: 0x12/255, green: 0x22/255, blue: 0x34/255, alpha: 1)  // #122234
    )
    static let surfaceElevated = dynamic(
        light: UIColor(red: 0xE8/255, green: 0xF1/255, blue: 0xFC/255, alpha: 1), // #E8F1FC
        dark:  UIColor(red: 0x1A/255, green: 0x2F/255, blue: 0x46/255, alpha: 1)  // #1A2F46
    )
    static let textPrimary = dynamic(
        light: UIColor(red: 0x0B/255, green: 0x1F/255, blue: 0x3A/255, alpha: 1), // #0B1F3A
        dark:  UIColor.white                                                      // #FFFFFF
    )
    static let textSecondary = dynamic(
        light: UIColor(red: 0x4A/255, green: 0x63/255, blue: 0x82/255, alpha: 1), // #4A6382
        dark:  UIColor(red: 0xA7/255, green: 0xC0/255, blue: 0xDC/255, alpha: 1)  // #A7C0DC
    )
    static let border = dynamic(
        light: UIColor(red: 0xD4/255, green: 0xE4/255, blue: 0xF7/255, alpha: 1), // #D4E4F7
        dark:  UIColor(red: 0x24/255, green: 0x3B/255, blue: 0x55/255, alpha: 1)  // #243B55
    )

    // Space Grotesk Typography Helpers (bundle SpaceGrotesk TTFs in Info.plist -> UIAppFonts)
    static func heading(_ size: CGFloat = 28) -> Font {
        .custom("SpaceGrotesk-Bold", size: size)
    }
    static func subheading(_ size: CGFloat = 18) -> Font {
        .custom("SpaceGrotesk-Medium", size: size)
    }
    static func body(_ size: CGFloat = 16) -> Font {
        .custom("SpaceGrotesk-Regular", size: size)
    }
}
