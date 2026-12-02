require 'test_helper'

class Faker::Buront::SayingTest < Minitest::Test
  def test_title_and_body_are_required
    assert_raises(ArgumentError) { Faker::Buront::Saying.new }
    assert_raises(ArgumentError) { Faker::Buront::Saying.new(title: 't') }
    assert_raises(ArgumentError) { Faker::Buront::Saying.new(body: 'b') }
  end

  def test_new_with_title_and_body
    saying = Faker::Buront::Saying.new(title: 't', body: "a\nb")

    assert_equal('t', saying.title)
    assert_equal("a\nb", saying.body)
    assert_equal(%w[a b], saying.body_array)
    assert_equal('ab', saying.oneline)
  end

  def test_key_is_optional
    assert_nil(Faker::Buront::Saying.new(title: 't', body: 'b').key)
    assert_equal(:k, Faker::Buront::Saying.new(title: 't', body: 'b', key: :k).key)
  end

  def test_whole_saying_knows_its_key
    assert_equal(:rage, Faker::Buront.whole_saying('rage').key)
    Faker::Buront.keys.each { |key| assert_equal(key, Faker::Buront.whole_saying(key).key) }
    assert_includes(Faker::Buront.keys, Faker::Buront.random_whole_saying.key)
  end

  def test_to_s_is_oneline
    saying = Faker::Buront::Saying.new(title: 't', body: "a\nb")

    assert_equal('ab', saying.to_s)
    assert_equal('ab', "#{saying}")
  end

  def test_saying_is_immutable
    saying = Faker::Buront.whole_saying(:rage)

    assert_predicate(saying, :frozen?)
    refute_respond_to(saying, :title=)
    refute_respond_to(saying, :body=)
  end

  def test_sayings_with_same_content_are_equal
    assert_equal(Faker::Buront.whole_saying(:rage), Faker::Buront.whole_saying(:rage))
  end
end
