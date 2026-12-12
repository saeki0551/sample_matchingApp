require 'rails_helper'

RSpec.describe Like, type: :model do
  describe 'いいね作成' do
    context 'いいねが作成される場合'
    it 'いいねが問題なく作成できる' do
      user1 = FactoryBot.create(:user)
      user2 = FactoryBot.create(:user)
      like = Like.create(user_id: user1.id, liked_user_id: user2.id)
      expect(like).to be_valid
      expect(like.errors).to be_empty
    end
  end
end
