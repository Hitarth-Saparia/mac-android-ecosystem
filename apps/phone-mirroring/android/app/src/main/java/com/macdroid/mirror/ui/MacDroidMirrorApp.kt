package com.macdroid.mirror.ui

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.outlined.ArrowBack
import androidx.compose.material.icons.outlined.Lock
import androidx.compose.material.icons.outlined.PhoneAndroid
import androidx.compose.material.icons.automirrored.outlined.ScreenShare
import androidx.compose.material.icons.outlined.Security
import androidx.compose.material.icons.outlined.Wifi
import androidx.compose.material3.Button
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.Icon
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.material3.darkColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.tooling.preview.Preview
import androidx.compose.ui.unit.dp

private val MirrorPurple = Color(0xFFB49AFF)
private val MirrorMint = Color(0xFF73E0BE)
private val MirrorBackground = Color(0xFF0D0D12)
private val MirrorSurface = Color(0xFF191920)

@Composable
fun MacDroidMirrorApp() {
    var showingPairingGuide by rememberSaveable { mutableStateOf(false) }
    val colors = darkColorScheme(
        primary = MirrorPurple,
        secondary = MirrorMint,
        background = MirrorBackground,
        surface = MirrorSurface,
        onPrimary = Color(0xFF211637),
        onBackground = Color(0xFFF4F1FA),
        onSurface = Color(0xFFF4F1FA)
    )

    MaterialTheme(colorScheme = colors) {
        Surface(
            modifier = Modifier.fillMaxSize(),
            color = MaterialTheme.colorScheme.background
        ) {
            if (showingPairingGuide) {
                PairingGuideScreen(onBack = { showingPairingGuide = false })
            } else {
                WelcomeScreen(onPairingGuide = { showingPairingGuide = true })
            }
        }
    }
}

@Composable
private fun WelcomeScreen(onPairingGuide: () -> Unit) {
    Column(
        modifier = Modifier
            .fillMaxSize()
            .verticalScroll(rememberScrollState())
            .padding(horizontal = 24.dp, vertical = 28.dp),
        verticalArrangement = Arrangement.spacedBy(20.dp)
    ) {
        Row(verticalAlignment = Alignment.CenterVertically) {
            BrandMark()
            Column(modifier = Modifier.padding(start = 12.dp)) {
                Text("MacDroid", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.SemiBold)
                Text(
                    "M I R R O R",
                    style = MaterialTheme.typography.labelSmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant
                )
            }
            Spacer(modifier = Modifier.weight(1f))
            ConnectionPill()
        }

        Card(
            shape = RoundedCornerShape(24.dp),
            colors = CardDefaults.cardColors(containerColor = MirrorSurface),
            modifier = Modifier.fillMaxWidth()
        ) {
            Column(
                modifier = Modifier.padding(22.dp),
                verticalArrangement = Arrangement.spacedBy(14.dp)
            ) {
                Icon(
                    imageVector = Icons.Outlined.PhoneAndroid,
                    contentDescription = null,
                    tint = MirrorPurple,
                    modifier = Modifier.size(34.dp)
                )
                Text(
                    "Your Android screen,\non your Mac.",
                    style = MaterialTheme.typography.headlineSmall,
                    fontWeight = FontWeight.SemiBold
                )
                Text(
                    "Mirror a real phone over your local Wi-Fi. You stay in control of pairing, screen sharing, and every remote action.",
                    style = MaterialTheme.typography.bodyMedium,
                    color = MaterialTheme.colorScheme.onSurfaceVariant
                )
            }
        }

        Text("HOW IT WORKS", style = MaterialTheme.typography.labelMedium, color = MirrorMint)
        InfoCard(
            icon = Icons.Outlined.Wifi,
            title = "Pair over trusted Wi-Fi",
            description = "Android Wireless Debugging requires Android 11+, Developer Options, and approval on your phone."
        )
        InfoCard(
            icon = Icons.AutoMirrored.Outlined.ScreenShare,
            title = "Approve each screen session",
            description = "Android will show its own screen-sharing consent. You can stop sharing from Android at any time."
        )
        InfoCard(
            icon = Icons.Outlined.Security,
            title = "No cloud in local mode",
            description = "The planned first version keeps video on your local network. It will not record or upload your screen."
        )

        Button(
            onClick = onPairingGuide,
            modifier = Modifier
                .fillMaxWidth()
                .height(52.dp),
            shape = RoundedCornerShape(15.dp),
            colors = ButtonDefaults.buttonColors(containerColor = MirrorPurple)
        ) {
            Text("Review wireless setup", fontWeight = FontWeight.SemiBold)
        }

        Text(
            "Setup guide only · this build does not pair or capture your screen.",
            style = MaterialTheme.typography.labelSmall,
            color = MaterialTheme.colorScheme.onSurfaceVariant
        )
    }
}

@Composable
private fun PairingGuideScreen(onBack: () -> Unit) {
    Column(
        modifier = Modifier
            .fillMaxSize()
            .verticalScroll(rememberScrollState())
            .padding(horizontal = 24.dp, vertical = 28.dp),
        verticalArrangement = Arrangement.spacedBy(20.dp)
    ) {
        Row(verticalAlignment = Alignment.CenterVertically) {
            Button(
                onClick = onBack,
                colors = ButtonDefaults.textButtonColors(contentColor = MirrorPurple)
            ) {
                Icon(Icons.AutoMirrored.Outlined.ArrowBack, contentDescription = "Back")
                Text("Back", modifier = Modifier.padding(start = 6.dp))
            }
        }

        Text("Prepare your phone", style = MaterialTheme.typography.headlineSmall, fontWeight = FontWeight.SemiBold)
        Text(
            "No cable is needed, but Android must explicitly trust the Mac before a wireless debugging connection can be made.",
            style = MaterialTheme.typography.bodyMedium,
            color = MaterialTheme.colorScheme.onSurfaceVariant
        )

        StepCard(
            number = "01",
            title = "Connect to the same network",
            description = "Use a trusted Wi-Fi network on both devices. Guest networks or client isolation may block local discovery."
        )
        StepCard(
            number = "02",
            title = "Enable Wireless debugging",
            description = "On Android 11 or later, enable Developer options, then open Developer options → Wireless debugging."
        )
        StepCard(
            number = "03",
            title = "Approve the pairing request",
            description = "Android displays a temporary pairing code and asks you to approve this workstation. Never share that code with anyone."
        )

        Card(
            shape = RoundedCornerShape(16.dp),
            colors = CardDefaults.cardColors(containerColor = MirrorPurple.copy(alpha = 0.12f))
        ) {
            Row(
                modifier = Modifier.padding(16.dp),
                verticalAlignment = Alignment.Top
            ) {
                Icon(
                    Icons.Outlined.Lock,
                    contentDescription = null,
                    tint = MirrorPurple,
                    modifier = Modifier.size(20.dp)
                )
                Text(
                    "Wireless pairing is not connected in this build. This guide will not request permissions, read your screen, or pair a device.",
                    style = MaterialTheme.typography.bodySmall,
                    color = MaterialTheme.colorScheme.onSurface,
                    modifier = Modifier.padding(start = 10.dp)
                )
            }
        }
        Spacer(modifier = Modifier.height(4.dp))
    }
}

@Composable
private fun InfoCard(icon: ImageVector, title: String, description: String) {
    Card(
        shape = RoundedCornerShape(17.dp),
        colors = CardDefaults.cardColors(containerColor = MirrorSurface),
        modifier = Modifier.fillMaxWidth()
    ) {
        Row(
            modifier = Modifier.padding(16.dp),
            verticalAlignment = Alignment.Top
        ) {
            Icon(icon, contentDescription = null, tint = MirrorMint, modifier = Modifier.size(21.dp))
            Column(modifier = Modifier.padding(start = 13.dp)) {
                Text(title, style = MaterialTheme.typography.titleSmall, fontWeight = FontWeight.SemiBold)
                Text(
                    description,
                    style = MaterialTheme.typography.bodySmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant,
                    modifier = Modifier.padding(top = 5.dp)
                )
            }
        }
    }
}

@Composable
private fun StepCard(number: String, title: String, description: String) {
    Card(
        shape = RoundedCornerShape(17.dp),
        colors = CardDefaults.cardColors(containerColor = MirrorSurface),
        modifier = Modifier.fillMaxWidth()
    ) {
        Row(
            modifier = Modifier.padding(16.dp),
            verticalAlignment = Alignment.Top
        ) {
            Box(
                modifier = Modifier
                    .size(32.dp)
                    .clip(CircleShape)
                    .background(MirrorPurple.copy(alpha = 0.15f)),
                contentAlignment = Alignment.Center
            ) {
                Text(number, style = MaterialTheme.typography.labelSmall, color = MirrorPurple, fontWeight = FontWeight.Bold)
            }
            Column(modifier = Modifier.padding(start = 12.dp)) {
                Text(title, style = MaterialTheme.typography.titleSmall, fontWeight = FontWeight.SemiBold)
                Text(
                    description,
                    style = MaterialTheme.typography.bodySmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant,
                    modifier = Modifier.padding(top = 5.dp)
                )
            }
        }
    }
}

@Composable
private fun BrandMark() {
    Box(
        modifier = Modifier
            .size(42.dp)
            .clip(RoundedCornerShape(13.dp))
            .background(MirrorPurple.copy(alpha = 0.15f)),
        contentAlignment = Alignment.Center
    ) {
        Icon(
            Icons.Outlined.PhoneAndroid,
            contentDescription = null,
            tint = MirrorPurple,
            modifier = Modifier.size(23.dp)
        )
    }
}

@Composable
private fun ConnectionPill() {
    Row(
        modifier = Modifier
            .clip(CircleShape)
            .background(Color.White.copy(alpha = 0.06f))
            .padding(horizontal = 10.dp, vertical = 7.dp),
        verticalAlignment = Alignment.CenterVertically
    ) {
        Box(
            modifier = Modifier
                .size(7.dp)
                .clip(CircleShape)
                .background(MirrorMint.copy(alpha = 0.7f))
        )
        Text(
            "Not paired",
            style = MaterialTheme.typography.labelSmall,
            color = MaterialTheme.colorScheme.onSurfaceVariant,
            modifier = Modifier.padding(start = 7.dp)
        )
    }
}

@Preview(showBackground = true)
@Composable
private fun MirrorOnboardingPreview() {
    MacDroidMirrorApp()
}
