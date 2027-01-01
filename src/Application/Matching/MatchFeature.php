<?php

declare(strict_types=1);

namespace Cois\Plugin\EdVisit\Application\Matching;

/**
 * Features of the matcher (ADR 001). Keys of the stored contributions. `plausibility` (PZC × MTS diagram bonus) exists
 * since matcher 1.2.0 and only in pass 2 (ADR 001 amendment, ADR 003); {@see FeatureScorer} scores the others.
 */
enum MatchFeature: string
{
    case Time = 'time';
    case Gender = 'gender';
    case Age = 'age';
    case ArrivalRoute = 'arrival_route';
    case Physician = 'physician';
    case WorkAccident = 'work_accident';
    case Plausibility = 'plausibility';
}
