module Faker
  module Buront
    Saying = Data.define(:title, :body, :key) do
      def initialize(title:, body:, key: nil)
        super
      end

      def to_s
        oneline
      end

      def reply?
        REPLY_KEY_PATTERN.match?(key.to_s)
      end

      def body_array
        body.split("\n").reject { |line| line.strip.empty? }
      end

      def oneline
        body_array.join
      end

      def random_body_oneline(random: Random)
        body_array.sample(random: random)
      end
    end
  end
end