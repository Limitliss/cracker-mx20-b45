require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationRepeatBorrowersTest < Minitest::Test
  def test_two_loans_qualify_and_results_are_unique_and_sorted
    log = [9, 4, 9, 2, 4, 4, 7, 2].freeze
    assert_equal [2, 4, 9], Circulation.repeat_borrowers(log)
    assert_equal [9, 4, 9, 2, 4, 4, 7, 2], log
  end

  def test_no_repeat_borrowers
    assert_equal [], Circulation.repeat_borrowers([])
    assert_equal [], Circulation.repeat_borrowers([3, 1, 2])
  end
end
