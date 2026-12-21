require "./spec_helper"

describe Ara3479 do
  it "calculates the deterministic demo" do
    r = Ara3479.demo
    r[0].should be_close(0.75, 0.01)
    r[1].should be_close(2.8125, 0.01)
    r[2].should be_close(9.0, 0.01)
    r[3].should be_close(12.0, 0.01)
  end

  it "applies the variant factor" do
    Ara3479.calculate(3.0, 15.0, 16.0, 20.0, 3)[0].should be_close(1.0875, 0.01)
  end

  it "rejects negative inputs and bad variants" do
    expect_raises(ArgumentError) { Ara3479.calculate(-1.0, 1.0, 1.0, 1.0) }
    expect_raises(ArgumentError) { Ara3479.calculate(1.0, 1.0, 1.0, 1.0, 9) }
  end

  it "serves a trilingual page (EN default, PT, ES) with a saved preference" do
    page = Ara3479::PAGE
    page.should contain(%("en"))
    page.should contain(%("pt"))
    page.should contain(%("es"))
    page.should contain("localStorage")
    page.should contain("data-lang=\"pt\"")
    page.should contain("data-lang=\"es\"")
    page.should contain(Ara3479::NAME_PT)
    page.should contain(Ara3479::NAME_ES)
  end

  it "ships three linked READMEs" do
    File.read("README.md").should contain("README.pt-BR.md")
    File.read("README.md").should contain("README.es.md")
    File.exists?("README.pt-BR.md").should be_true
    File.exists?("README.es.md").should be_true
  end

  it "renders a deterministic chart" do
    Ara3479.grafico_svg.should eq(Ara3479.grafico_svg)
    Ara3479.grafico_svg.should contain("<svg")
  end
end
