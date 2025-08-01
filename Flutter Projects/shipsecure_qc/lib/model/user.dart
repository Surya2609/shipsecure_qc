class UserModel {
  final String? name;
  final String? owner;
  final String? creation;
  final String? modified;
  final String? modifiedBy;
  final int? enabled;
  final String? email;
  final String? firstName;
  final String? fullName;
  final String? username;
  final String? language;
  final String? timeZone;
  final String? moduleProfile;
  final String? gender;
  final String? birthDate;
  final String? deskTheme;
  final int? notifications;
  final int? searchBar;
  final int? listSidebar;
  final int? bulkActions;
  final int? viewSwitcher;
  final int? formSidebar;
  final int? timeline;
  final int? dashboard;
  final int? simultaneousSessions;
  final String? lastIp;

  // final String? userImage;

  UserModel({
    this.name,
    this.owner,
    this.creation,
    this.modified,
    this.modifiedBy,
    this.enabled,
    this.email,
    this.firstName,
    this.fullName,
    this.username,
    this.language,
    this.timeZone,
    this.moduleProfile,
    this.gender,
    this.birthDate,
    this.deskTheme,
    this.notifications,
    this.searchBar,
    this.listSidebar,
    this.bulkActions,
    this.viewSwitcher,
    this.formSidebar,
    this.timeline,
    this.dashboard,
    this.simultaneousSessions,
    this.lastIp,
    // this.userImage,
  });

  /// **Factory Constructor to Convert JSON to Model**
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'] ?? '',
      owner: json['owner'] ?? '',
      creation: json['creation'] ?? '',
      modified: json['modified'] ?? '',
      modifiedBy: json['modified_by'] ?? '',
      enabled: json['enabled'] ?? 0,
      email: json['email'] ?? '',
      firstName: json['first_name'] ?? '',
      fullName: json['full_name'] ?? '',
      username: json['username'] ?? '',
      language: json['language'] ?? '',
      timeZone: json['time_zone'] ?? '',
      moduleProfile: json['module_profile'] ?? '',
      gender: json['gender'] ?? '',
      birthDate: json['birth_date'] ?? '',
      deskTheme: json['desk_theme'] ?? '',
      notifications: json['notifications'] ?? 0,
      searchBar: json['search_bar'] ?? 0,
      listSidebar: json['list_sidebar'] ?? 0,
      bulkActions: json['bulk_actions'] ?? 0,
      viewSwitcher: json['view_switcher'] ?? 0,
      formSidebar: json['form_sidebar'] ?? 0,
      timeline: json['timeline'] ?? 0,
      dashboard: json['dashboard'] ?? 0,
      simultaneousSessions: json['simultaneous_sessions'] ?? 0,
      lastIp: json['last_ip'] ?? '',
      // userImage: json['user_image'],
    );
  }

  /// **Convert Model to JSON**
  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "owner": owner,
      "creation": creation,
      "modified": modified,
      "modified_by": modifiedBy,
      "enabled": enabled,
      "email": email,
      "first_name": firstName,
      "full_name": fullName,
      "username": username,
      "language": language,
      "time_zone": timeZone,
      "module_profile": moduleProfile,
      "gender": gender,
      "birth_date": birthDate,
      "desk_theme": deskTheme,
      "notifications": notifications,
      "search_bar": searchBar,
      "list_sidebar": listSidebar,
      "bulk_actions": bulkActions,
      "view_switcher": viewSwitcher,
      "form_sidebar": formSidebar,
      "timeline": timeline,
      "dashboard": dashboard,
      "simultaneous_sessions": simultaneousSessions,
      "last_ip": lastIp,
      // "user_image": userImage
    };
  }
}
