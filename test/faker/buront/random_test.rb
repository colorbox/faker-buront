require 'test_helper'

class Faker::Buront::RandomTest < Minitest::Test
  def teardown
    Faker::Buront.random = nil
  end

  def test_same_seed_returns_same_results
    assert_equal(draw(42), draw(42))
  end

  def test_different_seeds_return_different_results
    refute_equal(draw(1), draw(2))
  end

  def test_part_of_saying_follows_the_seed
    Faker::Buront.random = Random.new(42)
    first = Array.new(10) { Faker::Buront.part_of_saying(:ls_reliability) }
    Faker::Buront.random = Random.new(42)
    second = Array.new(10) { Faker::Buront.part_of_saying(:ls_reliability) }

    assert_equal(first, second)
  end

  def test_nil_goes_back_to_default_generator
    Faker::Buront.random = Random.new(42)
    Faker::Buront.random = nil

    assert_same(Random, Faker::Buront.random)
    assert_kind_of(String, Faker::Buront.random_saying)
  end

  private

  def draw(seed)
    Faker::Buront.random = Random.new(seed)
    Array.new(10) do
      [Faker::Buront.random_saying, Faker::Buront.random_saying_title, Faker::Buront.random_part_of_saying]
    end
  end
end
