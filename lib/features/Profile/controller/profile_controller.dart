import 'package:get/get.dart';
import 'package:vyapo_app/features/Profile/model/profile_model.dart';
import 'package:vyapo_app/features/Profile/repo/profile_repo.dart';

class ProfileController extends GetxController {
  final ProfileRepository _repo = ProfileRepository();

  UserProfileModel? profile;
  bool isLoading = false;
  String? errorMessage;

  bool personalOpen = true;
  bool organizationOpen = true;
  bool familyOpen = false;
  bool addressOpen = false;

  var personalId = 'personal';
  var organizationid = 'organization';
  var familyId = 'family';
  var addressId = 'address';
  var profileId = 'profile';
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

  @override
  void onInit() {
    super.onInit();
    loadProfile();
  }

  Future<void> loadProfile() async {
    try {
      isLoading = true;
      errorMessage = null;
      update([profileId]);
      profile = await _repo.fetchProfile();
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      update([profileId]);
    }
  }

  Future<bool> updateUserProfile(UserProfileModel updated) async {
    try {
      isLoading = true;
      errorMessage = null;
      update([profileId]);
      profile = await _repo.updateProfile(updated);
      return true;
    } catch (e) {
      errorMessage = e.toString();
      return false;
    } finally {
      isLoading = false;
      update([profileId]);
    }
  }
}
