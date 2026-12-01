using MolBhav.Domain.Notification;

namespace MolBhav.Infrastructure.Notifications;

/// <summary>The data sent beside a push. The app reads these names (<c>pushLocation</c>).</summary>
public static class FcmPushData
{
    public static IReadOnlyDictionary<string, string>? For(NotificationTarget? target)
    {
        if (target is null)
        {
            return null;
        }

        var data = new Dictionary<string, string> { ["productId"] = target.ProductId.ToString() };
        if (target.MandiId is { } mandiId)
        {
            data["mandiId"] = mandiId.ToString();
        }

        return data;
    }
}
