require 'rails_helper'

RSpec.describe 'Update CV', type: :system do
  let(:user) { create(:user) }
  let(:cv) { create(:curriculum_vitae, user: user) }

  before do
    session = create(:session, user: user)
    allow(Current).to receive_messages(session: session, user: user)
  end

  it 'updates a curriculum vitae' do
    visit curriculum_vitae_path(cv)

    click_on 'Update resume'
  end
end
