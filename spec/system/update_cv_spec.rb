require 'rails_helper'

RSpec.describe 'Update CV', type: :system do
  let(:user) { create(:user) }
  let(:cv) { create(:curriculum_vitae, :complete, user: user) }
  let(:name) { Faker::Name.name }
  let(:email) { Faker::Internet.email }

  before do
    session = create(:session, user: user)
    allow(Current).to receive_messages(session: session, user: user)
  end

  it 'updates a curriculum vitae' do
    visit curriculum_vitae_path(cv)

    click_on 'Update resume'
    find_field('curriculum_vitae_resume_basics_name').set(name)
    fill_in 'Email', with: email
    click_on 'Save'

    expect(page).to have_content('Updated resume')
    expect(cv.reload.resume.dig('basics', 'name')).to eq(name)
    expect(cv.resume.dig('basics', 'email')).to eq(email)
  end
end
