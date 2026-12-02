require 'test_helper'

class Faker::Buront::ThreadTest < Minitest::Test
  def test_thread_returns_saying_followed_by_replies
    assert_equal(%i[modesty modesty_res modesty_res2], Faker::Buront.thread(:modesty).map(&:key))
    assert_equal(%i[real_story real_story_res real_story_res2 real_story_res3],
                 Faker::Buront.thread('real_story').map(&:key))
  end

  def test_thread_of_reply_key_returns_whole_thread
    assert_equal(Faker::Buront.thread(:modesty), Faker::Buront.thread(:modesty_res2))
  end

  def test_thread_without_replies_returns_only_the_saying
    assert_equal([Faker::Buront.whole_saying(:rage)], Faker::Buront.thread(:rage))
  end

  def test_thread_with_unknown_key_raises_key_error
    assert_raises(KeyError) { Faker::Buront.thread(:no_such_key) }
  end

  def test_every_reply_belongs_to_a_thread
    Faker::Buront.keys.grep(Faker::Buront::REPLY_KEY_PATTERN).each do |key|
      assert_includes(Faker::Buront.thread(key).map(&:key), key)
    end
  end

  def test_reply_predicate
    assert(Faker::Buront.whole_saying(:modesty_res).reply?)
    assert(Faker::Buront.whole_saying(:modesty_res2).reply?)
    refute(Faker::Buront.whole_saying(:modesty).reply?)
    refute(Faker::Buront::Saying.new(title: 't', body: 'b').reply?)
  end

  def test_random_sayings_can_exclude_replies
    reply_keys = Faker::Buront.keys.grep(Faker::Buront::REPLY_KEY_PATTERN)
    reply_titles = reply_keys.map { |key| Faker::Buront.saying_title(key) }
    reply_bodies = reply_keys.map { |key| Faker::Buront.saying(key) }

    200.times do
      refute(Faker::Buront.random_whole_saying(include_replies: false).reply?)
      refute_includes(reply_titles, Faker::Buront.random_saying_title(include_replies: false))
      refute_includes(reply_bodies, Faker::Buront.random_saying(include_replies: false))
      assert_kind_of(String, Faker::Buront.random_part_of_saying(include_replies: false))
    end
  end

  def test_replies_are_candidates_by_default
    refute_empty(Faker::Buront.keys.grep(Faker::Buront::REPLY_KEY_PATTERN))
    assert_kind_of(Faker::Buront::Saying, Faker::Buront.random_whole_saying)
  end
end
