require './lib/calculadora'
require 'rspec'

RSpec.describe Calculadora do
  before(:each) do
    @calc = Calculadora.new
  end

  it "soma dois números corretamente" do
    expect(@calc.soma(2, 3)).to eq(5)
  end

  it "subtrai dois números corretamente" do
    expect(@calc.subtrai(10, 4)).to eq(6)
  end

  it "multiplica dois números corretamente" do
    expect(@calc.multiplica(3, 4)).to eq(12)
  end

  it "divide dois números corretamente" do
    expect(@calc.divide(10, 2)).to eq(5.0)
  end

  it "levanta erro ao dividir por zero" do
    expect { @calc.divide(10, 0) }.to raise_error("Divisão por zero!")
  end
end
