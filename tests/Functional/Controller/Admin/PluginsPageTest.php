<?php

declare(strict_types=1);

namespace Cois\Plugin\EdVisit\Tests\Functional\Controller\Admin;

use App\User\Domain\Factory\UserFactory;
use Symfony\Bundle\FrameworkBundle\Test\WebTestCase;
use Symfony\Component\HttpFoundation\Request;
use Zenstruck\Foundry\Attribute\ResetDatabase;

/**
 * The page "Plugins" of the application lists the installed package with its plugin key and a compatible plugin API, and
 * counts no ED visit data as data without a plugin.
 */
#[ResetDatabase]
final class PluginsPageTest extends WebTestCase
{
    public function testTheAdministratorSeesThePluginAsInstalledAndCompatible(): void
    {
        $client = self::createClient();
        $client->loginUser(UserFactory::new()->asAdmin()->create());

        $client->request(Request::METHOD_GET, '/admin/operations/plugins');

        self::assertResponseIsSuccessful();
        self::assertSelectorTextSame('[data-plugin="nplhse/cois-ed-visit"] [data-testid="plugin-key"]', 'ed_visit');
        self::assertSelectorTextSame('[data-plugin="nplhse/cois-ed-visit"] [data-testid="plugin-compatibility"] .badge', 'compatible');
        self::assertSelectorNotExists('[data-kpi-card="plugins_without_plugin"]');
    }
}
