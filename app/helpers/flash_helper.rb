module FlashHelper
  def set_flash(flash)
    result = ""
    flash.each do |key, value|
      if key != "danger" && key != "alert"
        header = "Success"
        header = "Login Successful" if flash[key.to_sym].downcase == "Signed in successfully.".downcase
        header = "Logout Successful" if flash[key.to_sym].downcase == "Signed out successfully.".downcase
        result = "successMsg('#{value}','#{header}');".html_safe
      else
        header = "Something went wrong"
        header = "Access Denied!" if flash[key.to_sym].downcase == "Unauthorized user access.".downcase
        header = "Invalid Credentials" if flash[key.to_sym].downcase == "Invalid Email or password.".downcase
        header = "Session Expired" if flash[key.to_sym].downcase == "Your session has expired. Please sing in again to continue".downcase
        result = "errorMsg('#{value}','#{header}');".html_safe
      end
    end
    result
  end
end