using System.Net.Mime;
using Asp.Versioning;
using MediatR;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using MolBhav.Api.Contracts;
using MolBhav.Api.Setup;
using MolBhav.Application.Abstractions.HomeBanners;
using MolBhav.Application.Features.Catalog.Models;
using MolBhav.Application.Features.HomeBanners;
using MolBhav.Domain.HomeBanners;

namespace MolBhav.Api.Controllers.V1;

/// <summary>
/// The picture carousel at the top of Home: ads and information posts an admin uploads. Users read the active banners;
/// the pictures are public (the app loads them as plain images); only an admin can add, change or remove banners.
/// </summary>
[ApiVersion("1.0")]
[Route("api/v{version:apiVersion}/home-banners")]
public sealed class HomeBannersController(ISender sender, IHomeBannerRepository banners) : ApiControllerBase(sender)
{
    /// <summary>Banners users see, in order, with the shape they share.</summary>
    [HttpGet]
    [ProducesResponseType<ApiResponse<HomeBannersResponse>>(StatusCodes.Status200OK)]
    public async Task<IActionResult> Get(CancellationToken cancellationToken) =>
        OkEnvelope(await Sender.Send(new GetHomeBannersQuery(), cancellationToken));

    /// <summary>A banner's picture. Public and cacheable; its address changes when the picture does.</summary>
    [HttpGet("{id:guid}/image")]
    [AllowAnonymous]
    [ProducesResponseType(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status404NotFound)]
    public async Task<IActionResult> GetImage(Guid id, CancellationToken cancellationToken)
    {
        var image = await banners.GetImageAsync(id, cancellationToken);
        if (image is null)
        {
            return NotFound();
        }

        Response.Headers.CacheControl = "public, max-age=86400";
        return File(image.Data, image.ContentType);
    }

    /// <summary>Admin: every banner, including hidden ones, with their notes.</summary>
    [HttpGet("admin")]
    [Authorize(Policy = AuthorizationPolicies.Admin)]
    [ProducesResponseType<ApiResponse<HomeBannersResponse>>(StatusCodes.Status200OK)]
    public async Task<IActionResult> GetForEditing(CancellationToken cancellationToken) =>
        OkEnvelope(await Sender.Send(new GetHomeBannersQuery(ForAdmin: true), cancellationToken));

    /// <summary>Admin: add a banner (JPG, PNG or WebP, up to 1 MB).</summary>
    [HttpPost]
    [Authorize(Policy = AuthorizationPolicies.Admin)]
    [Consumes("multipart/form-data")]
    [RequestSizeLimit(UploadRequestLimitBytes)]
    [RequestFormLimits(MultipartBodyLengthLimit = UploadRequestLimitBytes)]
    [ProducesResponseType<ApiResponse<CreatedResponse>>(StatusCodes.Status201Created)]
    [ProducesResponseType<ValidationProblemDetails>(StatusCodes.Status400BadRequest, MediaTypeNames.Application.ProblemJson)]
    public async Task<IActionResult> Create(
        IFormFile file,
        [FromForm] string? title,
        [FromForm] HomeBannerKind kind,
        [FromForm] string? linkUrl,
        [FromForm] int sortOrder,
        CancellationToken cancellationToken)
    {
        ArgumentNullException.ThrowIfNull(file);
        if (file.Length is 0 or > HomeBanner.MaxImageBytes)
        {
            return ToProblem(Domain.Common.Results.Error.Validation("HomeBanner.ImageTooLarge", "The picture must be between 1 byte and 1 MB."));
        }

        using var buffer = new MemoryStream((int)file.Length);
        await file.CopyToAsync(buffer, cancellationToken);
        var command = new CreateHomeBannerCommand(buffer.ToArray(), file.ContentType, title, kind, linkUrl, sortOrder);
        return CreatedEnvelope(await Sender.Send(command, cancellationToken), $"{Request.PathBase}/api/v1/home-banners/admin");
    }

    /// <summary>Admin: change a banner's type, link, order or visibility.</summary>
    [HttpPut("{id:guid}")]
    [Authorize(Policy = AuthorizationPolicies.Admin)]
    [Consumes(MediaTypeNames.Application.Json)]
    [ProducesResponseType(StatusCodes.Status204NoContent)]
    [ProducesResponseType<ProblemDetails>(StatusCodes.Status404NotFound, MediaTypeNames.Application.ProblemJson)]
    public async Task<IActionResult> Update(Guid id, [FromBody] UpdateHomeBannerRequest request, CancellationToken cancellationToken) =>
        NoContentOrProblem(await Sender.Send(
            new UpdateHomeBannerCommand(id, request.Title, request.Kind, request.LinkUrl, request.SortOrder, request.IsActive),
            cancellationToken));

    /// <summary>Admin: set the one shape (<c>16:9</c>, <c>3:1</c>, <c>4:3</c> or <c>1:1</c>) every banner uses.</summary>
    [HttpPut("ratio")]
    [Authorize(Policy = AuthorizationPolicies.Admin)]
    [Consumes(MediaTypeNames.Application.Json)]
    [ProducesResponseType(StatusCodes.Status204NoContent)]
    public async Task<IActionResult> SetRatio([FromBody] SetHomeBannerRatioRequest request, CancellationToken cancellationToken) =>
        NoContentOrProblem(await Sender.Send(new SetHomeBannerRatioCommand(request.AspectRatio), cancellationToken));

    /// <summary>Admin: remove a banner.</summary>
    [HttpDelete("{id:guid}")]
    [Authorize(Policy = AuthorizationPolicies.Admin)]
    [ProducesResponseType(StatusCodes.Status204NoContent)]
    [ProducesResponseType<ProblemDetails>(StatusCodes.Status404NotFound, MediaTypeNames.Application.ProblemJson)]
    public async Task<IActionResult> Delete(Guid id, CancellationToken cancellationToken) =>
        NoContentOrProblem(await Sender.Send(new DeleteHomeBannerCommand(id), cancellationToken));

    /// <summary>1 MB picture plus multipart overhead.</summary>
    private const long UploadRequestLimitBytes = 2 * 1024 * 1024;
}
