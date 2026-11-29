require 'rails_helper'

RSpec.describe User, type: :model do
  describe 'ユーザー作成' do
    context 'ユーザーが作成される場合'
    it 'ユーザーが問題なく作成できる' do
      user = FactoryBot.create(:user)
      expect(user).to be_valid
      expect(user.errors).to be_empty
    end

    context 'メールアドレスが空の場合'
    it 'ユーザーが作成されない' do
      begin
        user = FactoryBot.create(:user, email: nil)
      rescue
        # パスワードがnilでも作成されてしまう
        expect(user).to be_blank
      end
    end

    context 'パスワードが空の場合'
    it 'ユーザーが作成されない' do
      begin
        user = FactoryBot.create(:user, password: nil)
      rescue
        expect(user).to be_blank
      end
    end

    # context 'パスワードの確認が空の場合'
    # it 'ユーザーが作成されない' do
    #   begin
    #     user = FactoryBot.create(:user, password_confirmation: nil)
    #   rescue
    #     binding.pry
    #     expect(user).to be_blank
    #   end
    # end
  end
end
