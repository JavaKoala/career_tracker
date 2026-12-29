require 'rails_helper'

RSpec.describe 'Add CV', type: :system do # rubocop:disable RSpec/MultipleMemoizedHelpers
  let(:user) { create(:user) }
  let(:name) { Faker::Name.name }
  let(:label) { Faker::Job.title }
  let(:image) { Faker::Internet.url(host: 'example.com', path: '/image.jpg') }
  let(:email) { Faker::Internet.email }
  let(:phone) { Faker::PhoneNumber.phone_number }
  let(:summary) { Faker::Lorem.paragraph(sentence_count: 3) }
  let(:address) { Faker::Address.street_address }
  let(:postal_code) { Faker::Address.postcode }
  let(:city) { Faker::Address.city }
  let(:country_code) { Faker::Address.country_code }
  let(:state) { Faker::Address.state }
  let(:social_network1) { Faker::Lorem.word } # rubocop:disable RSpec/IndexedLet
  let(:social_username1) { Faker::Internet.username } # rubocop:disable RSpec/IndexedLet
  let(:social_url1) { Faker::Internet.url(host: 'example.com') } # rubocop:disable RSpec/IndexedLet
  let(:social_network2) { Faker::Lorem.word } # rubocop:disable RSpec/IndexedLet
  let(:social_username2) { Faker::Internet.username } # rubocop:disable RSpec/IndexedLet
  let(:social_url2) { Faker::Internet.url(host: 'example.com') } # rubocop:disable RSpec/IndexedLet
  let(:work_history_name1) { Faker::Company.name } # rubocop:disable RSpec/IndexedLet
  let(:work_history_location1) { Faker::Address.full_address } # rubocop:disable RSpec/IndexedLet
  let(:work_history_description1) { Faker::Company.catch_phrase } # rubocop:disable RSpec/IndexedLet
  let(:work_history_position1) { Faker::Job.title } # rubocop:disable RSpec/IndexedLet
  let(:work_history_url1) { Faker::Internet.url(host: 'example.com') } # rubocop:disable RSpec/IndexedLet
  let(:work_history_start_date1) { Faker::Date.in_date_period(year: 2020) } # rubocop:disable RSpec/IndexedLet
  let(:work_history_end_date1) { Faker::Date.in_date_period(year: 2020) } # rubocop:disable RSpec/IndexedLet
  let(:work_history_end_summary1) { Faker::Lorem.paragraph(sentence_count: 2) } # rubocop:disable RSpec/IndexedLet
  let(:work_highlight1) { Faker::Lorem.sentence } # rubocop:disable RSpec/IndexedLet
  let(:work_highlight2) { Faker::Lorem.sentence } # rubocop:disable RSpec/IndexedLet
  let(:work_history_name2) { Faker::Company.name } # rubocop:disable RSpec/IndexedLet
  let(:work_history_location2) { Faker::Address.full_address } # rubocop:disable RSpec/IndexedLet
  let(:work_history_description2) { Faker::Company.catch_phrase } # rubocop:disable RSpec/IndexedLet
  let(:work_history_position2) { Faker::Job.title } # rubocop:disable RSpec/IndexedLet
  let(:work_history_url2) { Faker::Internet.url(host: 'example.com') } # rubocop:disable RSpec/IndexedLet
  let(:work_history_start_date2) { Faker::Date.in_date_period } # rubocop:disable RSpec/IndexedLet
  let(:work_history_end_date2) { Faker::Date.in_date_period } # rubocop:disable RSpec/IndexedLet
  let(:work_history_end_summary2) { Faker::Lorem.paragraph(sentence_count: 2) } # rubocop:disable RSpec/IndexedLet
  let(:work_highlight3) { Faker::Lorem.sentence } # rubocop:disable RSpec/IndexedLet
  let(:work_highlight4) { Faker::Lorem.sentence } # rubocop:disable RSpec/IndexedLet
  let(:education_institution1) { Faker::University.name } # rubocop:disable RSpec/IndexedLet
  let(:education_url1) { Faker::Internet.url(host: 'example.com') } # rubocop:disable RSpec/IndexedLet
  let(:education_area1) { %w[Arts Science].sample } # rubocop:disable RSpec/IndexedLet
  let(:education_institution2) { Faker::University.name } # rubocop:disable RSpec/IndexedLet
  let(:education_url2) { Faker::Internet.url(host: 'example.com') } # rubocop:disable RSpec/IndexedLet
  let(:education_area2) { %w[Arts Science].sample } # rubocop:disable RSpec/IndexedLet

  before do
    session = create(:session, user: user)
    allow(Current).to receive_messages(session: session, user: user)
  end

  it 'creates a new resume' do
    visit root_path

    click_on 'Settings'
    click_on 'Resume'

    fill_in 'Name', with: name
    fill_in 'Email', with: email
    fill_in 'Label', with: label
    fill_in 'Image', with: image
    fill_in 'Phone', with: phone
    find('[name="curriculum_vitae[resume][basics][summary]"]').set(summary)
    fill_in 'Address', with: address
    fill_in 'Postal Code', with: postal_code
    fill_in 'City', with: city
    fill_in 'Country Code', with: country_code
    fill_in 'Region', with: state
    click_on 'Add profile'
    fill_in 'Network', with: social_network1
    fill_in 'Username', with: social_username1
    fill_in 'Url', with: social_url1
    click_on 'Add profile'
    all('[name="curriculum_vitae[resume][basics][profiles][][network]"]')[1].set(social_network2)
    all('[name="curriculum_vitae[resume][basics][profiles][][username]"]')[1].set(social_username2)
    all('[name="curriculum_vitae[resume][basics][profiles][][url]"]')[1].set(social_url2)
    click_on 'Add position'
    find('[name="curriculum_vitae[resume][work][][name]"]').set(work_history_name1)
    find('[name="curriculum_vitae[resume][work][][location]"]').set(work_history_location1)
    find('[name="curriculum_vitae[resume][work][][description]"]').set(work_history_description1)
    find('[name="curriculum_vitae[resume][work][][position]"]').set(work_history_position1)
    find('[name="curriculum_vitae[resume][work][][url]"]').set(work_history_url1)
    find('[name="curriculum_vitae[resume][work][][startDate]"]').set(work_history_start_date1.strftime('%m/%d/%Y'))
    find('[name="curriculum_vitae[resume][work][][endDate]"]').set(work_history_end_date1.strftime('%m/%d/%Y'))
    find('[name="curriculum_vitae[resume][work][][summary]"]').set(work_history_end_summary1)
    click_on 'Add work highlight'
    fill_in 'Highlight', with: work_highlight1
    all(:link_or_button, 'Add work highlight').last.click
    all('[name="curriculum_vitae[resume][work][][highlights][]"]')[1].set(work_highlight2)
    click_on 'Add position'
    all('[name="curriculum_vitae[resume][work][][name]"]')[1].set(work_history_name2)
    all('[name="curriculum_vitae[resume][work][][location]"]')[1].set(work_history_location2)
    all('[name="curriculum_vitae[resume][work][][description]"]')[1].set(work_history_description2)
    all('[name="curriculum_vitae[resume][work][][position]"]')[1].set(work_history_position2)
    all('[name="curriculum_vitae[resume][work][][url]"]')[1].set(work_history_url2)
    all('[name="curriculum_vitae[resume][work][][startDate]"]')[1].set(work_history_start_date2.strftime('%m/%d/%Y'))
    all('[name="curriculum_vitae[resume][work][][endDate]"]')[1].set(work_history_end_date2.strftime('%m/%d/%Y'))
    all('[name="curriculum_vitae[resume][work][][summary]"]')[1].set(work_history_end_summary2)
    all(:link_or_button, 'Add work highlight').last.click
    all('[name="curriculum_vitae[resume][work][][highlights][]"]')[2].set(work_highlight3)
    all(:link_or_button, 'Add work highlight').last.click
    all('[name="curriculum_vitae[resume][work][][highlights][]"]')[3].set(work_highlight4)
    click_on 'Add education'
    fill_in 'Institution', with: education_institution1
    find('[name="curriculum_vitae[resume][education][][url]"]').set(education_url1)
    find('[name="curriculum_vitae[resume][education][][area]"]').set(education_area1)
    click_on 'Add education'
    all('[name="curriculum_vitae[resume][education][][institution]"]')[1].set(education_institution2)
    all('[name="curriculum_vitae[resume][education][][url]"]')[1].set(education_url2)
    all('[name="curriculum_vitae[resume][education][][area]"]')[1].set(education_area2)

    highlight_ids = all('[name="curriculum_vitae[resume][work][][highlights][]"]').pluck(:id)
    expect(highlight_ids.uniq.size).to eq(4)

    expect do
      click_on 'Create resume'

      expect(page).to have_content('CV')
    end.to change(CurriculumVitae, :count).by(1)

    expect(user.curriculum_vitae.resume['basics']['name']).to eq(name)
    expect(user.curriculum_vitae.resume['basics']['email']).to eq(email)
    expect(user.curriculum_vitae.resume['basics']['label']).to eq(label)
    expect(user.curriculum_vitae.resume['basics']['image']).to eq(image)
    expect(user.curriculum_vitae.resume['basics']['phone']).to eq(phone)
    expect(user.curriculum_vitae.resume['basics']['summary']).to eq(summary)
    expect(user.curriculum_vitae.resume['basics']['location']['address']).to eq(address)
    expect(user.curriculum_vitae.resume['basics']['location']['postalCode']).to eq(postal_code)
    expect(user.curriculum_vitae.resume['basics']['location']['city']).to eq(city)
    expect(user.curriculum_vitae.resume['basics']['location']['countryCode']).to eq(country_code)
    expect(user.curriculum_vitae.resume['basics']['location']['region']).to eq(state)
    expect(user.curriculum_vitae.resume['basics']['profiles'][0]['network']).to eq(social_network1)
    expect(user.curriculum_vitae.resume['basics']['profiles'][0]['username']).to eq(social_username1)
    expect(user.curriculum_vitae.resume['basics']['profiles'][0]['url']).to eq(social_url1)
    expect(user.curriculum_vitae.resume['basics']['profiles'][1]['network']).to eq(social_network2)
    expect(user.curriculum_vitae.resume['basics']['profiles'][1]['username']).to eq(social_username2)
    expect(user.curriculum_vitae.resume['basics']['profiles'][1]['url']).to eq(social_url2)
    expect(user.curriculum_vitae.resume['work'][0]['name']).to eq(work_history_name1)
    expect(user.curriculum_vitae.resume['work'][0]['location']).to eq(work_history_location1)
    expect(user.curriculum_vitae.resume['work'][0]['description']).to eq(work_history_description1)
    expect(user.curriculum_vitae.resume['work'][0]['position']).to eq(work_history_position1)
    expect(user.curriculum_vitae.resume['work'][0]['url']).to eq(work_history_url1)
    expect(user.curriculum_vitae.resume['work'][0]['startDate']).to eq(work_history_start_date1.iso8601)
    expect(user.curriculum_vitae.resume['work'][0]['endDate']).to eq(work_history_end_date1.iso8601)
    expect(user.curriculum_vitae.resume['work'][0]['summary']).to eq(work_history_end_summary1)
    expect(user.curriculum_vitae.resume['work'][0]['highlights'][0]).to eq(work_highlight1)
    expect(user.curriculum_vitae.resume['work'][0]['highlights'][1]).to eq(work_highlight2)
    expect(user.curriculum_vitae.resume['work'][1]['name']).to eq(work_history_name2)
    expect(user.curriculum_vitae.resume['work'][1]['location']).to eq(work_history_location2)
    expect(user.curriculum_vitae.resume['work'][1]['description']).to eq(work_history_description2)
    expect(user.curriculum_vitae.resume['work'][1]['position']).to eq(work_history_position2)
    expect(user.curriculum_vitae.resume['work'][1]['url']).to eq(work_history_url2)
    expect(user.curriculum_vitae.resume['work'][1]['startDate']).to eq(work_history_start_date2.iso8601)
    expect(user.curriculum_vitae.resume['work'][1]['endDate']).to eq(work_history_end_date2.iso8601)
    expect(user.curriculum_vitae.resume['work'][1]['summary']).to eq(work_history_end_summary2)
    expect(user.curriculum_vitae.resume['work'][1]['highlights'][0]).to eq(work_highlight3)
    expect(user.curriculum_vitae.resume['work'][1]['highlights'][1]).to eq(work_highlight4)
    expect(user.curriculum_vitae.resume['education'][0]['institution']).to eq(education_institution1)
    expect(user.curriculum_vitae.resume['education'][0]['url']).to eq(education_url1)
    expect(user.curriculum_vitae.resume['education'][0]['area']).to eq(education_area1)
    expect(user.curriculum_vitae.resume['education'][1]['institution']).to eq(education_institution2)
    expect(user.curriculum_vitae.resume['education'][1]['url']).to eq(education_url2)
    expect(user.curriculum_vitae.resume['education'][1]['area']).to eq(education_area2)
  end
end
