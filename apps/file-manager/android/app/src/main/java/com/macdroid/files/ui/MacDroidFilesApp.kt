package com.macdroid.files.ui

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
import androidx.compose.material.icons.outlined.FolderOpen
import androidx.compose.material.icons.outlined.Lock
import androidx.compose.material.icons.outlined.PhoneAndroid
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

private val FilesPurple = Color(0xFFB49AFF)
private val FilesMint = Color(0xFF73E0BE)
private val FilesBackground = Color(0xFF0D0D12)
private val FilesSurface = Color(0xFF191920)

@Composable
fun MacDroidFilesApp() {
    var screen by rememberSaveable { mutableStateOf(FilesScreen.Welcome) }
    val colors = darkColorScheme(
        primary = FilesPurple,
        secondary = FilesMint,
        background = FilesBackground,
        surface = FilesSurface,
        onPrimary = Color(0xFF211637),
        onBackground = Color(0xFFF4F1FA),
        onSurface = Color(0xFFF4F1FA)
    )

    MaterialTheme(colorScheme = colors) {
        Surface(
            modifier = Modifier.fillMaxSize(),
            color = MaterialTheme.colorScheme.background
        ) {
            when (screen) {
                FilesScreen.Welcome -> WelcomeScreen(
                    onPairingGuide = { screen = FilesScreen.PairingGuide },
                    onStorageInfo = { screen = FilesScreen.StorageInfo }
                )
                FilesScreen.PairingGuide -> PairingGuideScreen(
                    onBack = { screen = FilesScreen.Welcome }
                )
                FilesScreen.StorageInfo -> StorageInfoScreen(
                    onBack = { screen = FilesScreen.Welcome }
                )
            }
        }
    }
}

private enum class FilesScreen {
    Welcome,
    PairingGuide,
    StorageInfo
}

@Composable
private fun WelcomeScreen(
    onPairingGuide: () -> Unit,
    onStorageInfo: () -> Unit
) {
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
                    "F I L E S",
                    style = MaterialTheme.typography.labelSmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant
                )
            }
            Spacer(modifier = Modifier.weight(1f))
            ConnectionPill()
        }

        Card(
            shape = RoundedCornerShape(24.dp),
            colors = CardDefaults.cardColors(containerColor = FilesSurface),
            modifier = Modifier.fillMaxWidth()
        ) {
            Column(
                modifier = Modifier.padding(22.dp),
                verticalArrangement = Arrangement.spacedBy(14.dp)
            ) {
                Icon(
                    imageVector = Icons.Outlined.FolderOpen,
                    contentDescription = null,
                    tint = FilesPurple,
                    modifier = Modifier.size(34.dp)
                )
                Text(
                    "Your files, on\nyour Mac.",
                    style = MaterialTheme.typography.headlineSmall,
                    fontWeight = FontWeight.SemiBold
                )
                Text(
                    "Browse folders you choose and transfer files directly over your local Wi-Fi. Your files stay on your devices.",
                    style = MaterialTheme.typography.bodyMedium,
                    color = MaterialTheme.colorScheme.onSurfaceVariant
                )
            }
        }

        Text("PRIVATE BY DESIGN", style = MaterialTheme.typography.labelMedium, color = FilesMint)
        InfoCard(
            icon = Icons.Outlined.Wifi,
            title = "Direct local connection",
            description = "Pair this phone with your Mac on the same trusted Wi-Fi. No cloud account is needed for local transfers."
        )
        InfoCard(
            icon = Icons.Outlined.FolderOpen,
            title = "You choose folders",
            description = "Android's system file picker grants access only to the folders you select. You can revoke access in system settings."
        )
        InfoCard(
            icon = Icons.Outlined.Security,
            title = "No broad storage permission",
            description = "MacDroid Files is designed to use Android's Storage Access Framework instead of unrestricted storage access."
        )

        Button(
            onClick = onPairingGuide,
            modifier = Modifier
                .fillMaxWidth()
                .height(52.dp),
            shape = RoundedCornerShape(15.dp),
            colors = ButtonDefaults.buttonColors(containerColor = FilesPurple)
        ) {
            Text("Review wireless setup", fontWeight = FontWeight.SemiBold)
        }

        Button(
            onClick = onStorageInfo,
            modifier = Modifier.fillMaxWidth(),
            colors = ButtonDefaults.textButtonColors(contentColor = FilesPurple)
        ) {
            Text("How file access works")
        }

        Text(
            "Setup guide only · pairing and file access are not active yet.",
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
        BackButton(onBack)
        Text("Prepare wireless pairing", style = MaterialTheme.typography.headlineSmall, fontWeight = FontWeight.SemiBold)
        Text(
            "Connect both devices to the same trusted Wi-Fi. Pairing will verify the Mac before allowing any file access.",
            style = MaterialTheme.typography.bodyMedium,
            color = MaterialTheme.colorScheme.onSurfaceVariant
        )
        StepCard(
            number = "01",
            title = "Join the same network",
            description = "Use a trusted local Wi-Fi network. Guest networks and client isolation can block device discovery."
        )
        StepCard(
            number = "02",
            title = "Pair from MacDroid Files on Mac",
            description = "The Mac app will show a pairing request. Confirm the same short verification code on both devices."
        )
        StepCard(
            number = "03",
            title = "Choose the folders to share",
            description = "Android's system picker will ask which folder this MacDroid Files app may access."
        )
        InfoNotice(
            "Pairing is not connected in this build. No network service is running and no pairing request is sent."
        )
    }
}

@Composable
private fun StorageInfoScreen(onBack: () -> Unit) {
    Column(
        modifier = Modifier
            .fillMaxSize()
            .verticalScroll(rememberScrollState())
            .padding(horizontal = 24.dp, vertical = 28.dp),
        verticalArrangement = Arrangement.spacedBy(20.dp)
    ) {
        BackButton(onBack)
        Text("You stay in control", style = MaterialTheme.typography.headlineSmall, fontWeight = FontWeight.SemiBold)
        Text(
            "When file access is implemented, Android will show its own system picker. The app will retain access only to the location you approve.",
            style = MaterialTheme.typography.bodyMedium,
            color = MaterialTheme.colorScheme.onSurfaceVariant
        )
        StepCard(
            number = "01",
            title = "Pick a folder",
            description = "Choose a directory using Android's Open Document Tree screen. Access is limited to that folder and its descendants."
        )
        StepCard(
            number = "02",
            title = "Review supported actions",
            description = "Different Android storage providers may support different operations. The app should offer only actions the provider permits."
        )
        InfoNotice(
            "Android restricts some locations. The internal-storage root, Download directory, Android/data, and Android/obb cannot all be granted as a tree on Android 11 and later."
        )
    }
}

@Composable
private fun BackButton(onBack: () -> Unit) {
    Button(
        onClick = onBack,
        colors = ButtonDefaults.textButtonColors(contentColor = FilesPurple)
    ) {
        Icon(Icons.AutoMirrored.Outlined.ArrowBack, contentDescription = "Back")
        Text("Back", modifier = Modifier.padding(start = 6.dp))
    }
}

@Composable
private fun InfoCard(icon: ImageVector, title: String, description: String) {
    Card(
        shape = RoundedCornerShape(17.dp),
        colors = CardDefaults.cardColors(containerColor = FilesSurface),
        modifier = Modifier.fillMaxWidth()
    ) {
        Row(
            modifier = Modifier.padding(16.dp),
            verticalAlignment = Alignment.Top
        ) {
            Icon(icon, contentDescription = null, tint = FilesMint, modifier = Modifier.size(21.dp))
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
        colors = CardDefaults.cardColors(containerColor = FilesSurface),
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
                    .background(FilesPurple.copy(alpha = 0.15f)),
                contentAlignment = Alignment.Center
            ) {
                Text(number, style = MaterialTheme.typography.labelSmall, color = FilesPurple, fontWeight = FontWeight.Bold)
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
private fun InfoNotice(message: String) {
    Row(
        modifier = Modifier
            .fillMaxWidth()
            .clip(RoundedCornerShape(16.dp))
            .background(FilesPurple.copy(alpha = 0.12f))
            .padding(16.dp),
        verticalAlignment = Alignment.Top
    ) {
        Icon(
            Icons.Outlined.Lock,
            contentDescription = null,
            tint = FilesPurple,
            modifier = Modifier.size(20.dp)
        )
        Text(
            message,
            style = MaterialTheme.typography.bodySmall,
            color = MaterialTheme.colorScheme.onSurface,
            modifier = Modifier.padding(start = 10.dp)
        )
    }
}

@Composable
private fun BrandMark() {
    Box(
        modifier = Modifier
            .size(42.dp)
            .clip(RoundedCornerShape(13.dp))
            .background(FilesPurple.copy(alpha = 0.15f)),
        contentAlignment = Alignment.Center
    ) {
        Icon(
            Icons.Outlined.PhoneAndroid,
            contentDescription = null,
            tint = FilesPurple,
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
                .background(FilesMint.copy(alpha = 0.7f))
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
private fun FilesOnboardingPreview() {
    MacDroidFilesApp()
}
