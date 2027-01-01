<?php

declare(strict_types=1);

namespace Cois\Plugin\EdVisit\Application\Contract;

use Cois\Plugin\EdVisit\Application\Curation\CurationState;

/**
 * Reads the MTS catalog and the plausibility problem areas for the curation package.
 */
interface CurationStateReaderInterface
{
    public function state(): CurationState;
}
