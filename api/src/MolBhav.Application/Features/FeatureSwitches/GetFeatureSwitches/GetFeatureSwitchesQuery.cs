using MolBhav.Application.Abstractions.Messaging;
using MolBhav.Application.Features.FeatureSwitches.Models;

namespace MolBhav.Application.Features.FeatureSwitches.GetFeatureSwitches;

/// <summary>Every feature with its on/off state; one nobody has changed has its default.</summary>
public sealed record GetFeatureSwitchesQuery : IQuery<IReadOnlyList<FeatureSwitchResponse>>;
