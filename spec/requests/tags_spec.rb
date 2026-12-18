require 'rails_helper'

RSpec.describe 'Tags' do
  describe 'GET /repo/demo/alpine/tag/latest' do
    context 'when the tag is not found in the registry' do
      before do
        stub_request(:get, 'http://localhost:5000/v2/demo/alpine/tags/list')
          .to_return(body: '{"tags": []}', headers: { 'Content-Type' => 'application/json' })

        stub_request(:get, 'http://localhost:5000/v2/demo/alpine/manifests/latest')
        .to_return(status: 404)
      end

      it 'renders the public 404 page' do
        get '/repo/demo/alpine/tag/latest'

        expect(response).to have_http_status :not_found
      end
    end
  end
end
