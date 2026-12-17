import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

/// تشغيل تلاوة الآية عند فتح التطبيق — الشيخ محمد محمود الطبلاوي
class AppAudio {
  static final AudioPlayer _player = AudioPlayer();
  static bool _muted = false;

  static Future<void> playVerse() async {
    try {
      await _player.stop();
      if (kIsWeb) {
        // على الويب: الأصول تُنشر من assets/ (بعد تسوية مسارات البناء في CI)
        final uri = Uri.base.resolve('assets/audio/verse_2_32.mp3');
        await _player.play(UrlSource(uri.toString()));
      } else {
        await _player.play(AssetSource('audio/verse_2_32.mp3'));
      }
      await _player.setReleaseMode(ReleaseMode.loop);
    } catch (_) {}
  }

  /// يُستدعى عند أول لمسة شاشة — لتجاوز سياسة التشغيل التلقائي في
  /// المتصفحات التي تمنع الصوت بدون تفاعل المستخدم
  static Future<void> ensurePlaying() async {
    if (_muted) return;
    if (_player.state == PlayerState.playing) return;
    await playVerse();
  }

  static Future<void> setMuted(bool muted) async {
    _muted = muted;
    if (muted) {
      await _player.pause();
    } else {
      if (_player.state != PlayerState.playing) {
        await playVerse();
      } else {
        await _player.resume();
      }
    }
  }

  static Future<void> stop() async => _player.stop();
}
