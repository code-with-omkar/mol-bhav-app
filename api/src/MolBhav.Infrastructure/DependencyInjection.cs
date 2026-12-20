using System.Net.Http.Headers;
using System.Text;
using Dapper;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.DependencyInjection.Extensions;
using Microsoft.Extensions.Hosting;
using Microsoft.Extensions.Options;
using Microsoft.IdentityModel.Tokens;
using MolBhav.Application.Abstractions.Alerting;
using MolBhav.Application.Abstractions.AppNotices;
using MolBhav.Application.Abstractions.HomeBanners;
using MolBhav.Application.Abstractions.Audit;
using MolBhav.Application.Abstractions.AppVersions;
using MolBhav.Application.Abstractions.FeatureSwitches;
using MolBhav.Application.Abstractions.Authentication;
using MolBhav.Application.Abstractions.Billing;
using MolBhav.Application.Abstractions.Catalog;
using MolBhav.Application.Abstractions.Data;
using MolBhav.Application.Abstractions.Identity;
using MolBhav.Application.Abstractions.Admin;
using MolBhav.Application.Abstractions.Ingestion;
using MolBhav.Application.Abstractions.Localization;
using MolBhav.Application.Abstractions.Market;
using MolBhav.Application.Abstractions.Monetization;
using MolBhav.Application.Abstractions.Notifications;
using MolBhav.Application.Abstractions.Pricing;
using MolBhav.Application.Abstractions.Procurement;
using MolBhav.Application.Abstractions.Promotions;
using MolBhav.Application.Abstractions.Reporting;
using MolBhav.Application.Abstractions.Support;
using MolBhav.Application.Abstractions.Watchlist;
using MolBhav.Application.Abstractions.Weather;
using MolBhav.Infrastructure.Alerting;
using MolBhav.Infrastructure.Authentication;
using MolBhav.Infrastructure.Billing;
using MolBhav.Infrastructure.Billing.GooglePlay;
using MolBhav.Infrastructure.Billing.Razorpay;
using MolBhav.Infrastructure.Ingestion;
using MolBhav.Infrastructure.Messaging;
using MolBhav.Infrastructure.Messaging.Outbox;
using MolBhav.Infrastructure.Monetization;
using MolBhav.Domain.Notification;
using MolBhav.Infrastructure.Notifications;
using MolBhav.Infrastructure.Persistence;
using MolBhav.Infrastructure.Persistence.Interceptors;
using MolBhav.Infrastructure.Persistence.Read;
using MolBhav.Infrastructure.Persistence.Read.Alerting;
using MolBhav.Infrastructure.Persistence.Read.Billing;
using MolBhav.Infrastructure.Persistence.Read.Catalog;
using MolBhav.Infrastructure.Persistence.Read.Identity;
using MolBhav.Infrastructure.Persistence.Read.Admin;
using MolBhav.Infrastructure.Persistence.Read.Audit;
using MolBhav.Infrastructure.Persistence.Read.Ingestion;
using MolBhav.Infrastructure.Persistence.Read.Localization;
using MolBhav.Infrastructure.Persistence.Read.Market;
using FirebaseAdmin;
using FirebaseAdmin.Messaging;
using MolBhav.Infrastructure.Persistence.Read.Notification;
using MolBhav.Infrastructure.Persistence.Read.Pricing;
using MolBhav.Infrastructure.Persistence.Read.Procurement;
using MolBhav.Infrastructure.Persistence.Read.Promotions;
using MolBhav.Infrastructure.Persistence.Read.Reporting;
using MolBhav.Infrastructure.Persistence.Read.Support;
using MolBhav.Infrastructure.Persistence.Read.Watchlist;
using MolBhav.Infrastructure.Persistence.Read.Weather;
using MolBhav.Infrastructure.Persistence.Repositories.Alerting;
using MolBhav.Infrastructure.Persistence.Repositories.AppNotices;
using MolBhav.Infrastructure.Persistence.Repositories.HomeBanners;
using MolBhav.Infrastructure.Persistence.Repositories.AppVersions;
using MolBhav.Infrastructure.Persistence.Repositories.Audit;
using MolBhav.Infrastructure.Persistence.Repositories.FeatureSwitches;
using MolBhav.Infrastructure.Persistence.Repositories.Billing;
using MolBhav.Infrastructure.Persistence.Repositories.Catalog;
using MolBhav.Infrastructure.Persistence.Repositories.Identity;
using MolBhav.Infrastructure.Persistence.Repositories.Ingestion;
using MolBhav.Infrastructure.Persistence.Repositories.Localization;
using MolBhav.Infrastructure.Persistence.Repositories.Market;
using MolBhav.Infrastructure.Persistence.Repositories.Monetization;
using MolBhav.Infrastructure.Persistence.Repositories.Notification;
using MolBhav.Infrastructure.Persistence.Repositories.Pricing;
using MolBhav.Infrastructure.Persistence.Repositories.Procurement;
using MolBhav.Infrastructure.Persistence.Repositories.Promotions;
using MolBhav.Infrastructure.Persistence.Repositories.Reporting;
using MolBhav.Infrastructure.Persistence.Repositories.Support;
using MolBhav.Infrastructure.Persistence.Repositories.Watchlist;
using MolBhav.Infrastructure.Persistence.Repositories.Weather;
using MolBhav.Infrastructure.Weather;
using MolBhav.Infrastructure.Reporting;
using MolBhav.Infrastructure.Support;
using Npgsql;

namespace MolBhav.Infrastructure;

public static class DependencyInjection
{
    /// <summary>Health-check tag for dependencies that must be up before the instance receives traffic.</summary>
    public const string ReadinessTag = "ready";

    public static IServiceCollection AddInfrastructure(
        this IServiceCollection services,
        IConfiguration configuration,
        IHostEnvironment environment)
    {
        ArgumentNullException.ThrowIfNull(configuration);
        ArgumentNullException.ThrowIfNull(environment);

        services.TryAddSingleton(TimeProvider.System);

        services
            .AddPersistence(configuration)
            .AddOutbox(configuration)
            .AddJwtAuthentication(configuration)
            .AddIdentityModule(configuration, environment)
            .AddCatalogModule()
            .AddMarketModule()
            .AddPricingModule()
            .AddWatchlistModule()
            .AddAlertingModule()
            .AddProcurementModule()
            .AddNotificationModule(configuration, environment)
            .AddReportingModule()
            .AddBillingModule(configuration, environment)
            .AddIngestionModule(configuration, environment)
            .AddWeatherModule(configuration, environment)
            .AddLocalizationModule()
            .AddSupportModule(configuration)
            .AddMonetizationModule(configuration)
            .AddPromotionsModule();

        return services;
    }

    private static IServiceCollection AddCatalogModule(this IServiceCollection services)
    {
        services.AddScoped<IProcurementCategoryRepository, ProcurementCategoryRepository>();
        services.AddScoped<IProductRepository, ProductRepository>();
        services.AddScoped<IUnitOfMeasureRepository, UnitOfMeasureRepository>();
        services.AddScoped<ICatalogReadService, CatalogReadService>();
        services.AddScoped<IProcurementCategoryLookup, ProcurementCategoryLookup>();

        return services;
    }

    private static IServiceCollection AddMarketModule(this IServiceCollection services)
    {
        services.AddScoped<IStateRepository, StateRepository>();
        services.AddScoped<IMandiRepository, MandiRepository>();
        services.AddScoped<ISupplierRepository, SupplierRepository>();
        services.AddScoped<IMarketReadService, MarketReadService>();

        return services;
    }

    private static IServiceCollection AddPricingModule(this IServiceCollection services)
    {
        services.AddScoped<IPriceSourceRepository, PriceSourceRepository>();
        services.AddScoped<IPriceRecordRepository, PriceRecordRepository>();
        services.AddScoped<IPricingReadService, PricingReadService>();
        services.AddScoped<IPriceActivityReadService, PriceActivityReadService>();

        return services;
    }

    private static IServiceCollection AddWatchlistModule(this IServiceCollection services)
    {
        services.AddScoped<IWatchlistItemRepository, WatchlistItemRepository>();
        services.AddScoped<IWatchlistReadService, WatchlistReadService>();

        return services;
    }

    private static IServiceCollection AddAlertingModule(this IServiceCollection services)
    {
        services.AddScoped<IAlertRuleRepository, AlertRuleRepository>();
        services.AddScoped<IAlertRepository, AlertRepository>();
        services.AddScoped<IAlertingReadService, AlertingReadService>();
        services.AddScoped<IMarketOpportunityRepository, MarketOpportunityRepository>();
        services.AddScoped<IMarketOpportunityReadService, MarketOpportunityReadService>();

        return services;
    }

    private static IServiceCollection AddProcurementModule(this IServiceCollection services)
    {
        services.AddScoped<IProcurementRequirementRepository, ProcurementRequirementRepository>();
        services.AddScoped<IProcurementOpportunityRepository, ProcurementOpportunityRepository>();
        services.AddScoped<ICostComponentRepository, CostComponentRepository>();
        services.AddScoped<IProcurementReadService, ProcurementReadService>();

        return services;
    }

    private static IServiceCollection AddNotificationModule(
        this IServiceCollection services,
        IConfiguration configuration,
        IHostEnvironment environment)
    {
        services.AddScoped<INotificationRepository, NotificationRepository>();
        services.AddScoped<INotificationReadService, NotificationReadService>();
        services.AddScoped<IDeviceTokenRepository, DeviceTokenRepository>();
        services.AddScoped<INotificationPreferencesRepository, NotificationPreferencesRepository>();

        var fcm = configuration.GetSection(FcmCredentialOptions.SectionName).Get<FcmCredentialOptions>() ?? new FcmCredentialOptions();
        var wa = configuration.GetSection(WhatsAppOptions.SectionName).Get<WhatsAppOptions>() ?? new WhatsAppOptions();

        var hasFcm = !string.IsNullOrWhiteSpace(fcm.ServiceAccountJson);
        var useMsg91 = string.Equals(wa.Provider, WhatsAppProviders.Msg91, StringComparison.OrdinalIgnoreCase);
        if (!useMsg91 && !string.Equals(wa.Provider, WhatsAppProviders.Meta, StringComparison.OrdinalIgnoreCase))
        {
            throw new InvalidOperationException(
                $"{WhatsAppOptions.SectionName}:Provider must be '{WhatsAppProviders.Meta}' or '{WhatsAppProviders.Msg91}'.");
        }

        var msg91 = configuration.GetSection(Msg91WhatsAppOptions.SectionName).Get<Msg91WhatsAppOptions>() ?? new Msg91WhatsAppOptions();
        if (string.IsNullOrWhiteSpace(msg91.AuthKey))
        {
            // One MSG91 account serves SMS and WhatsApp.
            msg91.AuthKey = configuration[$"{Msg91Options.SectionName}:AuthKey"] ?? string.Empty;
        }

        var hasWhatsApp = useMsg91 ? msg91.IsConfigured : wa.IsConfigured;

        // Push is required; WhatsApp is optional and stays off until its sender has credentials.
        if (!environment.IsDevelopment() && !hasFcm)
        {
            throw new InvalidOperationException(
                "Push notification credentials are required in non-Development environments. " +
                $"Supply '{FcmCredentialOptions.SectionName}:ServiceAccountJson' via user-secrets or environment variables.");
        }

        services.AddSingleton<INotificationChannels>(new NotificationChannels(hasWhatsApp));

        // Each channel goes live on its own: the real gateway when its credentials are configured, otherwise the
        // logging stand-in (WhatsApp without credentials is never queued; push without them is Development only).
        services.AddScoped<LoggingNotificationSender>();

        if (hasFcm)
        {
            services.Configure<FcmCredentialOptions>(configuration.GetSection(FcmCredentialOptions.SectionName));
            // Read the key now: a bad one must stop the start, not fail every notification later.
            var credential = FcmCredentialFactory.Create(fcm.ServiceAccountJson);
            services.AddSingleton<FirebaseMessaging>(_ =>
            {
                var app = FirebaseApp.Create(new AppOptions { Credential = credential });
                return FirebaseMessaging.GetMessaging(app);
            });
            services.AddScoped<FcmPushSender>();
            services.AddKeyedScoped<INotificationSender>(
                NotificationChannel.Push, (sp, _) => sp.GetRequiredService<FcmPushSender>());
        }
        else
        {
            services.AddKeyedScoped<INotificationSender>(
                NotificationChannel.Push, (sp, _) => sp.GetRequiredService<LoggingNotificationSender>());
        }

        if (hasWhatsApp && useMsg91)
        {
            services.AddSingleton(Options.Create(msg91));
            services.AddHttpClient(Msg91WhatsAppSender.HttpClientName, client =>
                client.BaseAddress = new Uri("https://api.msg91.com/"));
            services.AddScoped<Msg91WhatsAppSender>();
            services.AddKeyedScoped<INotificationSender>(
                NotificationChannel.WhatsApp, (sp, _) => sp.GetRequiredService<Msg91WhatsAppSender>());
        }
        else if (hasWhatsApp)
        {
            services.Configure<WhatsAppOptions>(configuration.GetSection(WhatsAppOptions.SectionName));
            services.AddHttpClient(WhatsAppCloudSender.HttpClientName, (sp, client) =>
            {
                client.BaseAddress = new Uri("https://graph.facebook.com/");
                var token = sp.GetRequiredService<IOptions<WhatsAppOptions>>().Value.AccessToken;
                client.DefaultRequestHeaders.Authorization =
                    new System.Net.Http.Headers.AuthenticationHeaderValue("Bearer", token);
            });
            services.AddScoped<WhatsAppCloudSender>();
            services.AddKeyedScoped<INotificationSender>(
                NotificationChannel.WhatsApp, (sp, _) => sp.GetRequiredService<WhatsAppCloudSender>());
        }
        else
        {
            services.AddKeyedScoped<INotificationSender>(
                NotificationChannel.WhatsApp, (sp, _) => sp.GetRequiredService<LoggingNotificationSender>());
        }

        services.AddScoped<INotificationSender, CompositeNotificationSender>();

        return services;
    }

    private static IServiceCollection AddReportingModule(this IServiceCollection services)
    {
        services.AddScoped<IReportRepository, ReportRepository>();
        services.AddScoped<IReportReadService, ReportReadService>();
        services.AddScoped<IReportFileStore, ReportFileStore>();
        services.AddScoped<ReportDataReader>();
        services.AddScoped<IReportGenerator, ReportGenerator>();

        return services;
    }

    private static IServiceCollection AddBillingModule(
        this IServiceCollection services,
        IConfiguration configuration,
        IHostEnvironment environment)
    {
        services.AddScoped<IPlanRepository, PlanRepository>();
        services.AddScoped<ISubscriptionRepository, SubscriptionRepository>();
        services.AddScoped<ICouponRepository, CouponRepository>();
        services.AddScoped<IBillingReadService, BillingReadService>();

        // Google Play subscriptions. Always registered: it reports "not configured" until the package name, a product
        // mapping and the service-account key (shared with push) are all present.
        services.Configure<GooglePlayOptions>(configuration.GetSection(GooglePlayOptions.Section));
        services.Configure<FcmCredentialOptions>(configuration.GetSection(FcmCredentialOptions.SectionName));
        services.AddHttpClient(GooglePlayBilling.HttpClientName, client =>
        {
            client.BaseAddress = new Uri("https://androidpublisher.googleapis.com");
            client.DefaultRequestHeaders.Accept.Add(new MediaTypeWithQualityHeaderValue("application/json"));
        }).AddStandardResilienceHandler();
        services.AddSingleton<IGooglePlayBilling, GooglePlayBilling>();

        // Exactly one gateway. The stub (orders always succeed, signatures always verify) is Development-only. Without
        // keys elsewhere, payments are simply unavailable; with a key id, all three secrets must be there.
        var razorpaySection = configuration.GetSection(RazorpayOptions.Section);
        if (string.IsNullOrWhiteSpace(razorpaySection[nameof(RazorpayOptions.KeyId)]))
        {
            if (environment.IsDevelopment())
            {
                services.AddSingleton<IPaymentGateway, StubPaymentGateway>();
            }
            else
            {
                services.AddSingleton<IPaymentGateway, UnavailablePaymentGateway>();
            }
        }
        else
        {
            services.AddOptions<RazorpayOptions>().Bind(razorpaySection).ValidateDataAnnotations().ValidateOnStart();

            // The standard resilience handler owns timeouts (30 s total) and retries on transient failures; a retried
            // order POST can at worst leave an unused order behind on Razorpay's side.
            services.AddHttpClient(RazorpayPaymentGateway.HttpClientName, client =>
            {
                client.BaseAddress = new Uri("https://api.razorpay.com");
                client.DefaultRequestHeaders.Accept.Add(new MediaTypeWithQualityHeaderValue("application/json"));
            }).AddStandardResilienceHandler();

            services.AddSingleton<IPaymentGateway, RazorpayPaymentGateway>();
        }

        return services;
    }

    private static IServiceCollection AddWeatherModule(this IServiceCollection services, IConfiguration configuration, IHostEnvironment environment)
    {
        // Fail closed: fixture forecasts must never reach real users outside a developer machine.
        if (configuration.GetValue<bool>($"{ImdOptions.SectionName}:{nameof(ImdOptions.UseMockData)}") && !environment.IsDevelopment())
        {
            throw new InvalidOperationException(
                $"{ImdOptions.SectionName}:UseMockData is allowed only in Development (current environment: '{environment.EnvironmentName}').");
        }

        services.AddScoped<IWeatherForecastRepository, WeatherForecastRepository>();
        services.AddScoped<IWeatherReadService, WeatherReadService>();

        services.AddOptions<ImdOptions>()
            .Bind(configuration.GetSection(ImdOptions.SectionName))
            .Validate(o => Uri.TryCreate(o.BaseAddress, UriKind.Absolute, out _), "Imd:BaseAddress must be an absolute URL.")
            .Validate(o => o.ForecastPathTemplate.Contains("{station}", StringComparison.Ordinal), "Imd:ForecastPathTemplate must contain {station}.")
            .Validate(o => o.RequestTimeoutSeconds is >= 5 and <= 120, "Imd:RequestTimeoutSeconds must be between 5 and 120.")
            .Validate(o => o.RetryAfterMinutes is >= 1 and <= 1440, "Imd:RetryAfterMinutes must be between 1 and 1440.")
            .Validate(
                o => TimeOnly.TryParseExact(o.DailyRunTimeIst, "HH:mm", System.Globalization.CultureInfo.InvariantCulture, System.Globalization.DateTimeStyles.None, out _),
                "Imd:DailyRunTimeIst must be HH:mm.")
            .ValidateOnStart();

        // 3 retries with exponential backoff on transient failures (5xx/408/429/network), mirroring the mandi feed's
        // tolerance. Timeouts are sized so the total budget covers every attempt (the handler validates this at startup).
        services.AddHttpClient(ImdHttpClient.HttpClientName, (sp, client) =>
        {
            var imd = sp.GetRequiredService<IOptions<ImdOptions>>().Value;
            client.BaseAddress = new Uri(imd.BaseAddress);
            client.DefaultRequestHeaders.Accept.ParseAdd("application/json");
        }).AddStandardResilienceHandler(resilience =>
        {
            resilience.Retry.MaxRetryAttempts = ImdOptions.RetryAttempts;
            resilience.Retry.BackoffType = Polly.DelayBackoffType.Exponential;
            resilience.Retry.Delay = TimeSpan.FromSeconds(2);
            resilience.AttemptTimeout.Timeout = TimeSpan.FromSeconds(15);
            resilience.CircuitBreaker.SamplingDuration = TimeSpan.FromSeconds(60);
            resilience.TotalRequestTimeout.Timeout = TimeSpan.FromSeconds(90);
        });

        services.AddScoped<IWeatherForecastSource, ImdHttpClient>();

        return services;
    }

    private static IServiceCollection AddIngestionModule(this IServiceCollection services, IConfiguration configuration, IHostEnvironment environment)
    {
        // Fail closed: mock data must never be ingested as real prices outside a developer machine.
        if (configuration.GetValue<bool>($"{AgmarknetOptions.SectionName}:{nameof(AgmarknetOptions.UseMockData)}") && !environment.IsDevelopment())
        {
            throw new InvalidOperationException(
                $"{AgmarknetOptions.SectionName}:UseMockData is allowed only in Development (current environment: '{environment.EnvironmentName}').");
        }

        services.AddScoped<IDataIngestionJobRepository, DataIngestionJobRepository>();
        services.AddScoped<IDataIngestionErrorRepository, DataIngestionErrorRepository>();
        services.AddScoped<IIngestionScheduleRepository, IngestionScheduleRepository>();
        services.AddScoped<ISourceFeedOptionsRepository, SourceFeedOptionsRepository>();
        services.AddScoped<IIngestionReadService, IngestionReadService>();
        services.AddScoped<IAdminDashboardReadService, AdminDashboardReadService>();
        services.AddScoped<IAdminUserReadService, AdminUserReadService>();
        services.AddScoped<IAuditReadService, AuditReadService>();
        services.AddScoped<IAuditEntryRepository, AuditEntryRepository>();

        // Keyed per PriceSource.Code; unknown codes fall back to the stub (construction sources until a feed exists).
        services.AddOptions<AgmarknetOptions>()
            .Bind(configuration.GetSection(AgmarknetOptions.SectionName))
            .Validate(o => o.PageSize is >= 1 and <= 1000, "Agmarknet:PageSize must be between 1 and 1000.")
            .Validate(o => o.ThrottleDelayMs is >= 0 and <= 10_000, "Agmarknet:ThrottleDelayMs must be between 0 and 10000.")
            .Validate(o => o.ConnectTimeoutSeconds is >= 1 and <= 60, "Agmarknet:ConnectTimeoutSeconds must be between 1 and 60.")
            .Validate(o => o.AttemptTimeoutSeconds is >= 1 and <= 120, "Agmarknet:AttemptTimeoutSeconds must be between 1 and 120.")
            .Validate(o => o.RequestTimeoutSeconds >= o.AttemptTimeoutSeconds && o.RequestTimeoutSeconds <= 600, "Agmarknet:RequestTimeoutSeconds must be at least AttemptTimeoutSeconds and at most 600.")
            .Validate(o => o.RunBudgetSeconds >= o.RequestTimeoutSeconds && o.RunBudgetSeconds <= 3600, "Agmarknet:RunBudgetSeconds must be at least RequestTimeoutSeconds and at most 3600.")
            .Validate(o => o.MaxRetries is >= 0 and <= 10, "Agmarknet:MaxRetries must be between 0 and 10.")
            .Validate(o => o.RetryBaseDelaySeconds is >= 0 and <= 120, "Agmarknet:RetryBaseDelaySeconds must be between 0 and 120.")
            .Validate(o => o.MaxRetryDelaySeconds is >= 0 and <= 600, "Agmarknet:MaxRetryDelaySeconds must be between 0 and 600.")
            .Validate(o => o.MaxRetryAfterSeconds is >= 0 and <= 3600, "Agmarknet:MaxRetryAfterSeconds must be between 0 and 3600.")
            .Validate(o => o.BreakerSamplingSeconds is >= 1 and <= 600, "Agmarknet:BreakerSamplingSeconds must be between 1 and 600.")
            .Validate(o => o.BreakerMinimumThroughput is >= 2 and <= 100, "Agmarknet:BreakerMinimumThroughput must be between 2 and 100.")
            .Validate(o => o.BreakerFailureRatio is > 0 and <= 1, "Agmarknet:BreakerFailureRatio must be above 0 and at most 1.")
            .Validate(o => o.BreakerBreakSeconds is >= 1 and <= 600, "Agmarknet:BreakerBreakSeconds must be between 1 and 600.")
            .ValidateOnStart();

        services.AddSingleton<IFeedMarketCodes, AgmarknetFeedMarketCodes>();
        services.AddSingleton<IFeedAutoAddSettings, AgmarknetAutoAddSettings>();

        services.AddHttpClient(AgmarknetIngestionSourceAdapter.HttpClientName, client =>
        {
            client.BaseAddress = new Uri(AgmarknetIngestionSourceAdapter.BaseAddress);
            client.DefaultRequestHeaders.Accept.ParseAdd("application/json");
        }).ConfigurePrimaryHttpMessageHandler(sp => new SocketsHttpHandler
        {
            // A connect that stalls fails fast and is retried by the adapter, instead of burning the whole page timeout.
            ConnectTimeout = TimeSpan.FromSeconds(sp.GetRequiredService<IOptions<AgmarknetOptions>>().Value.ConnectTimeoutSeconds),
            // Re-resolve DNS regularly so a long-running API does not keep a dead address.
            PooledConnectionLifetime = TimeSpan.FromMinutes(5),
        });

        services.AddKeyedScoped<IIngestionSourceAdapter, AgmarknetIngestionSourceAdapter>(AgmarknetIngestionSourceAdapter.SourceCode);
        services.AddKeyedScoped<IIngestionSourceAdapter, StubIngestionSourceAdapter>(IngestionAdapterDispatcher.FallbackKey);
        services.AddScoped<IIngestionSourceAdapter, IngestionAdapterDispatcher>();
        // Upload parsers: keyed by source code like the adapters; the standard template covers every other source/category.
        services.AddKeyedScoped<IIngestionFileParser, AgmarknetCsvParser>(AgmarknetIngestionSourceAdapter.SourceCode);
        services.AddKeyedScoped<IIngestionFileParser, StandardPriceCsvParser>(IngestionFileParserDispatcher.StandardKey);
        services.AddScoped<IIngestionFileParser, IngestionFileParserDispatcher>();

        services.AddOptions<IngestionSchedulerOptions>()
            .Bind(configuration.GetSection(IngestionSchedulerOptions.SectionName))
            .Validate(o => o.PollIntervalSeconds is >= 10 and <= 3600, "IngestionScheduler:PollIntervalSeconds must be between 10 and 3600.")
            .Validate(o => o.MaxRunsPerTick is >= 1 and <= 100, "IngestionScheduler:MaxRunsPerTick must be between 1 and 100.")
            .Validate(o => o.DataLagDays is >= 0 and <= 7, "IngestionScheduler:DataLagDays must be between 0 and 7.")
            .Validate(o => o.BackfillDelaySeconds is >= 0 and <= 60, "IngestionScheduler:BackfillDelaySeconds must be between 0 and 60.")
            .ValidateOnStart();

        services.AddHostedService<IngestionSchedulerBackgroundService>();

        // One queue instance shared by the command handler (writer) and the worker (reader).
        services.AddSingleton<IngestionBackfillQueue>();
        services.AddSingleton<IIngestionBackfillQueue>(sp => sp.GetRequiredService<IngestionBackfillQueue>());
        services.AddHostedService<IngestionBackfillBackgroundService>();

        services.AddOptions<IngestionDropFolderOptions>()
            .Bind(configuration.GetSection(IngestionDropFolderOptions.SectionName))
            .Validate(o => !o.Enabled || o.UploadAsUserId != Guid.Empty, "IngestionDropFolder:UploadAsUserId is required when the drop folder is enabled.")
            .Validate(o => !string.IsNullOrWhiteSpace(o.Path), "IngestionDropFolder:Path must not be empty.")
            .Validate(o => o.PollIntervalSeconds is >= 1 and <= 3600, "IngestionDropFolder:PollIntervalSeconds must be between 1 and 3600.")
            .Validate(o => o.StableSeconds is >= 0 and <= 600, "IngestionDropFolder:StableSeconds must be between 0 and 600.")
            .Validate(o => o.MaxFileBytes is >= 1 and <= 10 * 1024 * 1024, "IngestionDropFolder:MaxFileBytes must be between 1 and 10485760.")
            .ValidateOnStart();
        services.AddHostedService<IngestionDropFolderBackgroundService>();

        services.AddOptions<SubscriptionExpiryOptions>()
            .Bind(configuration.GetSection(SubscriptionExpiryOptions.SectionName))
            .Validate(o => o.IntervalMinutes is >= 1 and <= 1440, "SubscriptionExpiry:IntervalMinutes must be between 1 and 1440.")
            .Validate(o => o.BatchSize is >= 1 and <= 5000, "SubscriptionExpiry:BatchSize must be between 1 and 5000.")
            .ValidateOnStart();

        services.AddHostedService<SubscriptionExpiryBackgroundService>();

        services.AddOptions<OpportunityOptions>()
            .Bind(configuration.GetSection(OpportunityOptions.SectionName))
            .Validate(o => o.TryGetRunTime(out _), "Opportunities:DailyRunTimeIst must be HH:mm.")
            .Validate(o => o.PollMinutes is >= 1 and <= 1440, "Opportunities:PollMinutes must be between 1 and 1440.")
            .Validate(o => o.MinSavingsPercent is > 0 and < 100, "Opportunities:MinSavingsPercent must be between 0 and 100.")
            .Validate(o => o.FreshnessDays is >= 1 and <= 60, "Opportunities:FreshnessDays must be between 1 and 60.")
            .Validate(o => o.ReferenceQuantity > 0, "Opportunities:ReferenceQuantity must be positive.")
            .ValidateOnStart();
        services.AddSingleton<IOpportunitySettings>(sp => sp.GetRequiredService<IOptions<OpportunityOptions>>().Value);
        services.AddHostedService<OpportunityScanBackgroundService>();

        services.AddOptions<NotificationDigestOptions>()
            .Bind(configuration.GetSection(NotificationDigestOptions.SectionName))
            .Validate(o => o.TryGetRunTime(out _), "NotificationDigest:DailyRunTimeIst must be HH:mm.")
            .Validate(o => o.PollMinutes is >= 1 and <= 1440, "NotificationDigest:PollMinutes must be between 1 and 1440.")
            .ValidateOnStart();
        services.AddHostedService<NotificationDigestBackgroundService>();

        return services;
    }

    private static IServiceCollection AddLocalizationModule(this IServiceCollection services)
    {
        services.AddScoped<ILocalizedTextRepository, LocalizedTextEntryRepository>();
        services.AddScoped<ILocalizationReadService, LocalizationReadService>();

        return services;
    }

    private static IServiceCollection AddMonetizationModule(this IServiceCollection services, IConfiguration configuration)
    {
        services.AddScoped<IAdUnlockSessionRepository, AdUnlockSessionRepository>();
        services.AddScoped<IRewardedAdViewRepository, RewardedAdViewRepository>();
        services.AddScoped<IFeatureGrantRepository, FeatureGrantRepository>();

        // Fail closed at startup: inconsistent limits would either block free users outright or give Pro away.
        services.AddOptions<MonetizationOptions>()
            .Bind(configuration.GetSection(MonetizationOptions.SectionName))
            .Validate(o => o.ToLimits().IsValid, $"{MonetizationOptions.SectionName}: every allowance needs Included >= 0, PerUnlock >= 1, Maximum >= Included, AdsPerUnlock >= 1; report unlocks need positive counts and lifetime; NoFillGrantsPerDay >= 0; UnlockSessionLifetimeMinutes > 0.")
            .ValidateOnStart();
        services.AddSingleton<IFreeTierPolicy, ConfiguredFreeTierPolicy>();

        services.AddOptions<AdMobOptions>()
            .Bind(configuration.GetSection(AdMobOptions.SectionName))
            .Validate(o => o.VerifierKeysUrl is { IsAbsoluteUri: true, Scheme: "https" }, $"{AdMobOptions.SectionName}:VerifierKeysUrl must be an absolute https URL.")
            .Validate(o => o.KeyCacheHours is >= 1 and <= 168, $"{AdMobOptions.SectionName}:KeyCacheHours must be between 1 and 168.")
            .Validate(o => o.MinRefreshIntervalSeconds is >= 10 and <= 3600, $"{AdMobOptions.SectionName}:MinRefreshIntervalSeconds must be between 10 and 3600.")
            .ValidateOnStart();

        services.AddHttpClient(AdMobVerifierKeySource.HttpClientName, client => client.Timeout = TimeSpan.FromSeconds(10));
        services.AddSingleton<IAdMobVerifierKeySource, AdMobVerifierKeySource>();
        services.AddScoped<IRewardedAdCallbackVerifier, AdMobRewardedCallbackVerifier>();

        return services;
    }

    private static IServiceCollection AddPromotionsModule(this IServiceCollection services)
    {
        services.AddScoped<IAdvertiserRepository, AdvertiserRepository>();
        services.AddScoped<IAppNoticeRepository, AppNoticeRepository>();
        services.AddScoped<IHomeBannerRepository, HomeBannerRepository>();
        services.AddScoped<IFeatureSwitchRepository, FeatureSwitchRepository>();
        services.AddScoped<IAppVersionPolicyRepository, AppVersionPolicyRepository>();
        services.AddScoped<ICampaignRepository, CampaignRepository>();
        services.AddScoped<IPromotionReadService, PromotionReadService>();
        services.AddScoped<IPromotionStatsWriter, PromotionStatsWriter>();

        return services;
    }

    private static IServiceCollection AddSupportModule(this IServiceCollection services, IConfiguration configuration)
    {
        services.AddScoped<ISupportTicketRepository, SupportTicketRepository>();
        services.AddScoped<ISupportReadService, SupportReadService>();

        // Fail closed at startup: an unusable contact card is a broken help screen, not a runtime surprise. Only the
        // email is required; a phone or WhatsApp number left empty is simply not offered.
        services.AddOptions<SupportOptions>()
            .Bind(configuration.GetSection(SupportOptions.SectionName))
            .Validate(
                o => string.IsNullOrWhiteSpace(o.WhatsAppNumber) || SupportOptions.IsWhatsAppNumberValid(o.WhatsAppNumber),
                $"{SupportOptions.SectionName}:WhatsAppNumber must be an E.164 number of 8-15 digits, optionally written with '+', spaces or dashes.")
            .Validate(
                o => string.IsNullOrWhiteSpace(o.Phone) || SupportOptions.IsPhoneValid(o.Phone),
                $"{SupportOptions.SectionName}:Phone must be a dialable number of 8-15 digits.")
            .Validate(
                o => SupportOptions.IsEmailValid(o.Email),
                $"{SupportOptions.SectionName}:Email must be a valid email address.")
            .ValidateOnStart();

        services.AddScoped<ISupportContactProvider, ConfiguredSupportContactProvider>();

        return services;
    }

    private static IServiceCollection AddIdentityModule(
        this IServiceCollection services,
        IConfiguration configuration,
        IHostEnvironment environment)
    {
        services.AddScoped<IUserRepository, UserRepository>();
        services.AddScoped<IAccountEraser, AccountEraser>();
        services.AddScoped<IOtpChallengeRepository, OtpChallengeRepository>();
        services.AddScoped<IRefreshTokenRepository, RefreshTokenRepository>();
        services.AddScoped<IUserProfileReadService, UserProfileReadService>();

        services.AddSingleton<IOtpCodeGenerator, OtpCodeGenerator>();
        services.AddSingleton<IPasswordHasher, Pbkdf2PasswordHasher>();

        services.AddOptions<LoginMethodsOptions>()
            .Bind(configuration.GetSection(LoginMethodsOptions.SectionName))
            .Validate(o => o.Otp || o.Password, $"{LoginMethodsOptions.SectionName}: enable at least one of Otp or Password.")
            .Validate(
                o => !o.AllowClaimingPasswordlessAccounts || environment.IsDevelopment(),
                $"{LoginMethodsOptions.SectionName}:AllowClaimingPasswordlessAccounts is allowed only in Development — " +
                "without OTP nothing proves the caller owns the number.")
            .ValidateOnStart();
        services.AddSingleton<ILoginMethods, ConfiguredLoginMethods>();

        services.AddOptions<GoogleSignInOptions>()
            .Bind(configuration.GetSection(GoogleSignInOptions.SectionName))
            .Validate(
                o => !o.Enabled || !string.IsNullOrWhiteSpace(o.ServerClientId),
                $"{GoogleSignInOptions.SectionName}:ServerClientId is required when Google sign-in is enabled.")
            .ValidateOnStart();
        services.AddHttpClient(GoogleIdTokenVerifier.HttpClientName, client => client.Timeout = TimeSpan.FromSeconds(10));
        services.AddSingleton<IGoogleIdTokenVerifier, GoogleIdTokenVerifier>();

        // "Forgot password" has its own switch and channel, independent of SMS code login below.
        services.Configure<PasswordResetOptions>(configuration.GetSection(PasswordResetOptions.SectionName));
        var passwordReset = configuration.GetSection(PasswordResetOptions.SectionName).Get<PasswordResetOptions>() ?? new PasswordResetOptions();
        if (!passwordReset.Enabled)
        {
            services.AddSingleton<IPasswordResetCodeSender, DisabledPasswordResetSender>();
        }
        else if (string.Equals(passwordReset.Channel, "Log", StringComparison.OrdinalIgnoreCase))
        {
            // Fail closed: this sender writes live codes to the log.
            if (!environment.IsDevelopment())
            {
                throw new InvalidOperationException($"{PasswordResetOptions.SectionName}:Channel 'Log' is allowed only in Development.");
            }

            services.AddSingleton<IPasswordResetCodeSender, LoggingPasswordResetSender>();
        }
        else if (string.Equals(passwordReset.Channel, "Sms", StringComparison.OrdinalIgnoreCase))
        {
            // Needs the real SMS sender below, so OTP login must be on with the MSG91 provider.
            var smsLoginMethods = configuration.GetSection(LoginMethodsOptions.SectionName).Get<LoginMethodsOptions>() ?? new LoginMethodsOptions();
            var smsDelivery = configuration.GetSection(OtpDeliveryOptions.SectionName).Get<OtpDeliveryOptions>() ?? new OtpDeliveryOptions();
            if (!smsLoginMethods.Otp || smsDelivery.Provider != OtpDeliveryProviders.Msg91)
            {
                throw new InvalidOperationException(
                    $"{PasswordResetOptions.SectionName}:Channel 'Sms' needs {LoginMethodsOptions.SectionName}:Otp=true and " +
                    $"{OtpDeliveryOptions.SectionName}:Provider='{OtpDeliveryProviders.Msg91}'.");
            }

            services.AddSingleton<IPasswordResetCodeSender, SmsPasswordResetSender>();
        }
        else if (string.Equals(passwordReset.Channel, "WhatsApp", StringComparison.OrdinalIgnoreCase)
            && configuration.GetSection(WhatsAppOptions.SectionName).Get<WhatsAppOptions>() is { IsConfigured: true })
        {
            services.AddSingleton<IPasswordResetCodeSender, WhatsAppPasswordResetSender>();
        }
        else
        {
            throw new InvalidOperationException(
                $"{PasswordResetOptions.SectionName}:Channel must be 'Sms', 'WhatsApp' (with {WhatsAppOptions.SectionName} configured) or, in Development, 'Log'.");
        }

        var loginMethods = configuration.GetSection(LoginMethodsOptions.SectionName).Get<LoginMethodsOptions>() ?? new LoginMethodsOptions();
        var otpDelivery = configuration.GetSection(OtpDeliveryOptions.SectionName).Get<OtpDeliveryOptions>() ?? new OtpDeliveryOptions();
        var useWidget = loginMethods.Otp && otpDelivery.Provider == OtpDeliveryProviders.Msg91Widget;
        if (!useWidget)
        {
            services.AddSingleton<IOtpWidget, NoOtpWidget>();
        }

        if (!loginMethods.Otp)
        {
            // OTP switched off: no SMS provider or secrets needed. Turn it back on once a DLT-registered sender exists.
            services.AddSingleton<IOtpSender, DisabledOtpSender>();
            return services;
        }

        switch (otpDelivery.Provider)
        {
            // Fail closed: the log sender prints live codes, so it must never be reachable outside a developer machine.
            case OtpDeliveryProviders.Log when environment.IsDevelopment():
                services.AddSingleton<IOtpSender, LoggingOtpSender>();
                break;

            case OtpDeliveryProviders.Log:
                throw new InvalidOperationException(
                    $"{OtpDeliveryOptions.SectionName}:Provider '{OtpDeliveryProviders.Log}' writes OTP codes to the log and is allowed only in " +
                    $"Development (current environment: '{environment.EnvironmentName}'). Configure a real SMS/WhatsApp provider.");

            case OtpDeliveryProviders.Msg91Widget:
                var widget = configuration.GetSection(Msg91Options.SectionName).Get<Msg91Options>() ?? new Msg91Options();
                if (!environment.IsDevelopment()
                    && (string.IsNullOrWhiteSpace(widget.AuthKey) || string.IsNullOrWhiteSpace(widget.WidgetId)
                        || string.IsNullOrWhiteSpace(widget.WidgetTokenAuth)))
                {
                    throw new InvalidOperationException(
                        $"{Msg91Options.SectionName}: AuthKey, WidgetId and WidgetTokenAuth are required for the OTP widget.");
                }

                services.Configure<Msg91Options>(configuration.GetSection(Msg91Options.SectionName));
                services.AddHttpClient(Msg91OtpSender.HttpClientName, c =>
                {
                    c.BaseAddress = new Uri("https://control.msg91.com");
                    c.Timeout = TimeSpan.FromSeconds(15);
                });
                services.AddSingleton<IOtpWidget, Msg91OtpWidget>();
                // The widget sends the codes; the server sends none.
                services.AddSingleton<IOtpSender, DisabledOtpSender>();
                break;

            case OtpDeliveryProviders.Msg91:
                var msg91 = configuration.GetSection(Msg91Options.SectionName).Get<Msg91Options>() ?? new Msg91Options();

                if (!environment.IsDevelopment() && string.IsNullOrWhiteSpace(msg91.AuthKey))
                    throw new InvalidOperationException(
                        $"{Msg91Options.SectionName}:AuthKey is required in non-Development environments.");

                if (environment.IsDevelopment() && string.IsNullOrWhiteSpace(msg91.AuthKey))
                {
                    // Dev fallback: no real key configured, write codes to the log so the flow still works locally.
                    services.AddSingleton<IOtpSender, LoggingOtpSender>();
                }
                else
                {
                    services.Configure<Msg91Options>(configuration.GetSection(Msg91Options.SectionName));
                    services.AddHttpClient(Msg91OtpSender.HttpClientName,
                        c => c.BaseAddress = new Uri("https://control.msg91.com"));
                    services.AddSingleton<IOtpSender, Msg91OtpSender>();
                }
                break;

            default:
                throw new InvalidOperationException(
                    $"Unknown {OtpDeliveryOptions.SectionName}:Provider '{otpDelivery.Provider}'.");
        }

        return services;
    }

    private static IServiceCollection AddPersistence(this IServiceCollection services, IConfiguration configuration)
    {
        services.AddOptions<DatabaseOptions>()
            .Bind(configuration.GetSection(DatabaseOptions.SectionName))
            .Validate(o => o.MaxRetryCount is >= 0 and <= 10, "Database:MaxRetryCount must be between 0 and 10.")
            .Validate(o => o.CommandTimeoutSeconds is > 0 and <= 300, "Database:CommandTimeoutSeconds must be between 1 and 300.")
            .ValidateOnStart();

        var connectionString = configuration.GetConnectionString(DatabaseOptions.ConnectionStringName);
        if (string.IsNullOrWhiteSpace(connectionString))
        {
            throw new InvalidOperationException(
                $"Connection string '{DatabaseOptions.ConnectionStringName}' is not configured. " +
                $"Set it with 'dotnet user-secrets set \"ConnectionStrings:{DatabaseOptions.ConnectionStringName}\" \"...\"' " +
                $"or the 'ConnectionStrings__{DatabaseOptions.ConnectionStringName}' environment variable.");
        }

        // One pooled data source shared by EF Core (writes) and Dapper (reads).
        services.AddNpgsqlDataSource(connectionString);

        services.AddScoped<SoftDeleteInterceptor>();
        services.AddScoped<AuditableEntityInterceptor>();
        services.AddScoped<DomainEventsToOutboxInterceptor>();

        services.AddDbContext<MolBhavDbContext>((serviceProvider, options) =>
        {
            var database = serviceProvider.GetRequiredService<IOptions<DatabaseOptions>>().Value;

            options.UseNpgsql(serviceProvider.GetRequiredService<NpgsqlDataSource>(), npgsql =>
            {
                npgsql.MigrationsAssembly(typeof(MolBhavDbContext).Assembly.GetName().Name);
                npgsql.MigrationsHistoryTable("__ef_migrations_history", Schemas.Platform);
                npgsql.EnableRetryOnFailure(database.MaxRetryCount);
                npgsql.CommandTimeout(database.CommandTimeoutSeconds);
            });

            // Order matters: soft-delete converts deletes to updates before auditing stamps them.
            options.AddInterceptors(
                serviceProvider.GetRequiredService<SoftDeleteInterceptor>(),
                serviceProvider.GetRequiredService<AuditableEntityInterceptor>(),
                serviceProvider.GetRequiredService<DomainEventsToOutboxInterceptor>());

            if (database.EnableSensitiveDataLogging)
            {
                options.EnableSensitiveDataLogging();
            }

            if (database.EnableDetailedErrors)
            {
                options.EnableDetailedErrors();
            }
        });

        services.AddScoped<IUnitOfWork>(serviceProvider => serviceProvider.GetRequiredService<MolBhavDbContext>());

        // Dapper: map snake_case columns onto PascalCase read models without per-query aliases.
        DefaultTypeMap.MatchNamesWithUnderscores = true;
        SqlMapper.AddTypeHandler(new DateOnlyTypeHandler());
        services.AddSingleton<IDbConnectionFactory, NpgsqlConnectionFactory>();

        services.AddHealthChecks()
            .AddDbContextCheck<MolBhavDbContext>("postgresql", tags: [ReadinessTag])
            .AddCheck<PendingMigrationsHealthCheck>("migrations", tags: [ReadinessTag]);

        return services;
    }

    private static IServiceCollection AddOutbox(this IServiceCollection services, IConfiguration configuration)
    {
        services.AddOptions<OutboxOptions>()
            .Bind(configuration.GetSection(OutboxOptions.SectionName))
            .Validate(o => o.PollingIntervalSeconds is >= 1 and <= 300, "Outbox:PollingIntervalSeconds must be between 1 and 300.")
            .Validate(o => o.BatchSize is >= 1 and <= 1000, "Outbox:BatchSize must be between 1 and 1000.")
            .Validate(o => o.MaxAttempts is >= 1 and <= 50, "Outbox:MaxAttempts must be between 1 and 50.")
            .ValidateOnStart();

        services.AddScoped<DomainEventDispatcher>();
        services.AddHostedService<OutboxProcessor>();

        return services;
    }

    private static IServiceCollection AddJwtAuthentication(this IServiceCollection services, IConfiguration configuration)
    {
        services.AddOptions<JwtOptions>()
            .Bind(configuration.GetSection(JwtOptions.SectionName))
            .Validate(o => !string.IsNullOrWhiteSpace(o.Issuer) && !string.IsNullOrWhiteSpace(o.Audience), "Jwt:Issuer and Jwt:Audience are required.")
            .Validate(
                o => Encoding.UTF8.GetByteCount(o.SigningKey ?? string.Empty) >= JwtOptions.MinimumSigningKeyBytes,
                $"Jwt:SigningKey must be at least {JwtOptions.MinimumSigningKeyBytes} bytes. Supply it via user-secrets or environment, never appsettings.")
            .Validate(o => o.AccessTokenLifetimeMinutes is >= 1 and <= 60, "Jwt:AccessTokenLifetimeMinutes must be between 1 and 60.")
            .Validate(o => o.RefreshTokenLifetimeDays is >= 1 and <= 90, "Jwt:RefreshTokenLifetimeDays must be between 1 and 90.")
            .Validate(o => o.ClockSkewSeconds is >= 0 and <= 300, "Jwt:ClockSkewSeconds must be between 0 and 300.")
            .ValidateOnStart();

        services.AddSingleton<IJwtTokenService, JwtTokenService>();

        services
            .AddAuthentication(JwtBearerDefaults.AuthenticationScheme)
            .AddJwtBearer();

        // Configure the bearer handler from the validated options instead of reading raw configuration twice.
        services.AddOptions<JwtBearerOptions>(JwtBearerDefaults.AuthenticationScheme)
            .Configure<IOptions<JwtOptions>>((bearer, jwtOptions) =>
            {
                var jwt = jwtOptions.Value;

                bearer.MapInboundClaims = false;
                bearer.RequireHttpsMetadata = true;
                bearer.SaveToken = false;
                bearer.TokenValidationParameters = new TokenValidationParameters
                {
                    ValidateIssuer = true,
                    ValidIssuer = jwt.Issuer,
                    ValidateAudience = true,
                    ValidAudience = jwt.Audience,
                    ValidateIssuerSigningKey = true,
                    IssuerSigningKey = JwtSigningKey.Create(jwt.SigningKey),
                    ValidAlgorithms = [JwtSigningKey.Algorithm],
                    ValidateLifetime = true,
                    RequireExpirationTime = true,
                    RequireSignedTokens = true,
                    ClockSkew = TimeSpan.FromSeconds(jwt.ClockSkewSeconds),
                    NameClaimType = MolBhavClaimTypes.Subject,
                    RoleClaimType = MolBhavClaimTypes.Role,
                };
            });

        return services;
    }
}
