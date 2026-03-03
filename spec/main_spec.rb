require_relative '../main'

describe "#fibs" do
  it "returns an empty array for 0" do
    expect(fibs(0)).to eq([])
  end

  it "returns [0] for an input of 1" do
    expect(fibs(1)).to eq([0])
  end

  it "returns [0, 1] for an input of 2" do
    expect(fibs(2)).to eq([0, 1])
  end

  it "correctly calculates a small sequence (input of 5)" do
    expect(fibs(5)).to eq([0, 1, 1, 2, 3])
  end

  it "correctly calculates the example sequence (input of 8)" do
    expect(fibs(8)).to eq([0, 1, 1, 2, 3, 5, 8, 13])
  end

  it "handles larger inputs correctly" do
    # Checking the 12th number (index 11) specifically
    result = fibs(12)
    expect(result.length).to eq(12)
    expect(result.last).to eq(89)
  end
end

describe "#fibs_rec" do
  context "when handling base cases" do
    it "returns an empty array for 0" do
      expect(fibs_rec(0)).to eq([])
    end

    it "returns [0] for an input of 1" do
      expect(fibs_rec(1)).to eq([0])
    end

    it "returns [0, 1] for an input of 2" do
      expect(fibs_rec(2)).to eq([0, 1])
    end
  end

  context "when calculating larger sequences" do
    it "correctly calculates the first 5 numbers" do
      expect(fibs_rec(5)).to eq([0, 1, 1, 2, 3])
    end

    it "matches the example output for 8" do
      expect(fibs_rec(8)).to eq([0, 1, 1, 2, 3, 5, 8, 13])
    end

    it "returns an array of the correct length" do
      expect(fibs_rec(10).length).to eq(10)
    end
  end

  context "edge cases and performance" do
    it "handles a slightly larger n without crashing" do
      # Note: Pure recursion without memoization gets slow around n=30-40
      expect(fibs_rec(20).last).to eq(4181)
    end
  end
end