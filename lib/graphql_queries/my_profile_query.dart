// class UpdateStudentProfileQuery {
//   static String setUpdateStudentProfileQuery(
//     String email,
//     String name,
//     String gender, // Accept it as "MALE" or "FEMALE" without quotes
//     String dob,
//     String mobileNo,
//     String mobileNoStdCode,
//     String countryId,
//     String stateId,
//     String cityId,
//     String pincode,
//   ) {
//     return '''
//     mutation {
//       NewUpdateStudentProfile(
//         email: "$email",
//         name: "$name",
//         gender: $gender, // ✅ No quotes around gender
//         dob: "$dob",
//         mobileNo: "$mobileNo",
//         mobileNoStdCode: "$mobileNoStdCode",
//         countryId: "$countryId",
//         stateId: "$stateId",
//         cityId: "$cityId",
//         pincode: "$pincode"
//       )
//     }
//   ''';
//   }
// }

class UpdateStudentProfileQuery {
  static String setUpdateStudentProfileQuery(
    String name,
    String email,
    String gender,
    String dob,
    String mobileNo,
    String mobileNoStdCode,
    String countryId,
    String stateId,
    String cityId,
    String pincode,
    profileImage,
  ) {
    return '''
    mutation {
      NewUpdateStudentProfile(NewupdateStudentProfileInput: {  
          email: "$email", 
          name: "$name", 
          gender: $gender, 
          dob: "$dob", 
          mobileNo: "$mobileNo",
          mobileNoStdCode: "$mobileNoStdCode",
          countryId: "$countryId", 
          

          pincode: "$pincode" 
      })  
    }
  
    ''';
  }
}
