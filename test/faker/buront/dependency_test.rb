require 'test_helper'

class Faker::Buront::DependencyTest < Minitest::Test
  def test_gem_has_no_runtime_dependencies
    gemspec = Gem::Specification.load(File.expand_path('../../../faker-buront.gemspec', __dir__))

    assert_empty(gemspec.runtime_dependencies)
  end

  def test_keys_are_symbols
    Faker::Buront.keys.each { |key| assert_kind_of(Symbol, key) }
  end
end
