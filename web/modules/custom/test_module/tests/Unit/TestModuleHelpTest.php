<?php

namespace Drupal\Tests\test_module\Unit;

use Drupal\Tests\UnitTestCase;
use Drupal\Core\Routing\RouteMatchInterface;

/**
 * Unit tests for test_module.module hook implementations.
 *
 * @group test_module
 */
class TestModuleHelpTest extends UnitTestCase {
  /**
   * {@inheritdoc}
   */
  protected function setUp(): void {
    parent::setUp();
    require_once dirname(__DIR__, 2) . '/test_module.module';
  }

  /**
   * Tests that hook_help returns a render array for the module's help route.
   */
  public function testHelpReturnsRenderArrayForKnownRoute(): void {
    $route_match = $this->createMock(RouteMatchInterface::class);

    $result = test_module_help('help.page.test_module', $route_match);

    $this->assertIsArray($result, 'Result should be a render array.');
    $this->assertArrayHasKey('#markup', $result, 'Render array must have a #markup key.');
    $this->assertSame('This is a test module to verify custom module functionality.', $result['#markup'], 'The #markup should contain the expected help text.');
  }

  /**
   * Tests that hook_help returns NULL for routes it does not handle.
   */
  public function testHelpReturnsNullForUnknownRoute(): void {
    $route_match = $this->createMock(RouteMatchInterface::class);

    $result = test_module_help('some.other.route', $route_match);

    $this->assertNull($result, 'Help should return NULL for unrecognised routes.');
  }
}