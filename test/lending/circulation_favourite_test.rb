require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationFavouriteTest < Minitest::Test
  def test_ties_choose_smallest_numeric_id_regardless_of_order
    [[12, 2, 12, 2], [2, 12, 2, 12]].each do |log|
      original = log.dup
      assert_equal [2, 2], Circulation.favourite(log)
      assert_equal original, log
    end
  end

  def test_frequency_takes_precedence_over_id
    assert_equal [12, 3], Circulation.favourite([2, 2, 12, 12, 12])
  end

  def test_empty_log
    assert_nil Circulation.favourite([])
  end
end
