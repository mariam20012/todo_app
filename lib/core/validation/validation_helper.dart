class ValidationHelper {
  static String? validationUsername(String? value){
    if (value == null || value.isEmpty){
      return 'this field is required';
    }
    final RegExp usernameRegex = RegExp(r'^[a-zA-Z0-9]+$');
    if (!usernameRegex.hasMatch(value)){
      return 'username contain characters and numbers only';
    }
    return null;
  }
  static String? validatePassword(String? value){
    if (value == null || value.isEmpty){
      return 'this field is required';
    }
    if (value.length>8){
      return 'password must not exceed 8 characters ';
    }
    return null;
  }
  static String? validateConfirmPassword(String? value , String? newPassword){
    if (value == null || value.isEmpty){
      return 'please confirm the password';
    }
    if (value!= newPassword){
      return 'the password does not exceed match ';
    }
    return null;
  }


  }
