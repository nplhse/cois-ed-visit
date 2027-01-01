<?php

declare(strict_types=1);

// Rector with the rules of the application (its ADR 057), only for the plugin's own code. Runs in the folder of the
// application with the plugin in plugins/ed-visit, see the Makefile.

use Rector\Config\RectorConfig;

/** @var Closure(RectorConfig): void $rules */
$rules = require dirname(__DIR__, 2).'/rector.php';

return static function (RectorConfig $rectorConfig) use ($rules): void {
    $rules($rectorConfig);

    $rectorConfig->paths([__DIR__.'/config', __DIR__.'/src', __DIR__.'/tests']);
    $entities = __DIR__.'/src/Domain/Entity/*';
    $rectorConfig->skip([
        Rector\Php80\Rector\Class_\ClassPropertyAssignToConstructorPromotionRector::class => [$entities],
        Rector\Php81\Rector\Property\ReadOnlyPropertyRector::class => [$entities],
        Rector\TypeDeclaration\Rector\Property\TypedPropertyFromAssignsRector::class => [$entities],
    ]);
};
