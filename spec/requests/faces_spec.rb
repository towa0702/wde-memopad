require 'rails_helper'

RSpec.describe "Faces", type: :request do
  describe "GET /register" do
    it "returns http success" do
      get "/faces/register"
      expect(response).to have_http_status(:success)
    end
  end

end
