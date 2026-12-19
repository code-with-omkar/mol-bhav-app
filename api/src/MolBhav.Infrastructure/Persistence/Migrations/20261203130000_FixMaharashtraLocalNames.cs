using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace MolBhav.Infrastructure.Persistence.Migrations
{
    /// <summary>
    /// Maharashtra spelling fixes: private bazaars no longer repeat the word
    /// "market", and Raigad and Salasar are spelt correctly.
    /// </summary>
    public partial class FixMaharashtraLocalNames : Migration
    {
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.Sql("""
                UPDATE market.mandis t
                SET local_names = jsonb_build_object('hi', v.hi, 'mr', v.mr)
                FROM (VALUES
                    ('shree-sairaj-krushi-market-apmc', 'श्री साईराज कृषि मार्केट', 'श्री साईराज कृषी मार्केट'),
                    ('apmc-chandur-bazar', 'चांदूर बाज़ार मंडी', 'चांदूर बाजार समिती'),
                    ('shetkari-khushi-bazar-apmc', 'शेतकरी कृषि बाज़ार', 'शेतकरी कृषी बाजार'),
                    ('deulgaon-raja-balaji-agro-marketing-ef03', 'देऊलगांव राजा बालाजी एग्रो मार्केटिंग निजी बाज़ार', 'देऊळगाव राजा बालाजी ॲग्रो मार्केटिंग खाजगी बाजार'),
                    ('jaykissan-krushi-uttpan-khajgi-baza-4201', 'जयकिसान कृषि उपज निजी बाज़ार', 'जयकिसान कृषी उत्पन्न खाजगी बाजार'),
                    ('jawala-bajar-apmc', 'जवला बाज़ार मंडी', 'जवळा बाजार समिती'),
                    ('sant-namdev-krushi-bazar-apmc', 'संत नामदेव कृषि बाज़ार', 'संत नामदेव कृषी बाजार'),
                    ('shetkari-khajgi-bajar-apmc', 'शेतकरी निजी बाज़ार', 'शेतकरी खाजगी बाजार'),
                    ('premium-krushi-utpanna-bazar-apmc', 'प्रीमियम कृषि उपज बाज़ार', 'प्रीमियम कृषी उत्पन्न बाजार'),
                    ('shree-rameshwar-krushi-market-apmc', 'श्री रामेश्वर कृषि मार्केट', 'श्री रामेश्वर कृषी मार्केट'),
                    ('shree-salasar-krushi-bazar-dist-parbhani', 'श्री सालासर कृषि बाज़ार, ज़ि. परभणी', 'श्री सालासर कृषी बाजार, जि. परभणी'),
                    ('apmc-karjat-raigad', 'कर्जत (रायगड) मंडी', 'कर्जत (रायगड) बाजार समिती'),
                    ('sangli-phale-bhajipura-market-apmc', 'सांगली (फल, सब्ज़ी मंडी)', 'सांगली (फळे, भाजीपाला मार्केट)'),
                    ('krushna-krishi-bazar-apmc', 'कृष्णा कृषि बाज़ार', 'कृष्णा कृषी बाजार'),
                    ('ramdev-krushi-bazaar-apmc', 'रामदेव कृषि बाज़ार', 'रामदेव कृषी बाजार'),
                    ('shekari-krushi-khajgi-bazar-apmc', 'शेतकरी कृषि निजी बाज़ार', 'शेतकरी कृषी खाजगी बाजार')
                ) AS v(code, hi, mr)
                WHERE t.code = v.code;
                """);

            migrationBuilder.Sql("""
                UPDATE market.districts t
                SET local_names = jsonb_set(t.local_names, '{hi}', to_jsonb('रायगड'::text))
                WHERE t.name = 'Raigad' AND t.state_id = (SELECT s.id FROM market.states s WHERE s.code = 'MH');
                """);
        }

        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.Sql("""
                UPDATE market.mandis t
                SET local_names = jsonb_build_object('hi', v.hi, 'mr', v.mr)
                FROM (VALUES
                    ('shree-sairaj-krushi-market-apmc', 'श्री साईराज कृषि मार्केट मंडी', 'श्री साईराज कृषी मार्केट बाजार समिती'),
                    ('apmc-chandur-bazar', 'चांदूर बाज़ार मंडी', 'चांदूर बाजार बाजार समिती'),
                    ('shetkari-khushi-bazar-apmc', 'शेतकरी कृषि बाज़ार मंडी', 'शेतकरी कृषी बाजार बाजार समिती'),
                    ('deulgaon-raja-balaji-agro-marketing-ef03', 'देऊलगांव राजा बालाजी एग्रो मार्केटिंग निजी बाज़ार मंडी', 'देऊळगाव राजा बालाजी ॲग्रो मार्केटिंग खाजगी बाजार बाजार समिती'),
                    ('jaykissan-krushi-uttpan-khajgi-baza-4201', 'जयकिसान कृषि उपज निजी बाज़ार मंडी', 'जयकिसान कृषी उत्पन्न खाजगी बाजार बाजार समिती'),
                    ('jawala-bajar-apmc', 'जवला बाज़ार मंडी', 'जवळा बाजार बाजार समिती'),
                    ('sant-namdev-krushi-bazar-apmc', 'संत नामदेव कृषि बाज़ार मंडी', 'संत नामदेव कृषी बाजार बाजार समिती'),
                    ('shetkari-khajgi-bajar-apmc', 'शेतकरी निजी बाज़ार मंडी', 'शेतकरी खाजगी बाजार बाजार समिती'),
                    ('premium-krushi-utpanna-bazar-apmc', 'प्रीमियम कृषि उपज बाज़ार मंडी', 'प्रीमियम कृषी उत्पन्न बाजार बाजार समिती'),
                    ('shree-rameshwar-krushi-market-apmc', 'श्री रामेश्वर कृषि मार्केट मंडी', 'श्री रामेश्वर कृषी मार्केट बाजार समिती'),
                    ('shree-salasar-krushi-bazar-dist-parbhani', 'श्री सालासर कृषि बाज़ार, ज़ि. परभणी', 'श्री सालासार कृषी बाजार, जि. परभणी'),
                    ('apmc-karjat-raigad', 'कर्जत (रायगढ़) मंडी', 'कर्जत (रायगड) बाजार समिती'),
                    ('sangli-phale-bhajipura-market-apmc', 'सांगली (फल, सब्ज़ी मंडी) मंडी', 'सांगली (फळे, भाजीपाला मार्केट) बाजार समिती'),
                    ('krushna-krishi-bazar-apmc', 'कृष्णा कृषि बाज़ार मंडी', 'कृष्णा कृषी बाजार बाजार समिती'),
                    ('ramdev-krushi-bazaar-apmc', 'रामदेव कृषि बाज़ार मंडी', 'रामदेव कृषी बाजार बाजार समिती'),
                    ('shekari-krushi-khajgi-bazar-apmc', 'शेतकरी कृषि निजी बाज़ार मंडी', 'शेतकरी कृषी खाजगी बाजार बाजार समिती')
                ) AS v(code, hi, mr)
                WHERE t.code = v.code;
                """);

            migrationBuilder.Sql("""
                UPDATE market.districts t
                SET local_names = jsonb_set(t.local_names, '{hi}', to_jsonb('रायगढ़'::text))
                WHERE t.name = 'Raigad' AND t.state_id = (SELECT s.id FROM market.states s WHERE s.code = 'MH');
                """);
        }
    }
}
