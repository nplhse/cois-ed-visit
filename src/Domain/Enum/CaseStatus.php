<?php

declare(strict_types=1);

namespace Cois\Plugin\EdVisit\Domain\Enum;

/**
 * Administrative `case_status` of the `ed_visit` exchange format.
 */
enum CaseStatus: string
{
    case Outpatient = 'outpatient';
    case Inpatient = 'inpatient';
    case PreInpatient = 'pre_inpatient';
    case PostInpatient = 'post_inpatient';
}
