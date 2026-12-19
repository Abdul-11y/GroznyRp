#!/usr/bin/env bash
# ============================================================
# GROZNY RP — Android Launcher (Этап 1: структура проекта)
# ============================================================
set -e

ROOT="GroznyRP"
echo "▶ Создаю проект в ./$ROOT ..."
mkdir -p "$ROOT"

# ─── FILE: GroznyRP/settings.gradle.kts ─────────────────────
mkdir -p "$ROOT"
cat > "$ROOT/settings.gradle.kts" << 'EOF'
pluginManagement {
    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}

dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS)
    repositories {
        google()
        mavenCentral()
    }
}

rootProject.name = "GroznyRP"
include(":app")
EOF

# ─── FILE: GroznyRP/build.gradle.kts ────────────────────────
cat > "$ROOT/build.gradle.kts" << 'EOF'
plugins {
    alias(libs.plugins.android.application) apply false
    alias(libs.plugins.kotlin.android) apply false
}
EOF

# ─── FILE: GroznyRP/gradle.properties ───────────────────────
cat > "$ROOT/gradle.properties" << 'EOF'
org.gradle.jvmargs=-Xmx2048m -Dfile.encoding=UTF-8
org.gradle.parallel=true
org.gradle.caching=true

android.useAndroidX=true
android.nonTransitiveRClass=true
android.defaults.buildfeatures.buildconfig=true

kotlin.code.style=official
EOF

# ─── FILE: GroznyRP/.gitignore ──────────────────────────────
cat > "$ROOT/.gitignore" << 'EOF'
*.iml
.gradle/
/local.properties
/.idea/
.DS_Store
build/
/captures
.externalNativeBuild
.cxx
*.apk
*.aab
*.keystore
*.jks
EOF

# ─── FILE: GroznyRP/README.md ───────────────────────────────
cat > "$ROOT/README.md" << 'EOF'
# GROZNY RP — Android Launcher

Мобильный лаунчер для RP-проекта **GROZNY RP**.
Стек: Kotlin + Jetpack Compose + Material 3.

## Сборка в облаке (GitHub Actions)

1. Загрузите проект в репозиторий GitHub.
2. Откройте вкладку **Actions** → workflow **Build GROZNY RP Launcher**.
3. Дождитесь окончания сборки.
4. Скачайте артефакт `groznyrp-launcher-debug` — внутри `app-debug.apk`.
5. Установите APK на телефон.

## Этапы разработки

- [x] Этап 1 — структура проекта
- [ ] Этап 2 — главный экран
- [ ] Этап 3 — регистрация и авторизация
- [ ] Этап 4 — новости
- [ ] Этап 5 — настройки
- [ ] Этап 6 — система обновлений
- [ ] Этап 7 — подготовка к подключению Unity
EOF

# ─── FILE: GroznyRP/gradle/libs.versions.toml ───────────────
mkdir -p "$ROOT/gradle"
cat > "$ROOT/gradle/libs.versions.toml" << 'EOF'
[versions]
agp = "8.5.2"
kotlin = "1.9.24"
composeCompiler = "1.5.14"
coreKtx = "1.13.1"
lifecycle = "2.8.3"
activityCompose = "1.9.0"
composeBom = "2024.06.00"

[libraries]
androidx-core-ktx = { group = "androidx.core", name = "core-ktx", version.ref = "coreKtx" }
androidx-lifecycle-runtime-ktx = { group = "androidx.lifecycle", name = "lifecycle-runtime-ktx", version.ref = "lifecycle" }
androidx-lifecycle-viewmodel-compose = { group = "androidx.lifecycle", name = "lifecycle-viewmodel-compose", version.ref = "lifecycle" }
androidx-activity-compose = { group = "androidx.activity", name = "activity-compose", version.ref = "activityCompose" }

androidx-compose-bom = { group = "androidx.compose", name = "compose-bom", version.ref = "composeBom" }
androidx-ui = { group = "androidx.compose.ui", name = "ui" }
androidx-ui-graphics = { group = "androidx.compose.ui", name = "ui-graphics" }
androidx-ui-tooling = { group = "androidx.compose.ui", name = "ui-tooling" }
androidx-ui-tooling-preview = { group = "androidx.compose.ui", name = "ui-tooling-preview" }
androidx-material3 = { group = "androidx.compose.material3", name = "material3" }
androidx-material-icons-extended = { group = "androidx.compose.material", name = "material-icons-extended" }

[plugins]
android-application = { id = "com.android.application", version.ref = "agp" }
kotlin-android = { id = "org.jetbrains.kotlin.android", version.ref = "kotlin" }
EOF

# ─── FILE: GroznyRP/.github/workflows/build.yml ─────────────
mkdir -p "$ROOT/.github/workflows"
cat > "$ROOT/.github/workflows/build.yml" << 'EOF'
name: Build GROZNY RP Launcher

on:
  push:
    branches: [ main, master ]
  pull_request:
    branches: [ main, master ]
  workflow_dispatch:

jobs:
  build:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout
        uses: actions/checkout@v4

      - name: Set up JDK 17
        uses: actions/setup-java@v4
        with:
          distribution: temurin
          java-version: '17'

      - name: Setup Gradle 8.7
        uses: gradle/actions/setup-gradle@v4
        with:
          gradle-version: '8.7'

      - name: Build Debug APK
        run: gradle assembleDebug --stacktrace

      - name: Upload APK
        uses: actions/upload-artifact@v4
        with:
          name: groznyrp-launcher-debug
          path: app/build/outputs/apk/debug/*.apk
          if-no-files-found: error
EOF

# ─── FILE: GroznyRP/app/build.gradle.kts ────────────────────
mkdir -p "$ROOT/app"
cat > "$ROOT/app/build.gradle.kts" << 'EOF'
plugins {
    alias(libs.plugins.android.application)
    alias(libs.plugins.kotlin.android)
}

android {
    namespace = "ru.groznyrp.launcher"
    compileSdk = 34

    defaultConfig {
        applicationId = "ru.groznyrp.launcher"
        minSdk = 26
        targetSdk = 34
        versionCode = 1
        versionName = "0.1.0"
        resourceConfigurations += listOf("ru", "en")
    }

    buildTypes {
        debug {
            isMinifyEnabled = false
        }
        release {
            isMinifyEnabled = false
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = "17"
    }

    buildFeatures {
        compose = true
    }

    composeOptions {
        kotlinCompilerExtensionVersion = libs.versions.composeCompiler.get()
    }

    packaging {
        resources {
            excludes += "/META-INF/{AL2.0,LGPL2.1}"
        }
    }
}

dependencies {
    implementation(libs.androidx.core.ktx)
    implementation(libs.androidx.lifecycle.runtime.ktx)
    implementation(libs.androidx.lifecycle.viewmodel.compose)
    implementation(libs.androidx.activity.compose)

    implementation(platform(libs.androidx.compose.bom))
    implementation(libs.androidx.ui)
    implementation(libs.androidx.ui.graphics)
    implementation(libs.androidx.ui.tooling.preview)
    implementation(libs.androidx.material3)
    implementation(libs.androidx.material.icons.extended)

    debugImplementation(libs.androidx.ui.tooling)
}
EOF

# ─── FILE: GroznyRP/app/proguard-rules.pro ──────────────────
cat > "$ROOT/app/proguard-rules.pro" << 'EOF'
-keep class ru.groznyrp.launcher.** { *; }
-keepattributes *Annotation*
EOF

# ─── FILE: GroznyRP/app/src/main/AndroidManifest.xml ────────
mkdir -p "$ROOT/app/src/main"
cat > "$ROOT/app/src/main/AndroidManifest.xml" << 'EOF'
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android">

    <uses-permission android:name="android.permission.INTERNET" />
    <uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />

    <application
        android:allowBackup="true"
        android:dataExtractionRules="@xml/data_extraction_rules"
        android:fullBackupContent="@xml/backup_rules"
        android:icon="@mipmap/ic_launcher"
        android:label="@string/app_name"
        android:roundIcon="@mipmap/ic_launcher_round"
        android:supportsRtl="true"
        android:theme="@style/Theme.GroznyRP"
        android:usesCleartextTraffic="false">

        <activity
            android:name=".MainActivity"
            android:exported="true"
            android:theme="@style/Theme.GroznyRP">
            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
            </intent-filter>
        </activity>
    </application>
</manifest>
EOF

# ─── FILE: MainActivity.kt ──────────────────────────────────
mkdir -p "$ROOT/app/src/main/java/ru/groznyrp/launcher/ui/theme"
cat > "$ROOT/app/src/main/java/ru/groznyrp/launcher/MainActivity.kt" << 'EOF'
package ru.groznyrp.launcher

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import ru.groznyrp.launcher.ui.theme.GroznyGold
import ru.groznyrp.launcher.ui.theme.GroznyRPTheme

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContent {
            GroznyRPTheme {
                Surface(
                    modifier = Modifier
                        .fillMaxSize()
                        .background(MaterialTheme.colorScheme.background),
                    color = MaterialTheme.colorScheme.background
                ) {
                    PlaceholderScreen()
                }
            }
        }
    }
}

@Composable
private fun PlaceholderScreen() {
    Box(
        modifier = Modifier
            .fillMaxSize()
            .padding(24.dp),
        contentAlignment = Alignment.Center
    ) {
        Column(
            horizontalAlignment = Alignment.CenterHorizontally,
            verticalArrangement = Arrangement.Center
        ) {
            Text(
                text = "GROZNY",
                style = MaterialTheme.typography.displayLarge,
                color = GroznyGold,
                fontWeight = FontWeight.Black
            )
            Text(
                text = "RP",
                style = MaterialTheme.typography.displayMedium,
                color = MaterialTheme.colorScheme.onBackground,
                fontWeight = FontWeight.Black
            )

            Spacer(Modifier.height(24.dp))

            Text(
                text = "ЛАУНЧЕР · ЭТАП 1",
                style = MaterialTheme.typography.labelLarge,
                color = MaterialTheme.colorScheme.onSurfaceVariant,
                textAlign = TextAlign.Center
            )
        }
    }
}
EOF

# ─── FILE: ui/theme/Color.kt ────────────────────────────────
cat > "$ROOT/app/src/main/java/ru/groznyrp/launcher/ui/theme/Color.kt" << 'EOF'
package ru.groznyrp.launcher.ui.theme

import androidx.compose.ui.graphics.Color

// Основная палитра GROZNY RP
val GroznyBlack = Color(0xFF000000)
val GroznyDark = Color(0xFF121212)
val GroznyDarkElevated = Color(0xFF1E1E1E)
val GroznySurface = Color(0xFF262626)
val GroznyWhite = Color(0xFFFFFFFF)
val GroznyGray = Color(0xFFB0B0B0)
val GroznyGrayDim = Color(0xFF6E6E6E)

// Золотые акценты
val GroznyGold = Color(0xFFD4AF37)
val GroznyGoldLight = Color(0xFFF0D264)
val GroznyGoldDark = Color(0xFF8A6E1A)

// Служебные
val GroznyError = Color(0xFFCF6679)
val GroznySuccess = Color(0xFF4CAF50)
EOF

# ─── FILE: ui/theme/Type.kt ─────────────────────────────────
cat > "$ROOT/app/src/main/java/ru/groznyrp/launcher/ui/theme/Type.kt" << 'EOF'
package ru.groznyrp.launcher.ui.theme

import androidx.compose.material3.Typography
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.sp

val GroznyTypography = Typography(
    displayLarge = TextStyle(
        fontFamily = FontFamily.Default,
        fontWeight = FontWeight.Black,
        fontSize = 56.sp,
        lineHeight = 64.sp,
        letterSpacing = 6.sp
    ),
    displayMedium = TextStyle(
        fontFamily = FontFamily.Default,
        fontWeight = FontWeight.Black,
        fontSize = 40.sp,
        lineHeight = 48.sp,
        letterSpacing = 4.sp
    ),
    displaySmall = TextStyle(
        fontFamily = FontFamily.Default,
        fontWeight = FontWeight.Bold,
        fontSize = 28.sp,
        lineHeight = 34.sp,
        letterSpacing = 2.sp
    ),
    headlineMedium = TextStyle(
        fontFamily = FontFamily.Default,
        fontWeight = FontWeight.Bold,
        fontSize = 22.sp,
        lineHeight = 28.sp
    ),
    titleLarge = TextStyle(
        fontFamily = FontFamily.Default,
        fontWeight = FontWeight.Bold,
        fontSize = 20.sp,
        lineHeight = 26.sp
    ),
    titleMedium = TextStyle(
        fontFamily = FontFamily.Default,
        fontWeight = FontWeight.SemiBold,
        fontSize = 16.sp,
        lineHeight = 22.sp
    ),
    bodyLarge = TextStyle(
        fontFamily = FontFamily.Default,
        fontWeight = FontWeight.Normal,
        fontSize = 16.sp,
        lineHeight = 22.sp
    ),
    bodyMedium = TextStyle(
        fontFamily = FontFamily.Default,
        fontWeight = FontWeight.Normal,
        fontSize = 14.sp,
        lineHeight = 20.sp
    ),
    bodySmall = TextStyle(
        fontFamily = FontFamily.Default,
        fontWeight = FontWeight.Normal,
        fontSize = 12.sp,
        lineHeight = 16.sp
    ),
    labelLarge = TextStyle(
        fontFamily = FontFamily.Default,
        fontWeight = FontWeight.SemiBold,
        fontSize = 14.sp,
        letterSpacing = 1.5.sp
    ),
    labelMedium = TextStyle(
        fontFamily = FontFamily.Default,
        fontWeight = FontWeight.Medium,
        fontSize = 12.sp,
        letterSpacing = 1.sp
    )
)
EOF

# ─── FILE: ui/theme/Theme.kt ────────────────────────────────
cat > "$ROOT/app/src/main/java/ru/groznyrp/launcher/ui/theme/Theme.kt" << 'EOF'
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
EOF

# ─── FILE: res/values/strings.xml ───────────────────────────
mkdir -p "$ROOT/app/src/main/res/values"
cat > "$ROOT/app/src/main/res/values/strings.xml" << 'EOF'
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <string name="app_name">GROZNY RP</string>
</resources>
EOF

# ─── FILE: res/values/colors.xml ────────────────────────────
cat > "$ROOT/app/src/main/res/values/colors.xml" << 'EOF'
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <color name="grozny_black">#FF000000</color>
    <color name="grozny_dark">#FF121212</color>
    <color name="grozny_surface">#FF262626</color>
    <color name="grozny_white">#FFFFFFFF</color>
    <color name="grozny_gold">#FFD4AF37</color>
    <color name="grozny_gold_dark">#FF8A6E1A</color>
    <color name="ic_launcher_background">#FF000000</color>
</resources>
EOF

# ─── FILE: res/values/themes.xml ────────────────────────────
cat > "$ROOT/app/src/main/res/values/themes.xml" << 'EOF'
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <style name="Theme.GroznyRP" parent="android:Theme.Material.NoActionBar">
        <item name="android:windowBackground">@color/grozny_black</item>
        <item name="android:statusBarColor">@color/grozny_black</item>
        <item name="android:navigationBarColor">@color/grozny_black</item>
        <item name="android:windowLightStatusBar">false</item>
    </style>
</resources>
EOF

# ─── FILE: res/drawable/ic_launcher_foreground.xml ──────────
mkdir -p "$ROOT/app/src/main/res/drawable"
cat > "$ROOT/app/src/main/res/drawable/ic_launcher_foreground.xml" << 'EOF'
<?xml version="1.0" encoding="utf-8"?>
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp"
    android:height="108dp"
    android:viewportWidth="108"
    android:viewportHeight="108">

    <!-- Стилизованная буква "G" золотого цвета -->
    <path
        android:strokeColor="#FFD4AF37"
        android:strokeWidth="5"
        android:strokeLineCap="round"
        android:strokeLineJoin="round"
        android:fillColor="#00000000"
        android:pathData="M74,36 L36,36 L36,72 L74,72 L74,54 L54,54" />
</vector>
EOF

# ─── FILE: res/mipmap-anydpi-v26/ic_launcher.xml ────────────
mkdir -p "$ROOT/app/src/main/res/mipmap-anydpi-v26"
cat > "$ROOT/app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml" << 'EOF'
<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@color/ic_launcher_background" />
    <foreground android:drawable="@drawable/ic_launcher_foreground" />
</adaptive-icon>
EOF

# ─── FILE: res/mipmap-anydpi-v26/ic_launcher_round.xml ──────
cat > "$ROOT/app/src/main/res/mipmap-anydpi-v26/ic_launcher_round.xml" << 'EOF'
<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@color/ic_launcher_background" />
    <foreground android:drawable="@drawable/ic_launcher_foreground" />
</adaptive-icon>
EOF

# ─── FILE: res/xml/backup_rules.xml ─────────────────────────
mkdir -p "$ROOT/app/src/main/res/xml"
cat > "$ROOT/app/src/main/res/xml/backup_rules.xml" << 'EOF'
<?xml version="1.0" encoding="utf-8"?>
<full-backup-content />
EOF

# ─── FILE: res/xml/data_extraction_rules.xml ────────────────
cat > "$ROOT/app/src/main/res/xml/data_extraction_rules.xml" << 'EOF'
<?xml version="1.0" encoding="utf-8"?>
<data-extraction-rules>
    <cloud-backup />
    <device-transfer />
</data-extraction-rules>
EOF

echo ""
echo "✅ Проект GROZNY RP создан в ./$ROOT"
echo ""
echo "📁 Структура:"
find "$ROOT" -type f | sort | sed 's|^|   |'
echo ""
echo "🚀 Дальше:"
echo "   1) Загрузите папку $ROOT в репозиторий GitHub"
echo "   2) Откройте Actions → соберите APK"
echo "   3) Скачайте артефакт groznyrp-launcher-debug"
