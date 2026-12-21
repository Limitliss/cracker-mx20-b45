require 'minitest/autorun'
require_relative '../../lending/catalog'

class CatalogChecksumTest < Minitest::Test
  def test_valid_checksum_uses_weight_one_on_leftmost_digit
    assert Catalog.checksum?('9780306406157'.freeze)
  end

  def test_rejects_checksum_valid_only_with_reversed_weights
    refute Catalog.checksum?('9780306406159'.freeze)
  end

  def test_every_check_digit_for_a_fixed_prefix
    (0..9).each do |digit|
      assert_equal digit == 7, Catalog.checksum?("978030640615#{digit}")
    end
  end
end
