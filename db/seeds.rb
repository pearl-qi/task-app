5.times do
  Task.create!(title: Faker::Lorem.sentence(word_count: 3),
               description: Faker::Lorem.paragraph,
               done: [true, false].sample)
end