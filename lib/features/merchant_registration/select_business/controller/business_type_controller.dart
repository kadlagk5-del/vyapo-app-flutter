import 'package:get/get.dart';
import '../model/get_business_type_model.dart';
import '../repository/business_type_repository.dart';

class BusinessTypeController extends GetxController {
  final BusinessTypeRepository _repo = BusinessTypeRepository();

  String selectedBusinessType = '';
  int selectedBusinessIndex = -1;

  String continueButton = "continue_button";
  String businessList = "business_list";
  String loadingId = "business_loading";
  String errorId = "business_error";

  List<BusinessTypeDatum> businessTypes = <BusinessTypeDatum>[];
  bool isLoading = false;
  String errorMessage = '';

  @override
  void onInit() {
    super.onInit();
    fetchBusinessTypes();
  }

  Future<void> fetchBusinessTypes() async {
    try {
      isLoading = true;
      errorMessage = '';
      update([loadingId, errorId]);
      final list = await _repo.fetchBusinessTypes();
      businessTypes = list;
      isLoading = false;
      update([businessList, loadingId]);
    } catch (e) {
      isLoading = false;
      errorMessage = 'Failed to load business types';
      update([errorId, loadingId]);
    }
  }

  void selectBusinessType(int index) {
    if (index >= 0 && index < businessTypes.length) {
      selectedBusinessIndex = index;
      selectedBusinessType = businessTypes[index].businessType ?? '';
      update([businessList, continueButton]);
    }
  }

  bool isSelected(int index) {
    return selectedBusinessIndex == index;
  }

  BusinessTypeDatum? getSelectedBusinessType() {
    if (selectedBusinessIndex != -1) {
      return businessTypes[selectedBusinessIndex];
    }
    return null;
  }

  void clearSelection() {
    selectedBusinessType = '';
    selectedBusinessIndex = -1;
    update(['business_list', 'continue_button']);
  }

  bool isValidSelection() {
    return selectedBusinessType.isNotEmpty && selectedBusinessIndex != -1;
  }
}
