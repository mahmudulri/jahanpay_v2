import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:jahanpay/global_controller/page_controller.dart';
import 'package:jahanpay/widgets/bottomsheet.dart';
import 'package:jahanpay/widgets/button_one.dart';
import 'package:jahanpay/widgets/custom_text.dart';
import 'package:jahanpay/widgets/drawer.dart';

import '../controllers/create_withdraw_controller.dart';
import '../global_controller/font_controller.dart';
import '../global_controller/languages_controller.dart';
import '../widgets/authtextfield.dart';

class CreateWithdrawScreen extends StatelessWidget {
  CreateWithdrawScreen({super.key});

  LanguagesController languagesController = Get.put(LanguagesController());
  CreateWithdrawController createWithdrawController = Get.put(
    CreateWithdrawController(),
  );
  final Mypagecontroller mypagecontroller = Get.find();
  final box = GetStorage();

  @override
  Widget build(BuildContext context) {
    var screenHeight = MediaQuery.of(context).size.height;
    var screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      drawer: DrawerWidget(),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/back.webp'),
            fit: BoxFit.fill,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: ListView(
            children: [
              Padding(
                padding: EdgeInsets.only(left: 0, right: 0, top: 0),
                child: Center(
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          mypagecontroller.handleBack();
                        },
                        child: Container(
                          height: 45,
                          width: 45,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: FaIcon(FontAwesomeIcons.chevronLeft),
                          ),
                        ),
                      ),
                      Spacer(),
                      Obx(
                        () => KText(
                          text: languagesController.tr("CREATE_NEW_WITHDRAW"),
                          fontWeight: FontWeight.bold,
                          fontSize: screenWidth * 0.045,
                          color: Colors.white,
                        ),
                      ),
                      Spacer(),
                      Builder(
                        builder: (context) {
                          return GestureDetector(
                            onTap: () {
                              Scaffold.of(context).openDrawer();
                            },
                            child: Container(
                              height: 42,
                              width: 42,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(Icons.menu, color: Colors.black),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10),

              /// ================= ACCOUNT NAME
              Text(
                languagesController.tr("AMOUNT"),
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: screenHeight * 0.020,
                  fontFamily: box.read("language").toString() == "Fa"
                      ? Get.find<FontController>().currentFont
                      : null,
                ),
              ),
              SizedBox(height: 5),
              Authtextfield(
                controller: createWithdrawController.amountController,
                hinttext: languagesController.tr(""),
              ),

              SizedBox(height: 10),
              Text(
                languagesController.tr("ACCOUNT_NAME"),
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: screenHeight * 0.020,
                  fontFamily: box.read("language").toString() == "Fa"
                      ? Get.find<FontController>().currentFont
                      : null,
                ),
              ),
              SizedBox(height: 5),
              Authtextfield(
                controller: createWithdrawController.accountNameController,
                hinttext: languagesController.tr(""),
              ),

              SizedBox(height: 10),

              /// ================= ACCOUNT NUMBER
              Text(
                languagesController.tr("ACCOUNT_NUMBER"),
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: screenHeight * 0.020,
                  fontFamily: box.read("language").toString() == "Fa"
                      ? Get.find<FontController>().currentFont
                      : null,
                ),
              ),
              SizedBox(height: 5),
              Authtextfield(
                controller: createWithdrawController.accountNumberController,
                hinttext: languagesController.tr(""),
              ),

              SizedBox(height: 10),

              /// ================= BANK NAME
              Text(
                languagesController.tr("BANK_NAME"),
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: screenHeight * 0.020,
                  fontFamily: box.read("language").toString() == "Fa"
                      ? Get.find<FontController>().currentFont
                      : null,
                ),
              ),
              SizedBox(height: 5),
              Authtextfield(
                controller: createWithdrawController.bankNameController,
                hinttext: languagesController.tr(""),
              ),

              SizedBox(height: 10),

              /// ================= NOTES
              Text(
                languagesController.tr("NOTES"),
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: screenHeight * 0.020,
                  fontFamily: box.read("language").toString() == "Fa"
                      ? Get.find<FontController>().currentFont
                      : null,
                ),
              ),
              SizedBox(height: 5),
              Authtextfield(
                controller: createWithdrawController.notesController,
                hinttext: languagesController.tr(""),
              ),

              SizedBox(height: 10),

              /// ================= BANK DETAILS TITLE
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    languagesController.tr("BANK_DETAILS"),
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: screenHeight * 0.022,
                      fontFamily: box.read("language").toString() == "Fa"
                          ? Get.find<FontController>().currentFont
                          : null,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 10),

              /// ================= BANK DETAIL NAME
              Text(
                languagesController.tr("BANK_NAME"),
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: screenHeight * 0.020,
                  fontFamily: box.read("language").toString() == "Fa"
                      ? Get.find<FontController>().currentFont
                      : null,
                ),
              ),
              SizedBox(height: 5),
              Authtextfield(
                controller: createWithdrawController.bankDetailNameController,
                hinttext: languagesController.tr(""),
              ),

              SizedBox(height: 10),

              /// ================= ACCOUNT HOLDER NAME
              Text(
                languagesController.tr("ACCOUNT_HOLDER_NAME"),
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: screenHeight * 0.020,
                  fontFamily: box.read("language").toString() == "Fa"
                      ? Get.find<FontController>().currentFont
                      : null,
                ),
              ),
              SizedBox(height: 5),
              Authtextfield(
                controller: createWithdrawController.bankHolderNameController,
                hinttext: languagesController.tr(""),
              ),

              SizedBox(height: 10),

              /// ================= BANK ACCOUNT NUMBER
              Text(
                languagesController.tr("ACCOUNT_NUMBER"),
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: screenHeight * 0.020,
                  fontFamily: box.read("language").toString() == "Fa"
                      ? Get.find<FontController>().currentFont
                      : null,
                ),
              ),
              SizedBox(height: 5),
              Authtextfield(
                controller:
                    createWithdrawController.bankAccountNumberController,
                hinttext: languagesController.tr(""),
              ),

              SizedBox(height: 10),

              /// ================= IBAN
              Text(
                languagesController.tr("IBAN"),
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: screenHeight * 0.020,
                  fontFamily: box.read("language").toString() == "Fa"
                      ? Get.find<FontController>().currentFont
                      : null,
                ),
              ),
              SizedBox(height: 5),
              Authtextfield(
                controller: createWithdrawController.ibanController,
                hinttext: languagesController.tr(""),
              ),

              SizedBox(height: 10),

              /// ================= BRANCH
              Text(
                languagesController.tr("BRANCH"),
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: screenHeight * 0.020,
                  fontFamily: box.read("language").toString() == "Fa"
                      ? Get.find<FontController>().currentFont
                      : null,
                ),
              ),
              SizedBox(height: 5),
              Authtextfield(
                controller: createWithdrawController.branchController,
                hinttext: languagesController.tr(""),
              ),

              SizedBox(height: 10),

              /// ================= SWIFT CODE
              Text(
                languagesController.tr("SWIFT_CODE"),
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: screenHeight * 0.020,
                  fontFamily: box.read("language").toString() == "Fa"
                      ? Get.find<FontController>().currentFont
                      : null,
                ),
              ),
              SizedBox(height: 5),
              Authtextfield(
                controller: createWithdrawController.swiftCodeController,
                hinttext: languagesController.tr(""),
              ),

              SizedBox(height: 10),

              /// ================= SUBMIT BUTTON (UNCHANGED STYLE)
              Obx(
                () => DefaultButton(
                  buttonName: createWithdrawController.isLoading.value == false
                      ? languagesController.tr("CREATE_NOW")
                      : languagesController.tr("PLEASE_WAIT"),
                  mycolor: Colors.green,
                  onpressed: createWithdrawController.isLoading.value
                      ? null
                      : () {
                          createWithdrawController.createBankWithdraw();
                        },
                ),
              ),

              SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}
