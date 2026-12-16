# frozen_string_literal: true

RSpec.describe Onebox::Engine::SketchUp3dwhOnebox do
  let(:id) { "u2b6b1a2c-1d2e-4f3a-9b8c-7d6e5f4a3b2c" }
  let(:link) { "https://3dwarehouse.sketchup.com/model/#{id}" }
  let(:entity_url) { "https://3dwarehouse.sketchup.com/3dw/GetEntity?id=#{id}" }

  it "shows the model thumbnail as the placeholder" do
    stub_request(:get, entity_url).to_return(
      status: 200,
      body: {
        binaryNames: ["lt"],
        binaries: {
          lt: {
            url: "https://example.com/thumbnail.png",
          },
        },
      }.to_json,
    )

    expect(described_class.new(link).placeholder_html).to include(
      "https://example.com/thumbnail.png",
    )
  end

  it "falls back to the embed when the model cannot be fetched" do
    stub_request(:get, entity_url).to_return(status: 500)

    expect(described_class.new(link).placeholder_html).to include("embed.html?mid=#{id}")
  end
end
