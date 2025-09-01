import 'package:get/get.dart';

class BankDetailsController extends GetxController {
  List<Map<String, dynamic>> documents = [
    {
      "title": "Cancelled Cheque",
      "subtitle": "Upload a scanned copy of your cancelled cheque",
      "formats": "JPG, PNG, PDF",
      "maxSize": "2MB",
      "isUploaded": false,
      "uploadedPath": null,
    },
    {
      "title": "Bank Statement",
      "subtitle": "Upload last 6 months’ bank statement",
      "formats": "PDF only",
      "maxSize": "5MB",
      "isUploaded": false,
      "uploadedPath": null,
    },
    {
      "title": "Passbook Front Page",
      "subtitle": "Upload a clear scan of passbook front page",
      "formats": "JPG, PNG",
      "maxSize": "2MB",
      "isUploaded": false,
      "uploadedPath": null,
    },
  ];

  void markDocumentUploaded(int index, String path) {
    documents[index]["isUploaded"] = true;
    documents[index]["uploadedPath"] = path;
    update();
  }

  void removeDocument(int index) {
    documents[index]["isUploaded"] = false;
    documents[index]["uploadedPath"] = null;
    update();
  }
}
