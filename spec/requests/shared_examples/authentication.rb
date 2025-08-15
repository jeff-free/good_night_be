RSpec.shared_examples "unauthenticated" do |params = { http_method: :get, url: nil }|
  it "returns unauthorized" do
    send(params[:http_method], params[:url])
    expect(response).to have_http_status(:unauthorized)
  end
end
