class User < ApplicationRecord
  USERNAME_FORMAT = /\A[a-zA-Z0-9_]+\z/
  WEBSITE_FORMAT = /\Ahttps?:\/\/.+\z/

  attr_reader :password, :password_confirmation

  has_many :posts, dependent: :destroy
  has_many :likes, dependent: :destroy
  has_many :liked_posts, through: :likes, source: :post

  has_many :active_relationships, class_name: "Follow", foreign_key: :follower_id, dependent: :destroy, inverse_of: :follower
  has_many :passive_relationships, class_name: "Follow", foreign_key: :followed_id, dependent: :destroy, inverse_of: :followed

  has_many :following, through: :active_relationships, source: :followed
  has_many :followers, through: :passive_relationships, source: :follower

  before_validation :normalize_identity_fields
  before_validation :assign_avatar_theme

  validates :name, presence: true, length: { maximum: 40 }
  validates :username, presence: true, uniqueness: { case_sensitive: false }, format: { with: USERNAME_FORMAT }, length: { maximum: 20 }
  validates :email, presence: true, uniqueness: { case_sensitive: false }
  validates :bio, length: { maximum: 160 }
  validates :location, length: { maximum: 60 }
  validates :website, format: { with: WEBSITE_FORMAT }, allow_blank: true
  validates :password_digest, presence: true
  validate :password_rules, if: :password_present?

  scope :recent, -> { order(created_at: :desc) }

  def to_param
    username
  end

  def password=(value)
    @password = value
    self.password_digest = digest_password(value) if value.present?
  end

  def password_confirmation=(value)
    @password_confirmation = value
  end

  def authenticate(candidate_password)
    return false if password_digest.blank?

    salt, stored_hash = password_digest.split("$", 2)
    return false if salt.blank? || stored_hash.blank?

    Digest::SHA256.hexdigest("#{salt}--#{candidate_password}") == stored_hash
  end

  def feed
    Post.where(user_id: following.select(:id)).or(Post.where(user_id: id)).recent
  end

  def follow(other_user)
    return if other_user == self

    active_relationships.find_or_create_by(followed: other_user)
  end

  def unfollow(other_user)
    active_relationships.where(followed: other_user).destroy_all
  end

  def following?(other_user)
    following.exists?(other_user.id)
  end

  def liked?(post)
    liked_posts.exists?(post.id)
  end

  private

  def normalize_identity_fields
    self.email = email.to_s.strip.downcase
    self.username = username.to_s.strip.downcase
    self.website = website.to_s.strip.presence
  end

  def assign_avatar_theme
    self.avatar_theme = "from-sky-500 to-indigo-500" if avatar_theme.blank?
  end

  def digest_password(value)
    salt = SecureRandom.hex(16)
    "#{salt}$#{Digest::SHA256.hexdigest("#{salt}--#{value}")}"
  end

  def password_present?
    @password.present? || new_record?
  end

  def password_rules
    if @password.blank?
      errors.add(:password, "can't be blank")
    elsif @password.length < 8
      errors.add(:password, "must be at least 8 characters")
    end

    return if @password == @password_confirmation

    errors.add(:password_confirmation, "does not match password")
  end
end
