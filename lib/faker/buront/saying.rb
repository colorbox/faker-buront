module Faker
  module Buront
    class Saying
      attr_accessor :title, :body

      def initialize(title:, body:)
        self.title = title
        self.body = body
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