package com.ayuuto.app.ui.theme

import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.Font
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.sp
import com.ayuuto.app.R

val SomaliSkyBlue = Color(0xFF418FDE)
val PureWhite     = Color(0xFFFFFFFF)

private val LightColors = lightColorScheme(
    primary            = SomaliSkyBlue,
    onPrimary          = PureWhite,
    primaryContainer   = Color(0xFFEBF4FD),
    onPrimaryContainer = Color(0xFF0B2545),
    secondary          = Color(0xFF1B5EA8),
    onSecondary        = PureWhite,
    background         = PureWhite,
    onBackground       = Color(0xFF0B1F3A),
    surface            = Color(0xFFF5F9FE),
    onSurface          = Color(0xFF0B1F3A),
    surfaceVariant     = Color(0xFFE8F1FC),
    onSurfaceVariant   = Color(0xFF4A6382),
    outline            = Color(0xFFD4E4F7),
    error              = Color(0xFFDC2626),
)

private val DarkColors = darkColorScheme(
    primary            = SomaliSkyBlue,
    onPrimary          = PureWhite,
    primaryContainer   = Color(0xFF133458),
    onPrimaryContainer = Color(0xFFD6E9FC),
    secondary          = Color(0xFF73B3F2),
    onSecondary        = Color(0xFF0B1622),
    background         = Color(0xFF0B1622),
    onBackground       = PureWhite,
    surface            = Color(0xFF122234),
    onSurface          = PureWhite,
    surfaceVariant     = Color(0xFF1A2F46),
    onSurfaceVariant   = Color(0xFFA7C0DC),
    outline            = Color(0xFF243B55),
    error              = Color(0xFFF87171),
)

val SpaceGrotesk = FontFamily(
    Font(R.font.space_grotesk_regular, FontWeight.Normal),
    Font(R.font.space_grotesk_medium,  FontWeight.Medium),
    Font(R.font.space_grotesk_bold,    FontWeight.Bold),
)

val AyuutoTypography = Typography(
    headlineLarge = TextStyle(fontFamily = SpaceGrotesk, fontWeight = FontWeight.Bold, fontSize = 32.sp, letterSpacing = (-0.8).sp),
    titleMedium   = TextStyle(fontFamily = SpaceGrotesk, fontWeight = FontWeight.Medium, fontSize = 18.sp),
    bodyLarge     = TextStyle(fontFamily = SpaceGrotesk, fontWeight = FontWeight.Normal, fontSize = 16.sp),
    labelLarge    = TextStyle(fontFamily = SpaceGrotesk, fontWeight = FontWeight.Bold, fontSize = 14.sp),
)

@Composable
fun AyuutoTheme(
    darkTheme: Boolean = isSystemInDarkTheme(),
    content: @Composable () -> Unit
) {
    MaterialTheme(
        colorScheme = if (darkTheme) DarkColors else LightColors,
        typography  = AyuutoTypography,
        content     = content
    )
}
