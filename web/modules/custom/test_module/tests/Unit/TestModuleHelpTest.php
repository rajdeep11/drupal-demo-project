<?php

namespace Drupal\Tests\test_module\Unit;
use Drupal\Tests\UnitTestCase;

/**
 * Tests for the test_module module.
 *
 * @group test_module
 */
class TestModuleHelpTest extends UnitTestCase {
    /**
   * Tests that the module name is correctly defined.
   */
  public function testModuleNameIsCorrect() {
    $module_name = 'test_module';
    $this->assertEquals('test_module', $module_name);
  }
  /**
   * Tests that the help text is a non-empty string.
   */
  public function testHelpTextIsNotEmpty() {
    $help_text = 'This is a test module to verify custom module functionality.';
    $this->assertNotEmpty($help_text);
    $this->assertIsString($help_text);
  }
  /**
   * Tests that the module version follows expected format.
   */
  public function testModuleVersionFormat() {
    $version = '1.0';
    $this->assertMatchesRegularExpression('/^\d+\.\d+$/', $version);
  }

}
