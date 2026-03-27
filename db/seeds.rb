Like.delete_all
Follow.delete_all
Post.delete_all
User.delete_all

users = [
  {
    name: "Maya Chen",
    username: "maya",
    email: "maya@example.com",
    bio: "Product designer sharing interface notes and launch lessons.",
    location: "San Francisco, CA",
    website: "https://mayachen.dev",
    avatar_theme: "from-fuchsia-500 to-rose-500",
    password: "password123",
    password_confirmation: "password123"
  },
  {
    name: "Theo Grant",
    username: "theo",
    email: "theo@example.com",
    bio: "Frontend engineer building fast MVPs with Rails and Tailwind.",
    location: "New York, NY",
    website: "https://theogrant.dev",
    avatar_theme: "from-sky-500 to-cyan-500",
    password: "password123",
    password_confirmation: "password123"
  },
  {
    name: "Rina Patel",
    username: "rina",
    email: "rina@example.com",
    bio: "Founder journaling about product, growth, and hiring.",
    location: "Austin, TX",
    website: "https://rinapatel.co",
    avatar_theme: "from-emerald-500 to-teal-500",
    password: "password123",
    password_confirmation: "password123"
  },
  {
    name: "Noah Brooks",
    username: "noah",
    email: "noah@example.com",
    bio: "Indie hacker shipping in public and keeping receipts.",
    location: "Seattle, WA",
    website: "https://noahbrooks.io",
    avatar_theme: "from-indigo-500 to-violet-500",
    password: "password123",
    password_confirmation: "password123"
  }
].map { |attrs| User.create!(attrs) }

posts = [
  [ users[0], "A good feed is mostly information architecture. The UI just gets the credit." ],
  [ users[1], "Rails + Tailwind is still one of the fastest ways to get an MVP into users' hands." ],
  [ users[2], "Early products do not need more features. They need clearer onboarding and clearer value." ],
  [ users[3], "Shipping a v1 this week. Ugly? A little. Useful? Absolutely." ],
  [ users[0], "Design tip: leave more room around your composer. People write more when the interface feels calm." ],
  [ users[2], "Founders should talk to users before touching the roadmap again." ]
].map { |user, content| user.posts.create!(content: content) }

users[0].follow(users[1])
users[0].follow(users[2])
users[1].follow(users[0])
users[2].follow(users[0])
users[3].follow(users[0])

users[0].likes.create!(post: posts[1])
users[1].likes.create!(post: posts[0])
users[2].likes.create!(post: posts[0])
users[3].likes.create!(post: posts[2])
