enum Preference {
  date(
    title: 'Here to date',
    subtitle: 'I want to go on dates and have a good time. No labels.',
    leading: '  🌚',
  ),
  chat(
    title: 'Open to chat',
    subtitle: "I'm here to chat and see where it goes. No pressure.",
    leading: '  💬',
  ),
  relationship(
    title: 'Ready for a relationship',
    subtitle: "I'm here to chat and see where it goes. No pressure.",
    leading: '  ❤️',
  );

  const Preference({
    required this.title,
    required this.subtitle,
    required this.leading,
  });

  final String title;
  final String subtitle;
  final String leading;
}

enum Gender {
  male(value: 'Male'),
  female(value: 'Female'),
  nonBinary(value: 'Non-binary');

  const Gender({required this.value});

  final String value;
}

enum Sex {
  straight(value: 'Straight'),
  gay(value: 'Gay'),
  lesbian(value: 'Lesbian'),
  bisexual(value: 'Bisexual'),
  non(value: 'Prefer not to say');

  const Sex({required this.value});

  final String value;
}

enum InterestCategory {
  creativity,
  sports,
  hobbies;
}

enum Interest {
  //  Creativity Category
  art(
    category: InterestCategory.creativity,
    label: 'Art',
    avatar: '🎨',
  ),
  design(
    category: InterestCategory.creativity,
    label: 'Design',
    avatar: '🖌️',
  ),
  writing(
    category: InterestCategory.creativity,
    label: 'Writing',
    avatar: '✏️',
  ),
  singing(
    category: InterestCategory.creativity,
    label: 'Singing',
    avatar: '🎤',
  ),
  dancing(
    category: InterestCategory.creativity,
    label: 'Dancing',
    avatar: '💃🏼',
  ),
  vlogging(
    category: InterestCategory.creativity,
    label: 'Vlogging',
    avatar: '📹',
  ),
  photography(
    category: InterestCategory.creativity,
    label: 'Photography',
    avatar: '📷',
  ),
  // Sports Category
  yoga(
    category: InterestCategory.sports,
    label: 'Yoga',
    avatar: '🧘🏽‍♀️',
  ),
  tennis(
    category: InterestCategory.sports,
    label: 'Tennis',
    avatar: '🎾',
  ),
  football(
    category: InterestCategory.sports,
    label: 'Football',
    avatar: '⚽️',
  ),
  fitness(
    category: InterestCategory.sports,
    label: 'Fitness',
    avatar: '🏋🏽‍♀️',
  ),
  baseball(
    category: InterestCategory.sports,
    label: 'Baseball',
    avatar: '⚾️',
  ),
  badminton(
    category: InterestCategory.sports,
    label: 'Badminton',
    avatar: '🏸',
  ),
  basketball(
    category: InterestCategory.sports,
    label: 'Basketball',
    avatar: '🏀',
  ),
  // Hobbies Category
  music(
    category: InterestCategory.hobbies,
    label: 'Music',
    avatar: '🎧',
  ),
  reading(
    category: InterestCategory.hobbies,
    label: 'Reading',
    avatar: '📚',
  ),
  travel(
    category: InterestCategory.hobbies,
    label: 'Travel',
    avatar: '✈️',
  ),
  cooking(
    category: InterestCategory.hobbies,
    label: 'Cooking',
    avatar: '👩🏼‍🍳',
  ),
  gaming(
    category: InterestCategory.hobbies,
    label: 'Gaming',
    avatar: '🕹️',
  ),
  technology(
    category: InterestCategory.hobbies,
    label: 'Technology',
    avatar: '🖥️',
  ),
  fashion(
    category: InterestCategory.hobbies,
    label: 'Fashion',
    avatar: '🏸',
  ),
  movies(
    category: InterestCategory.hobbies,
    label: 'Movies',
    avatar: '🏸',
  ),
  nature(
    category: InterestCategory.hobbies,
    label: 'Nature',
    avatar: '🏸',
  ),
  science(
    category: InterestCategory.hobbies,
    label: 'Science',
    avatar: '🏸',
  );

  const Interest({
    required this.category,
    required this.label,
    required this.avatar,
  });

  final String label;
  final String avatar;
  final InterestCategory category;

  static List<Interest> getByClass(InterestCategory category) {
    return Interest.values.where((c) => c.category == category).toList()
      ..sort((a, b) => a.label.length.compareTo(b.label.length));
  }
}
