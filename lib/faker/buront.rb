require 'active_support/core_ext/hash/keys'
require 'yaml'
require 'faker/buront/version'
require 'faker/buront/saying'

module Faker
  module Buront
    # Misspelled keys that keep working as aliases of the corrected ones.
    KEY_ALIASES = {
      siily_fooly: :silly_fooly,
      everyone_pay_attension: :everyone_pay_attention,
      guratton_swift: :gratton_swift
    }.freeze

    # Replies to a saying are stored as "<key>_res", "<key>_res2", ...
    REPLY_KEY_PATTERN = /_res(\d*)\z/

    def self.random_part_of_saying(include_replies: true)
      random_whole_saying(include_replies: include_replies).body_array.sample
    end

    def self.random_saying_title(include_replies: true)
      random_whole_saying(include_replies: include_replies).title
    end

    def self.random_saying(include_replies: true)
      random_whole_saying(include_replies: include_replies).oneline
    end

    def self.random_whole_saying(include_replies: true)
      random_title = (include_replies ? keys : keys.grep_v(REPLY_KEY_PATTERN)).sample
      whole_saying(random_title)
    end

    def self.part_of_saying(key)
      whole_saying(key).random_body_oneline
    end

    def self.saying_title(key)
      whole_saying(key).title
    end

    def self.saying(key)
      whole_saying(key).oneline
    end

    def self.whole_saying(key)
      key = canonical_key(key)
      entry = saying_hash.fetch(key)
      Faker::Buront::Saying.new(title: entry[:title], body: entry[:body], key: key)
    end

    def self.keys
      saying_hash.keys
    end

    # Returns the original saying followed by its replies, in order.
    # A reply key returns the thread it belongs to.
    def self.thread(key)
      root = whole_saying(canonical_key(key).to_s.sub(REPLY_KEY_PATTERN, ''))
      reply_keys = keys.select { |k| k != root.key && k.to_s.sub(REPLY_KEY_PATTERN, '') == root.key.to_s }
      [root, *reply_keys.sort_by { |k| k[REPLY_KEY_PATTERN, 1].to_i }.map { |k| whole_saying(k) }]
    end

    def self.canonical_key(key)
      key = key.to_sym if key.respond_to?(:to_sym)
      KEY_ALIASES.fetch(key, key)
    end
    private_class_method :canonical_key

    def self.saying_hash
      saying_file = "#{File.dirname(__FILE__)}/../../config/saying.yml"
      @saying_hash ||= YAML.load_file(saying_file).deep_symbolize_keys
    end
    private_class_method :saying_hash
  end
end
