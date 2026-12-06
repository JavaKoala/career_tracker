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
              'position' => Faker::Company.name
            },
            {
              'name' => Faker::Company.name,
              'position' => Faker::Company.name
            }
          ]
        }
      end
    end
  end
end
