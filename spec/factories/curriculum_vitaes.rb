FactoryBot.define do
  factory :curriculum_vitae do
    resume { { 'basics' => { 'name' => 'John Doe' } } }
    user

    trait :complete do
      resume do
        {
          'basics' => {
            'name' => Faker::Name.name,
            'label' => Faker::Job.title,
            'image' => Faker::Internet.url(host: 'example.com', path: '/image.jpg'),
            'email' => Faker::Internet.email,
            'phone' => Faker::PhoneNumber.phone_number,
            'summary' => Faker::Lorem.paragraph(sentence_count: 3),
            'location' => {
              'address' => Faker::Address.street_address,
              'postal_code' => Faker::Address.postcode,
              'city' => Faker::Address.city,
              'countryCode' => Faker::Address.country_code,
              'region' => Faker::Address.state
            },
            'profiles' => [
              {
                'network' => Faker::Lorem.word,
                'username' => Faker::Internet.username,
                'url' => Faker::Internet.url(host: 'example.com')
              },
              {
                'network' => Faker::Lorem.word,
                'username' => Faker::Internet.username,
                'url' => Faker::Internet.url(host: 'example.com')
              }
            ]
          },
          'work' => [
            {
              'name' => Faker::Company.name,
              'location' => Faker::Address.full_address,
              'description' => Faker::Company.catch_phrase,
              'position' => Faker::Job.title,
              'url' => Faker::Internet.url(host: 'example.com'),
              'startDate' => Faker::Date.in_date_period(year: 2020).iso8601,
              'endDate' => Faker::Date.in_date_period.iso8601,
              'summary' => Faker::Lorem.paragraph(sentence_count: 2),
              'highlights' => Faker::Lorem.sentences
            },
            {
              'name' => Faker::Company.name,
              'location' => Faker::Address.full_address,
              'description' => Faker::Company.catch_phrase,
              'position' => Faker::Job.title,
              'url' => Faker::Internet.url(host: 'example.com'),
              'startDate' => Faker::Date.in_date_period(year: 2020).iso8601,
              'endDate' => Faker::Date.in_date_period.iso8601,
              'summary' => Faker::Lorem.paragraph(sentence_count: 2),
              'highlights' => Faker::Lorem.sentences
            }
          ],
          'education' => [
            {
              'institution' => Faker::University.name,
              'url' => Faker::Internet.url(host: 'example.com'),
              'area' => %w[Arts Science].sample
            },
            {
              'institution' => Faker::University.name,
              'url' => Faker::Internet.url(host: 'example.com'),
              'area' => %w[Arts Science].sample
            }
          ]
        }
      end
    end
  end
end
