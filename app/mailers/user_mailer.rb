class UserMailer < ApplicationMailer
  # メールの件名は、I18n用のconfig/locales/en.ymlファイルで以下のように設定可能
  #
  #   en.user_mailer.email_confirmation.subject
  def email_confirmation
    @token = params[:user].generate_token_for(:email_confirmation)
    mail to: params[:user].unconfirmed_email
  end
end
