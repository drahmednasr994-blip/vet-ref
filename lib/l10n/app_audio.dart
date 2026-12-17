import 'package:audioplayers/audioplayers.dart';

/// تشغيل تلاوة الآية عند فتح التطبيق — الشيخ محمد محمود الطبلاوي
class AppAudio {
  static final AudioPlayer _player = AudioPlayer();
  static bool _started = false;

  /// تشغيل الآية (البقرة32) تلقائياً عند فتح التطبيق
  static Future<void> playVerse() async {
    if (_started) return;
    _started = true;
    try {
      await _player.setReleaseMode(ReleaseMode.stop);
      await _player.play(AssetSource('audio/verse_2_32.mp3'));
    } catch (_) {
      // تجاهل أخطاء الصوت — التطبيق يعمل بدون صوت
    }
  }

  static void setMuted(bool muted) {
    _player.setVolume(muted ? 0 : 1);
  }

  static Future<void> stop() async {
    try {
      await _player.stop();
      _started = false;
    } catch (_) {}
  }
}
