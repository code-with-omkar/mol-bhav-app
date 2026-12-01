/// WhatsApp alerts are hidden until the server can send them (Meta needs a
/// verified business and an approved template). Switch on at build time with
/// `--dart-define=WHATSAPP_ALERTS=true`.
const bool whatsAppAlertsEnabled = bool.fromEnvironment('WHATSAPP_ALERTS');
