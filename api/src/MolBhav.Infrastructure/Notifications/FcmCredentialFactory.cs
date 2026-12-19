using Google.Apis.Auth.OAuth2;

namespace MolBhav.Infrastructure.Notifications;

public static class FcmCredentialFactory
{
    public static GoogleCredential Create(string serviceAccountJson)
    {
        try
        {
            return GoogleCredential.FromJson(serviceAccountJson);
        }
#pragma warning disable CA1031 // Every parse failure means the same thing here.
        catch (Exception)
#pragma warning restore CA1031
        {
            // The parser's own message can quote the key, so it is deliberately not passed on.
            throw new InvalidOperationException(
                $"'{FcmCredentialOptions.SectionName}:ServiceAccountJson' is not a valid Firebase service account key.");
        }
    }
}
