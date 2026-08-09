import 'package:jahanpay/screens/change_password_screen.dart';
import 'package:jahanpay/screens/change_pin.dart';
import 'package:jahanpay/screens/commission_group_screen.dart';
import 'package:jahanpay/screens/hawala_list_screen.dart';
import 'package:jahanpay/screens/hawala_rates_screen.dart';
import 'package:jahanpay/screens/loan_screen.dart';
import 'package:jahanpay/screens/selling_price_screen.dart';
import 'package:jahanpay/widgets/bottomsheet.dart';
import 'package:jahanpay/widgets/custom_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:get_storage/get_storage.dart';
import 'package:jahanpay/controllers/drawer_controller.dart';
import 'package:jahanpay/controllers/sign_in_controller.dart';
import 'package:jahanpay/global_controller/languages_controller.dart';
import 'package:jahanpay/global_controller/page_controller.dart';
import 'package:jahanpay/pages/homepages.dart';
import 'package:jahanpay/screens/helpscreen.dart';
import 'package:jahanpay/screens/profile_screen.dart';
import 'package:jahanpay/screens/sign_in_screen.dart';
import 'package:jahanpay/screens/termscondition.dart';
import 'package:jahanpay/utils/colors.dart';

import '../controllers/dashboard_controller.dart';

class DrawerWidget extends StatefulWidget {
  DrawerWidget({super.key});

  @override
  State<DrawerWidget> createState() => _DrawerWidgetState();
}

class _DrawerWidgetState extends State<DrawerWidget> {
  final Mypagecontroller mypagecontroller = Get.find();

  final box = GetStorage();

  final dashboardController = Get.find<DashboardController>();

  LanguagesController languagesController = Get.put(LanguagesController());

  MyDrawerController drawerController = Get.put(MyDrawerController());

  @override
  Widget build(BuildContext context) {
    var screenHeight = MediaQuery.of(context).size.height;
    var screenWidth = MediaQuery.of(context).size.width;
    return Container(
      height: screenHeight,
      width: 250,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: ListView(
        padding: EdgeInsets.all(0),
        children: [
          Container(
            height: 165,
            width: double.maxFinite,
            color: AppColors.primaryColor,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 25),
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 50,
                    child: CircleAvatar(
                      radius: 60,

                      backgroundImage: AssetImage("assets/icons/logo.png"),
                    ),
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  "Jahan Pay",
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 10),

          SizedBox(height: screenHeight * 0.025),
          drawermenu(
            imagelink: "assets/icons/security-safe.png",
            menuname: languagesController.tr("PROFILE"),
            onpressed: () {
              mypagecontroller.openSubPage(ProfileScreen());
            },
          ),
          SizedBox(height: screenHeight * 0.010),
          drawermenu(
            imagelink: "assets/icons/security-safe.png",
            menuname: languagesController.tr("SET_SALE_PRICE"),
            onpressed: () {
              mypagecontroller.openSubPage(SellingPriceScreen());
            },
          ),
          SizedBox(height: screenHeight * 0.010),
          drawermenu(
            imagelink: "assets/icons/security-safe.png",
            menuname: languagesController.tr("COMMISSION_GROUP"),
            onpressed: () {
              mypagecontroller.openSubPage(CommissionGroupScreen());
            },
          ),
          SizedBox(height: screenHeight * 0.010),
          drawermenu(
            imagelink: "assets/icons/security-safe.png",
            menuname: languagesController.tr("REQUES_LOAN_BALANCE"),
            onpressed: () {
              mypagecontroller.openSubPage(RequestLoanScreen());
            },
          ),
          SizedBox(height: screenHeight * 0.010),
          drawermenu(
            imagelink: "assets/icons/security-safe.png",
            menuname: languagesController.tr("HAWALA_RATES"),
            onpressed: () {
              mypagecontroller.openSubPage(HawalaCurrencyScreen());
            },
          ),
          SizedBox(height: screenHeight * 0.010),
          drawermenu(
            imagelink: "assets/icons/security-safe.png",
            menuname: languagesController.tr("CHANGE_PIN"),
            onpressed: () {
              mypagecontroller.openSubPage(ChangePinScreen());
            },
          ),
          SizedBox(height: screenHeight * 0.010),
          drawermenu(
            imagelink: "assets/icons/security-safe.png",
            menuname: languagesController.tr("CHANGE_PASSWORD"),
            onpressed: () {
              mypagecontroller.openSubPage(ChangePasswordScreen());
            },
          ),

          //...........................
          SizedBox(height: screenHeight * 0.010),
          drawermenu(
            imagelink: "assets/icons/note-text.png",
            menuname: languagesController.tr("HELP"),
            onpressed: () {
              mypagecontroller.openSubPage(Helpscreen());
            },
          ),
          SizedBox(height: screenHeight * 0.010),
          drawermenu(
            imagelink: "assets/icons/whatsapp.png",
            menuname: languagesController.tr("CONTACTUS"),
            onpressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(17),
                    ),
                    contentPadding: EdgeInsets.all(0),
                    content: ContactDialogBox(),
                  );
                },
              );
            },
          ),
          SizedBox(height: screenHeight * 0.010),
          drawermenu(
            imagelink: "assets/icons/global.png",
            menuname: languagesController.tr("LANGUAGES"),
            onpressed: () {
              // Open the AlertDialog when the text is tapped
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: Text("Change Language"),
                    content: Container(
                      height: 350,
                      width: screenWidth,
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: languagesController.alllanguagedata.length,
                        itemBuilder: (context, index) {
                          final data =
                              languagesController.alllanguagedata[index];
                          return GestureDetector(
                            onTap: () {
                              languagesController.changeLanguage(
                                data["name"].toString(),
                              );
                              box.write("language", data["name"]);
                              if (data["direction"].toString() == "ltr") {
                                box.write("direction", "ltr");
                                setState(() {
                                  EasyLocalization.of(
                                    context,
                                  )!.setLocale(Locale('en', 'US'));
                                });
                                print("LRT Mode.....................");
                              } else {
                                box.write("direction", "rtl");
                                setState(() {
                                  EasyLocalization.of(
                                    context,
                                  )!.setLocale(Locale('ar', 'AE'));
                                });
                              }
                              Navigator.pop(context);
                            },
                            child: Container(
                              margin: EdgeInsets.only(bottom: 5),
                              height: 45,
                              width: screenWidth,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  width: 1,
                                  color: Colors.grey.shade100,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                child: Row(
                                  children: [
                                    Center(
                                      child: Text(
                                        languagesController
                                            .alllanguagedata[index]["name"]
                                            .toString(),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
              );
            },
          ),
          SizedBox(height: screenHeight * 0.020),
          drawermenu(
            imagelink: "assets/icons/logout.png",
            menuname: languagesController.tr("LOGOUT"),
            onpressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    contentPadding: EdgeInsets.all(0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    content: LogoutDialogBox(),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class drawermenu extends StatelessWidget {
  drawermenu({super.key, this.menuname, this.imagelink, this.onpressed});

  String? menuname;
  String? imagelink;
  VoidCallback? onpressed;

  @override
  Widget build(BuildContext context) {
    var screenHeight = MediaQuery.of(context).size.height;
    var screenWidth = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: onpressed,
      child: Row(
        children: [
          SizedBox(width: 10),
          Image.asset(imagelink.toString(), height: 30),
          SizedBox(width: 5),
          Text(
            menuname.toString(),
            style: TextStyle(
              color: Color(0xff919EAB),
              fontSize: screenHeight * 0.017,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
