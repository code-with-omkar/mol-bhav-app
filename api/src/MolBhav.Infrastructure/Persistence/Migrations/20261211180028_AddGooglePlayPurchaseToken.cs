using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace MolBhav.Infrastructure.Persistence.Migrations
{
    /// <inheritdoc />
    public partial class AddGooglePlayPurchaseToken : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AddColumn<string>(
                name: "google_play_purchase_token",
                schema: "billing",
                table: "subscriptions",
                type: "character varying(512)",
                maxLength: 512,
                nullable: true);

            migrationBuilder.CreateIndex(
                name: "ix_subscriptions_google_play_purchase_token",
                schema: "billing",
                table: "subscriptions",
                column: "google_play_purchase_token",
                unique: true,
                filter: "google_play_purchase_token IS NOT NULL");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropIndex(
                name: "ix_subscriptions_google_play_purchase_token",
                schema: "billing",
                table: "subscriptions");

            migrationBuilder.DropColumn(
                name: "google_play_purchase_token",
                schema: "billing",
                table: "subscriptions");
        }
    }
}
