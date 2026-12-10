class UserState {
  final bool isLoggedIn;
  final String email;
  final String role;
  final String userID;
  final String userName;

  const UserState({
    this.isLoggedIn = false,
    this.email = '',
    this.role = '',
    this.userID = '',
    this.userName = '',
  });

  UserState copyWith({
    bool? isLoggedIn,
    String? email,
    String? role,
    String? userID,
    String? userName,
  }) {
    return UserState(
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      email: email ?? this.email,
      role: role ?? this.role,
      userID: userID ?? this.userID,
      userName: userName ?? this.userName,
    );
  }
}
