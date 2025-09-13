import QtQuick 2.12

QtObject {
    id: theme
    
    // Modern color palette for college students (18-25)
    readonly property color primaryBlue: "#2196F3"
    readonly property color primaryBlueDark: "#1976D2"
    readonly property color primaryBlueLight: "#BBDEFB"
    readonly property color accentOrange: "#FF9800"
    readonly property color accentGreen: "#4CAF50"
    readonly property color accentPurple: "#9C27B0"
    readonly property color accentTeal: "#009688"
    
    // Neutral colors
    readonly property color white: "#FFFFFF"
    readonly property color lightGray: "#F5F5F5"
    readonly property color mediumGray: "#E0E0E0"
    readonly property color darkGray: "#757575"
    readonly property color charcoal: "#424242"
    readonly property color black: "#212121"
    
    // Status colors
    readonly property color success: "#4CAF50"
    readonly property color warning: "#FF9800"
    readonly property color error: "#F44336"
    readonly property color info: "#2196F3"
    
    // Background colors
    readonly property color backgroundLight: "#FAFAFA"
    readonly property color backgroundDark: "#121212"
    readonly property color surfaceLight: "#FFFFFF"
    readonly property color surfaceDark: "#1E1E1E"
    
    // Text colors
    readonly property color textPrimary: "#212121"
    readonly property color textSecondary: "#757575"
    readonly property color textDisabled: "#BDBDBD"
    readonly property color textOnPrimary: "#FFFFFF"
    
    // Typography
    readonly property int fontSizeH1: 28
    readonly property int fontSizeH2: 24
    readonly property int fontSizeH3: 20
    readonly property int fontSizeH4: 18
    readonly property int fontSizeBody: 16
    readonly property int fontSizeCaption: 14
    readonly property int fontSizeSmall: 12
    
    readonly property string fontFamily: "Ubuntu, -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif"
    readonly property string fontFamilyMono: "'Ubuntu Mono', 'Courier New', monospace"
    
    // Spacing system
    readonly property int spacingXs: 4
    readonly property int spacingSm: 8
    readonly property int spacingMd: 16
    readonly property int spacingLg: 24
    readonly property int spacingXl: 32
    readonly property int spacingXxl: 48
    
    // Border radius
    readonly property int radiusSm: 4
    readonly property int radiusMd: 8
    readonly property int radiusLg: 12
    readonly property int radiusXl: 16
    readonly property int radiusRound: 50
    
    // Animation durations
    readonly property int animationFast: 150
    readonly property int animationNormal: 300
    readonly property int animationSlow: 500
    
    // Easing curves
    readonly property var easeInOut: Easing.InOutQuad
    readonly property var easeOut: Easing.OutCubic
    readonly property var easeIn: Easing.InCubic
    
    // Course category colors
    function getCategoryColor(category) {
        switch(category.toLowerCase()) {
            case "computer science":
            case "programming":
            case "technology":
                return accentTeal
            case "mathematics":
            case "science":
                return primaryBlue
            case "business":
            case "professional":
                return accentOrange
            case "arts":
            case "design":
                return accentPurple
            case "languages":
                return accentGreen
            default:
                return primaryBlue
        }
    }
}