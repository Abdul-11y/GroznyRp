package ru.groznyrp.launcher

import android.os.Bundle
import android.widget.Toast
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Info
import androidx.compose.material.icons.filled.Person
import androidx.compose.material.icons.filled.PlayArrow
import androidx.compose.material.icons.filled.Settings
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Button
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.Icon
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import ru.groznyrp.launcher.ui.theme.*

// ─────────────────────────────────────────────────────────────
//  Точка входа
// ─────────────────────────────────────────────────────────────

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContent {
            GroznyRPTheme {
                Surface(
                    modifier = Modifier.fillMaxSize(),
                    color = MaterialTheme.colorScheme.background
                ) {
                    MainScreen()
                }
            }
        }
    }
}

// ─────────────────────────────────────────────────────────────
//  Главный экран
// ─────────────────────────────────────────────────────────────

@Composable
private fun MainScreen() {
    val context = LocalContext.current
    var showSettings by remember { mutableStateOf(false) }
    var showAbout by remember { mutableStateOf(false) }

    Box(modifier = Modifier.fillMaxSize()) {

        // 1. Фон в стиле города Грозный
        CityBackground()

        // 2. Контент
        Column(
            modifier = Modifier
                .fillMaxSize()
                .systemBarsPadding()
                .verticalScroll(rememberScrollState())
                .padding(horizontal = 20.dp)
        ) {
            Spacer(Modifier.height(16.dp))

            TopStatusRow()

            Spacer(Modifier.height(28.dp))

            LogoBlock()

            Spacer(Modifier.height(36.dp))

            PlayButton(
                onClick = {
                    Toast.makeText(
                        context,
                        "Игровой клиент GROZNY RP ещё не установлен",
                        Toast.LENGTH_LONG
                    ).show()
                }
            )

            Spacer(Modifier.height(24.dp))

            NewsBlock()

            Spacer(Modifier.height(24.dp))

            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.spacedBy(12.dp)
            ) {
                SecondaryButton(
                    icon = Icons.Filled.Settings,
                    text = "Настройки",
                    onClick = { showSettings = true },
                    modifier = Modifier.weight(1f)
                )
                SecondaryButton(
                    icon = Icons.Filled.Info,
                    text = "О проекте",
                    onClick = { showAbout = true },
                    modifier = Modifier.weight(1f)
                )
            }

            Spacer(Modifier.height(20.dp))

            Text(
                text = "GROZNY RP Launcher · v0.1.0",
                color = GroznyGrayDim,
                fontSize = 11.sp,
                modifier = Modifier.align(Alignment.CenterHorizontally)
            )

            Spacer(Modifier.height(24.dp))
        }
    }

    if (showSettings) {
        SettingsDialog(onDismiss = { showSettings = false })
    }
    if (showAbout) {
        AboutDialog(onDismiss = { showAbout = false })
    }
}

// ─────────────────────────────────────────────────────────────
//  Фон — силуэт Грозного
// ─────────────────────────────────────────────────────────────

@Composable
private fun CityBackground() {
    Canvas(modifier = Modifier.fillMaxSize()) {
        val w = size.width
        val h = size.height

        // 1. Градиент неба
        drawRect(
            brush = Brush.verticalGradient(
                colors = listOf(
                    Color(0xFF000000),
                    Color(0xFF080808),
                    Color(0xFF1A1408),
                    Color(0xFF2E2410)
                ),
                startY = 0f,
                endY = h * 0.78f
            )
        )

        // 2. Золотое сияние за логотипом
        drawRect(
            brush = Brush.radialGradient(
                colors = listOf(
                    Color(0x33D4AF37),
                    Color(0x00D4AF37)
                ),
                center = Offset(w * 0.5f, h * 0.35f),
                radius = w * 0.7f
            )
        )

        // 3. Свечение на горизонте
        drawRect(
            brush = Brush.radialGradient(
                colors = listOf(
                    Color(0x66D4AF37),
                    Color(0x00D4AF37)
                ),
                center = Offset(w * 0.5f, h * 0.78f),
                radius = w * 0.85f
            )
        )

        // 4. Звёзды
        val stars = listOf(
            0.08f to 0.09f, 0.22f to 0.14f, 0.35f to 0.06f,
            0.51f to 0.11f, 0.67f to 0.07f, 0.83f to 0.15f,
            0.14f to 0.24f, 0.44f to 0.22f, 0.62f to 0.26f,
            0.92f to 0.20f, 0.28f to 0.31f, 0.75f to 0.30f
        )
        stars.forEach { (fx, fy) ->
            drawCircle(
                color = Color(0xFFF0D264),
                radius = 1.4f,
                center = Offset(w * fx, h * fy)
            )
        }

        // 5. Силуэт Grozny-City (башни)
        val baseY = h * 0.78f
        val towerColor = Color(0xFF040404)
        val towerEdge = Color(0xFF241B08)

        val towers = listOf(
            Triple(0.04f, 0.07f, 0.38f),
            Triple(0.12f, 0.06f, 0.48f),
            Triple(0.19f, 0.09f, 0.60f),
            Triple(0.29f, 0.06f, 0.42f),
            Triple(0.36f, 0.07f, 0.52f),
            Triple(0.44f, 0.10f, 0.68f),   // Phoenix Tower
            Triple(0.55f, 0.06f, 0.44f),
            Triple(0.62f, 0.08f, 0.58f),
            Triple(0.71f, 0.06f, 0.40f),
            Triple(0.78f, 0.09f, 0.62f),
            Triple(0.88f, 0.07f, 0.46f),
            Triple(0.95f, 0.05f, 0.36f)
        )

        towers.forEach { (fx, fw, fh) ->
            val left = w * fx
            val top = baseY - h * fh
            val width = w * fw
            val height = h * fh

            drawRect(
                color = towerColor,
                topLeft = Offset(left, top),
                size = Size(width, height)
            )

            // Золотой блик по левой грани
            drawLine(
                color = towerEdge,
                start = Offset(left, top),
                end = Offset(left, baseY),
                strokeWidth = 1.2f
            )
        }

        // 6. Передний план — земля
        drawRect(
            color = Color(0xFF000000),
            topLeft = Offset(0f, baseY),
            size = Size(w, h - baseY)
        )
    }
}

// ─────────────────────────────────────────────────────────────
//  Статус сервера + онлайн
// ─────────────────────────────────────────────────────────────

@Composable
private fun TopStatusRow() {
    Row(
        modifier = Modifier.fillMaxWidth(),
        horizontalArrangement = Arrangement.SpaceBetween,
        verticalAlignment = Alignment.CenterVertically
    ) {
        // Статус сервера
        Row(
            verticalAlignment = Alignment.CenterVertically,
            modifier = Modifier
                .clip(RoundedCornerShape(12.dp))
                .background(Color(0xCC0A0A0A))
                .border(1.dp, Color(0xFF2E2410), RoundedCornerShape(12.dp))
                .padding(horizontal = 12.dp, vertical = 8.dp)
        ) {
            Box(
                modifier = Modifier
                    .size(8.dp)
                    .clip(CircleShape)
                    .background(Color(0xFFCF6679))
            )
            Spacer(Modifier.width(8.dp))
            Text(
                text = "OFFLINE",
                color = Color(0xFFCF6679),
                fontSize = 12.sp,
                fontWeight = FontWeight.Bold,
                letterSpacing = 1.sp
            )
        }

        // Онлайн
        Row(
            verticalAlignment = Alignment.CenterVertically,
            modifier = Modifier
                .clip(RoundedCornerShape(12.dp))
                .background(Color(0xCC0A0A0A))
                .border(1.dp, Color(0xFF2E2410), RoundedCornerShape(12.dp))
                .padding(horizontal = 12.dp, vertical = 8.dp)
        ) {
            Icon(
                imageVector = Icons.Filled.Person,
                contentDescription = null,
                tint = GroznyGold,
                modifier = Modifier.size(16.dp)
            )
            Spacer(Modifier.width(6.dp))
            Text(
                text = "0",
                color = GroznyWhite,
                fontSize = 12.sp,
                fontWeight = FontWeight.Bold
            )
            Spacer(Modifier.width(4.dp))
            Text(
                text = "онлайн",
                color = GroznyGray,
                fontSize = 11.sp
            )
        }
    }
}

// ─────────────────────────────────────────────────────────────
//  Логотип
// ─────────────────────────────────────────────────────────────

@Composable
private fun LogoBlock() {
    Column(
        modifier = Modifier.fillMaxWidth(),
        horizontalAlignment = Alignment.CenterHorizontally
    ) {
        Text(
            text = "GROZNY",
            color = GroznyGold,
            fontSize = 56.sp,
            fontWeight = FontWeight.Black,
            letterSpacing = 8.sp,
            lineHeight = 56.sp
        )

        Spacer(Modifier.height(6.dp))

        Row(verticalAlignment = Alignment.CenterVertically) {
            Box(
                modifier = Modifier
                    .width(40.dp)
                    .height(2.dp)
                    .background(GroznyGold)
            )
            Spacer(Modifier.width(12.dp))
            Text(
                text = "RP",
                color = GroznyWhite,
                fontSize = 28.sp,
                fontWeight = FontWeight.Black,
                letterSpacing = 6.sp
            )
            Spacer(Modifier.width(12.dp))
            Box(
                modifier = Modifier
                    .width(40.dp)
                    .height(2.dp)
                    .background(GroznyGold)
            )
        }

        Spacer(Modifier.height(10.dp))

        Text(
            text = "РЕАЛИСТИЧНАЯ РОЛЕВАЯ ИГРА",
            color = GroznyGray,
            fontSize = 10.sp,
            fontWeight = FontWeight.Medium,
            letterSpacing = 3.sp
        )
    }
}

// ─────────────────────────────────────────────────────────────
//  Кнопка ИГРАТЬ
// ─────────────────────────────────────────────────────────────

@Composable
private fun PlayButton(onClick: () -> Unit) {
    Button(
        onClick = onClick,
        modifier = Modifier
            .fillMaxWidth()
            .height(64.dp),
        shape = RoundedCornerShape(16.dp),
        colors = ButtonDefaults.buttonColors(
            containerColor = GroznyGold,
            contentColor = GroznyBlack
        ),
        elevation = ButtonDefaults.buttonElevation(
            defaultElevation = 8.dp,
            pressedElevation = 2.dp
        )
    ) {
        Icon(
            imageVector = Icons.Filled.PlayArrow,
            contentDescription = null,
            modifier = Modifier.size(28.dp)
        )
        Spacer(Modifier.width(12.dp))
        Text(
            text = "ИГРАТЬ",
            fontSize = 18.sp,
            fontWeight = FontWeight.Black,
            letterSpacing = 4.sp
        )
    }
}

// ─────────────────────────────────────────────────────────────
//  Новости проекта
// ─────────────────────────────────────────────────────────────

private data class NewsItem(
    val title: String,
    val body: String,
    val date: String
)

private val mockNews = listOf(
    NewsItem(
        title = "Открытие сервера",
        body = "Сервер GROZNY RP скоро откроет свои двери для первых игроков.",
        date = "сегодня"
    ),
    NewsItem(
        title = "Обновление 1.0",
        body = "Добавлены новые локации, транспорт и системы взаимодействия.",
        date = "вчера"
    ),
    NewsItem(
        title = "Технические работы",
        body = "Идёт подготовка инфраструктуры. Следите за обновлениями.",
        date = "2 дня назад"
    )
)

@Composable
private fun NewsBlock() {
    Column(
        modifier = Modifier
            .fillMaxWidth()
            .clip(RoundedCornerShape(16.dp))
            .background(Color(0xCC0A0A0A))
            .border(1.dp, Color(0xFF2E2410), RoundedCornerShape(16.dp))
            .padding(16.dp)
    ) {
        Row(verticalAlignment = Alignment.CenterVertically) {
            Box(
                modifier = Modifier
                    .width(3.dp)
                    .height(18.dp)
                    .background(GroznyGold)
            )
            Spacer(Modifier.width(10.dp))
            Text(
                text = "НОВОСТИ ПРОЕКТА",
                color = GroznyGold,
                fontSize = 13.sp,
                fontWeight = FontWeight.Bold,
                letterSpacing = 1.5.sp
            )
        }

        Spacer(Modifier.height(14.dp))

        mockNews.forEachIndexed { index, news ->
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically
            ) {
                Text(
                    text = news.title,
                    color = GroznyWhite,
                    fontSize = 14.sp,
                    fontWeight = FontWeight.SemiBold,
                    modifier = Modifier.weight(1f)
                )
                Text(
                    text = news.date,
                    color = GroznyGrayDim,
                    fontSize = 10.sp
                )
            }
            Spacer(Modifier.height(4.dp))
            Text(
                text = news.body,
                color = GroznyGray,
                fontSize = 12.sp,
                maxLines = 2,
                overflow = TextOverflow.Ellipsis
            )

            if (index < mockNews.lastIndex) {
                Spacer(Modifier.height(12.dp))
                Box(
                    modifier = Modifier
                        .fillMaxWidth()
                        .height(1.dp)
                        .background(Color(0xFF1E1E1E))
                )
                Spacer(Modifier.height(12.dp))
            }
        }
    }
}

// ─────────────────────────────────────────────────────────────
//  Вторичные кнопки (Настройки / О проекте)
// ─────────────────────────────────────────────────────────────

@Composable
private fun SecondaryButton(
    icon: ImageVector,
    text: String,
    onClick: () -> Unit,
    modifier: Modifier = Modifier
) {
    OutlinedButton(
        onClick = onClick,
        modifier = modifier.height(52.dp),
        shape = RoundedCornerShape(14.dp),
        colors = ButtonDefaults.outlinedButtonColors(
            containerColor = Color(0xCC0A0A0A),
            contentColor = GroznyGold
        ),
        border = BorderStroke(1.dp, Color(0xFF2E2410))
    ) {
        Icon(
            imageVector = icon,
            contentDescription = text,
            modifier = Modifier.size(18.dp)
        )
        Spacer(Modifier.width(8.dp))
        Text(
            text = text,
            fontSize = 13.sp,
            fontWeight = FontWeight.SemiBold,
            letterSpacing = 0.5.sp
        )
    }
}

// ─────────────────────────────────────────────────────────────
//  Диалоги
// ─────────────────────────────────────────────────────────────

@Composable
private fun SettingsDialog(onDismiss: () -> Unit) {
    AlertDialog(
        onDismissRequest = onDismiss,
        containerColor = Color(0xFF121212),
        titleContentColor = GroznyGold,
        textContentColor = GroznyWhite,
        title = {
            Text(
                text = "Настройки",
                fontWeight = FontWeight.Bold,
                fontSize = 20.sp
            )
        },
        text = {
            Text(
                text = "Настройки графики, звука и управления будут доступны в следующих версиях лаунчера.",
                fontSize = 14.sp,
                color = GroznyGray
            )
        },
        confirmButton = {
            TextButton(
                onClick = onDismiss,
                colors = ButtonDefaults.textButtonColors(contentColor = GroznyGold)
            ) {
                Text("Закрыть", fontWeight = FontWeight.Bold)
            }
        }
    )
}

@Composable
private fun AboutDialog(onDismiss: () -> Unit) {
    AlertDialog(
        onDismissRequest = onDismiss,
        containerColor = Color(0xFF121212),
        titleContentColor = GroznyGold,
        textContentColor = GroznyWhite,
        title = {
            Text(
                text = "О проекте",
                fontWeight = FontWeight.Bold,
                fontSize = 20.sp
            )
        },
        text = {
            Column {
                Text(
                    text = "GROZNY RP",
                    color = GroznyGold,
                    fontSize = 18.sp,
                    fontWeight = FontWeight.Black,
                    letterSpacing = 3.sp
                )
                Spacer(Modifier.height(8.dp))
                Text(
                    text = "Реалистичная ролевая игра, действие которой происходит в Чеченской Республике.",
                    fontSize = 14.sp,
                    color = GroznyGray
                )
                Spacer(Modifier.height(14.dp))
                Text(
                    text = "Версия лаунчера: 0.1.0",
                    fontSize = 12.sp,
                    color = GroznyGrayDim
                )
            }
        },
        confirmButton = {
            TextButton(
                onClick = onDismiss,
                colors = ButtonDefaults.textButtonColors(contentColor = GroznyGold)
            ) {
                Text("Закрыть", fontWeight = FontWeight.Bold)
            }
        }
    )
}
