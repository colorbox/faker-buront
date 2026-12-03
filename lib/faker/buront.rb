require 'active_support/core_ext/hash/keys'
require 'yaml'
require 'faker/buront/version'
require 'faker/buront/saying'

module Faker
  module Buront
    def self.random_part_of_saying
      random_whole_saying.random_body_oneline(random: random)
    end

    def self.random_saying_title
      random_whole_saying.title
    end

    def self.random_saying
      random_whole_saying.oneline
    end

    def self.random_whole_saying
      random_title = keys.sample(random: random)
      whole_saying(random_title)
    end

    def self.part_of_saying(key)
      whole_saying(key).random_body_oneline(random: random)
    end

    def self.saying_title(key)
      whole_saying(key).title
    end

    def self.saying(key)
      whole_saying(key).oneline
    end

    def self.whole_saying(key)
      entry = saying_hash.fetch(key.respond_to?(:to_sym) ? key.to_sym : key)
      Faker::Buront::Saying.new(title: entry[:title].dup, body: entry[:body].dup)
    end

    # Set a seeded generator (e.g. Random.new(42)) to get reproducible results.
    # Setting nil goes back to the default generator.
    def self.random=(random)
      @random = random
    end

    def self.random
      @random || Random
    end

    def self.keys
      saying_hash.keys
    end

    def self.saying_hash
      saying_file = "#{File.dirname(__FILE__)}/../../config/saying.yml"
      @saying_hash ||= YAML.load_file(saying_file).deep_symbolize_keys
    end
    private_class_method :saying_hash
  end
end
