import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/auth/firebase_auth/auth_util.dart';

String? convertirEnBase64(FFUploadedFile? fichierImage) {
  if (fichierImage == null || fichierImage.bytes == null) {
    return '';
  }
  return base64Encode(fichierImage.bytes!);
}

String? calculerRisquePaludisme(
  double? temperature,
  double? humidity,
) {
  String calculerRisquePaludisme(double? temperature, double? humidity) {
    if (temperature == null || humidity == null) {
      return 'Faible';
    }
    // Température idéale moustiques (20°C - 32°C) et forte humidité (> 65%)
    if (temperature >= 20.0 && temperature <= 32.0 && humidity > 65.0) {
      return 'Élevé';
    } else if (temperature >= 18.0 && humidity > 50.0) {
      return 'Moyen';
    } else {
      return 'Faible';
    }
  }
}

String? getConseilTravailChaleur(double? temp) {
  String getConseilTravailChaleur(double? temp) {
    if (temp == null) return 'Conditions normales de travail.';

    if (temp >= 30.0) {
      return '⚠️ RISQUE ÉLEVÉ DE CANICULE\n'
          '• Heures conseillées : 06h00–10h00 et 16h00–18h00\n'
          '• PAUSE OBLIGATOIRE : 11h00–15h00 (Forte chaleur)\n'
          '• Hydratation : Boire 250 ml d\'eau toutes les 30 min.';
    } else if (temp >= 26.0) {
      return '☀️ CHALEUR MODÉRÉE\n'
          '• Travaux lourds conseillés le matin (06h00–11h00)\n'
          '• Portez un chapeau et buvez régulièrement de l\'eau.';
    } else {
      return '✅ CLIMAT AGRÉABLE\n'
          '• Conditions idéales pour les travaux champêtres toute la journée.';
    }
  }
}

String? cleanDiagnostic(String? rawResponse) {
  String cleanDiagnostic(String? rawResponse) {
    if (rawResponse == null || rawResponse.isEmpty) {
      return 'Diagnostic non disponible.';
    }

    // 1. Supprime tout ce qui se trouve entre <think> et </think>
    RegExp thinkRegex =
        RegExp(r'<think>[\s\S]*?<\/think>', caseSensitive: false);
    String cleaned = rawResponse.replaceAll(thinkRegex, '').trim();

    // 2. Si le modèle a laissé des marqueurs de brouillon (ex: "Let's draft the content.")
    if (cleaned.contains("Let's draft the content.")) {
      cleaned = cleaned.split("Let's draft the content.").last.trim();
    }

    return cleaned;
  }
}
