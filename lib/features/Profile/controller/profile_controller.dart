import 'package:get/get.dart';

class ProfileController extends GetxController {
  
  bool personalOpen = false;
  bool organizationOpen = false;
  bool familyOpen = false;
  bool addressOpen = false;

  var personalId = 'personal';
  var organizationid = 'organization';
  var familyId = 'family';
  var addressId = 'address';
  void togglePersonal() {
    personalOpen = !personalOpen;
    update([personalId]);
  }

  void toggleOrganization() {
    organizationOpen = !organizationOpen;
    update([organizationid]);
  }

  void toggleFamily() {
    familyOpen = !familyOpen;
    update([familyId]);
  }

  void toggleAddress() {
    addressOpen = !addressOpen;
    update([addressId]);
  }
}
