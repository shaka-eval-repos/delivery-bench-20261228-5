# frozen_string_literal: true

require 'minitest/autorun'
require_relative '../lib/receiver'

class ReceiverTest < Minitest::Test
  def test_complete_records_are_delivered_once_before_a_partial_record
    ids = []
    receiver = Receiver.new { |id| ids << id }

    receiver.receive('')
    receiver.receive(%({"id":"a"}\n{"id":))
    assert_equal %w[a], ids

    receiver.receive(%("b"}\n{"id":"c"}\n{"id":"d))
    assert_equal %w[a b c], ids

    receiver.receive(%("}\n))
    assert_equal %w[a b c d], ids
  end
end
