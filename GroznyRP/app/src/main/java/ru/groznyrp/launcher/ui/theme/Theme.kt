package ru.groznyrp.launcher.ui.theme

import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.darkColorScheme
import androidx.compose.runtime.Composable

private val GroznyDarkScheme = darkColorScheme(
    primary = GroznyGold,
    onPrimary = GroznyBlack,
    primaryContainer = GroznyGoldDark,
    onPrimaryContainer = GroznyWhite,

    secondary = GroznyGoldLight,
    onSecondary = GroznyBlack,
    secondaryContainer = GroznyDarkElevated,
    onSecondaryContainer = GroznyGoldLight,

    tertiary = GroznyGold,
    onTertiary = GroznyBlack,

    background = GroznyBlack,
    onBackground = GroznyWhite,

    surface = GroznyDark,
    onSurface = GroznyWhite,
    surfaceVariant = GroznyDarkElevated,
    onSurfaceVariant = GroznyGray,

    outline = GroznyGold,
    outlineVariant = GroznySurface,

    error = GroznyError,
    onError = GroznyBlack
)

@Composable
fun GroznyRPTheme(content: @Composable () -> Unit) {
    MaterialTheme(
        colorScheme = GroznyDarkScheme,
        typography = GroznyTypography,
        content = content
    )
}
