namespace MolBhav.Infrastructure.Notifications;

/// <summary>Bound from <c>Push:WhatsApp:Msg91</c>; used when <c>Push:WhatsApp:Provider</c> is <c>Msg91</c>. The auth key
/// must come from user-secrets or an environment variable — never from appsettings.json.</summary>
public sealed class Msg91WhatsAppOptions
{
    public const string SectionName = "Push:WhatsApp:Msg91";

    /// <summary>MSG91 auth key. Left empty, the SMS key (<c>OtpDelivery:Msg91:AuthKey</c>) is used.</summary>
    public string AuthKey { get; set; } = string.Empty;

    /// <summary>The WhatsApp number connected in MSG91, digits with the country code, e.g. 919876543210.</summary>
    public string IntegratedNumber { get; set; } = string.Empty;

    public string TemplateName { get; set; } = "molbhav_alert";

    /// <summary>Language code of the template, exactly as approved.</summary>
    public string TemplateLanguage { get; set; } = "en";

    /// <summary>The template namespace MSG91 shows for the template. Not sent when empty.</summary>
    public string Namespace { get; set; } = string.Empty;

    /// <summary>Variables in the template body: 0, 1 ("title: body") or 2 (title, then body).</summary>
    public int BodyParameterCount { get; set; } = 2;

    public bool IsConfigured =>
        !string.IsNullOrWhiteSpace(AuthKey) && !string.IsNullOrWhiteSpace(IntegratedNumber);
}
