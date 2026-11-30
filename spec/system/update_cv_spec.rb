require 'rails_helper'

RSpec.describe 'Update CV', type: :system do # rubocop:disable RSpec/MultipleMemoizedHelpers
  let(:user) { create(:user) }
  let(:cv) { create(:curriculum_vitae, :complete, user: user) }
  let(:name) { Faker::Name.name }
  let(:email) { Faker::Internet.email }
  let(:label) { Faker::Job.title }
  let(:image) { Faker::Internet.url(host: 'example.com', path: '/image.jpg') }
  let(:phone) { Faker::PhoneNumber.phone_number }
  let(:summary) { Faker::Lorem.paragraph(sentence_count: 3) }
  let(:address) { Faker::Address.street_address }
  let(:postal_code) { Faker::Address.postcode }
  let(:city) { Faker::Address.city }
  let(:country_code) { Faker::Address.country_code }
  let(:state) { Faker::Address.state }

  before do
    session = create(:session, user: user)
    allow(Current).to receive_messages(session: session, user: user)
  end

  it 'updates a curriculum vitae' do
    visit curriculum_vitae_path(cv)

    click_on 'Update resume'
    find_field('curriculum_vitae_resume_basics_name').set(name)
    fill_in 'Email', with: email
    fill_in 'Label', with: label
    fill_in 'Image', with: image
    fill_in 'Phone', with: phone
    fill_in 'Summary', with: summary
    fill_in 'Address', with: address
    fill_in 'Postal Code', with: postal_code
    fill_in 'City', with: city
    fill_in 'Country Code', with: country_code
    fill_in 'Region', with: state
    click_on 'Save'

    expect(page).to have_content('Updated resume')
    expect(cv.reload.resume.dig('basics', 'name')).to eq(name)
    expect(cv.resume.dig('basics', 'email')).to eq(email)
    expect(cv.resume.dig('basics', 'label')).to eq(label)
    expect(cv.resume.dig('basics', 'image')).to eq(image)
    expect(cv.resume.dig('basics', 'phone')).to eq(phone)
    expect(cv.resume.dig('basics', 'summary')).to eq(summary)
    expect(cv.resume.dig('basics', 'location', 'address')).to eq(address)
    expect(cv.resume.dig('basics', 'location', 'postalCode')).to eq(postal_code)
    expect(cv.resume.dig('basics', 'location', 'city')).to eq(city)
    expect(cv.resume.dig('basics', 'location', 'countryCode')).to eq(country_code)
    expect(cv.resume.dig('basics', 'location', 'region')).to eq(state)
  end
end
