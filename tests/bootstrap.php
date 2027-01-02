<?php

declare(strict_types=1);

// The plugin tests run in the kernel of the application (its ADR 057): APP names its folder, by default ../.. (the
// plugin inside the application repository).
$application = getenv('APP') ?: \dirname(__DIR__, 3);
if (!is_file($application.'/tests/bootstrap.php')) {
    throw new RuntimeException(\sprintf('No application in "%s". Set APP to the folder of Collaborative IVENA Statistics.', $application));
}

require $application.'/tests/bootstrap.php';

// Composer loads the autoload-dev section of the root package only, which is the application here.
/** @var Composer\Autoload\ClassLoader $loader */
$loader = require $application.'/vendor/autoload.php';
$loader->addPsr4('Cois\\Plugin\\EdVisit\\Tests\\', __DIR__);
