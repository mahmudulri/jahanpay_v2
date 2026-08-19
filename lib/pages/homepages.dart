import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:jahanpay/controllers/notifications_controller.dart';
import 'package:jahanpay/pages/notification_details_page.dart';
import 'package:jahanpay/screens/all_notifications_page.dart';
import 'package:jahanpay/widgets/custom_text.dart';
import 'package:jahanpay/widgets/default_button1.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:jahanpay/controllers/bundle_controller.dart';
import 'package:jahanpay/controllers/confirm_pin_controller.dart';
import 'package:jahanpay/controllers/country_list_controller.dart';
import 'package:jahanpay/controllers/dashboard_controller.dart';
import 'package:jahanpay/controllers/drawer_controller.dart';
import 'package:jahanpay/global_controller/languages_controller.dart';
import 'package:jahanpay/screens/credit_transfer.dart';
import 'package:jahanpay/widgets/bottomsheet.dart';
import 'package:jahanpay/widgets/drawer.dart';
import '../accounting/accounting_base.dart';
import '../controllers/categories_list_controller.dart';
import '../controllers/company_controller.dart';
import '../controllers/conversation_controller.dart';
import '../controllers/history_controller.dart';
import '../controllers/slider_controller.dart';
import '../global_controller/balance_controller.dart';
import '../global_controller/page_controller.dart';
import '../screens/order_details_screen.dart';
import '../screens/service_screen.dart';
import '../utils/colors.dart';
import 'package:lottie/lottie.dart';

class Homepages extends StatefulWidget {
  Homepages({super.key});

  @override
  State<Homepages> createState() => _HomepagesState();
}

class _HomepagesState extends State<Homepages> {
  List serviceimages = [
    "assets/images/cat1.png",
    "assets/images/cat2.png",
    "assets/images/cat3.png",
    "assets/images/cat4.png",
  ];

  final dashboardController = Get.find<DashboardController>();

  final categorisListController = Get.find<CategorisListController>();

  final box = GetStorage();

  final sliderController = Get.find<SliderController>();

  final confirmPinController = Get.find<ConfirmPinController>();

  final bundleController = Get.find<BundleController>();

  LanguagesController languagesController = Get.put(LanguagesController());
  MyDrawerController drawerController = Get.put(MyDrawerController());

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  CountryListController countrylistController = Get.put(
    CountryListController(),
  );
  NotificationController notificationController = Get.put(
    NotificationController(),
  );

  final historyController = Get.find<HistoryController>();

  int currentIndex = 0;
  int selectedIndex = 0;
  RxString title = "Balance".obs;
  RxString balance = "".obs;

  // var items = <Map<String, String>>[].obs;
  List<Map<String, String>> get items {
    return [
      {'name': languagesController.tr("BALANCE")},
      {'name': languagesController.tr("DEBIT")},
      {'name': languagesController.tr("PROFIT")},
      {'name': languagesController.tr("SALE")},
      {'name': languagesController.tr("COMISSION")},
    ];
  }

  final ScrollController scrollController = ScrollController();
  Future<void> refresh() async {
    final int totalPages =
        historyController.allorderlist.value.payload?.pagination!.totalPages ??
        0;
    final int currentPage = historyController.initialpage;

    // Prevent loading more pages if we've reached the last page
    if (currentPage >= totalPages) {
      print(
        "End..........................................End.....................",
      );
      return;
    }

    // Check if the scroll position is at the bottom
    if (scrollController.position.pixels ==
        scrollController.position.maxScrollExtent) {
      historyController.initialpage++;

      // Prevent fetching if the next page exceeds total pages
      if (historyController.initialpage <= totalPages) {
        print("Load More...................");
        historyController.fetchHistory();
      } else {
        historyController.initialpage =
            totalPages; // Reset to the last valid page
        print("Already on the last page");
      }
    }
  }

  final RxString titleKey = "BALANCE".obs;
  UserBalanceController userBalanceController = Get.put(
    UserBalanceController(),
  );

  @override
  void initState() {
    super.initState();

    _checkforUpdate();
    notificationController.fetchData();
    historyController.finalList.clear();

    historyController.initialpage = 1;
    historyController.fetchHistory();
    scrollController.addListener(refresh);
    companyController.fetchCompany();
    countrylistController.fetchCountryData();
    dashboardController.fetchDashboardData();

    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: AppColors.primaryColor,
        statusBarIconBrightness: Brightness.light, // For Android
        statusBarBrightness: Brightness.light, // For iOS
      ),
    );
  }

  Future<void> _checkforUpdate() async {
    print("checking");
    await InAppUpdate.checkForUpdate()
        .then((info) {
          setState(() {
            if (info.updateAvailability == UpdateAvailability.updateAvailable) {
              print("update available");
              _update();
            }
          });
        })
        .catchError((error) {
          print(error.toString());
        });
  }

  void _update() async {
    print("Updating");
    await InAppUpdate.startFlexibleUpdate();
    InAppUpdate.completeFlexibleUpdate().then((_) {}).catchError((error) {
      print(error.toString());
    });
  }

  final companyController = Get.find<CompanyController>();
  ConversationController conversationController = Get.put(
    ConversationController(),
  );

  @override
  Widget build(BuildContext context) {
    final Mypagecontroller mypagecontroller = Get.find();

    var screenHeight = MediaQuery.of(context).size.height;
    var screenWidth = MediaQuery.of(context).size.width;

    return Obx(() {
      if (dashboardController.isLoading.value) {
        return Scaffold(
          body: Center(
            child: GestureDetector(
              onTap: () {
                print(dashboardController.isLoading.value.toString());
              },
              child: CircularProgressIndicator(color: Colors.grey),
            ),
          ),
        );
      } else if (dashboardController.deactiveStatus.value
              .trim()
              .toLowerCase() ==
          "deactivated") {
        return Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  dashboardController.deactiveStatus.toString(),
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 70),
                  child: GestureDetector(
                    onTap: () {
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
                    child: Container(
                      height: 45,
                      width: screenWidth,
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            "assets/icons/whatsapp.png",
                            height: 30,
                            color: Colors.white,
                          ),
                          SizedBox(width: 20),
                          KText(
                            text: languagesController.tr("CONTACTUS"),
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 10),
                GestureDetector(
                  onTap: () {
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
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 5,
                      ),
                      child: Text(
                        languagesController.tr("LOGOUT"),
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                GestureDetector(
                  onTap: () {
                    dashboardController.fetchDashboardData();
                  },
                  child: Icon(Icons.refresh, size: 35),
                ),
              ],
            ),
          ),
        );
      } else {
        return SafeArea(
          top: false,
          child: Scaffold(
            drawer: DrawerWidget(),
            key: _scaffoldKey,
            body: Container(
              height: screenHeight,
              width: screenWidth,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/back.webp'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 15, right: 15, top: 40),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 0),
                        child: Row(
                          children: [
                            Obx(() {
                              final profileImageUrl = dashboardController
                                  .alldashboardData
                                  .value
                                  .data
                                  ?.userInfo
                                  ?.profileImageUrl;

                              if (dashboardController.isLoading.value ||
                                  profileImageUrl == null ||
                                  profileImageUrl.isEmpty) {
                                return Container(
                                  height: 42,
                                  width: 42,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: Colors.white,
                                  ),
                                  child: Icon(
                                    Icons.person,
                                    color: Colors.grey,
                                    size: 30,
                                  ),
                                );
                              }

                              return Container(
                                height: 42,
                                width: 42,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3),
                                  color: Colors.white,
                                  image: DecorationImage(
                                    image: NetworkImage(profileImageUrl),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              );
                            }),
                            SizedBox(width: 10),
                            Obx(
                              () => dashboardController.isLoading.value == false
                                  ? Column(
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            KText(
                                              text: dashboardController
                                                  .alldashboardData
                                                  .value
                                                  .data!
                                                  .userInfo!
                                                  .resellerName
                                                  .toString(),
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16,
                                            ),

                                            // only for reseller...................
                                            Visibility(
                                              visible:
                                                  dashboardController
                                                          .alldashboardData
                                                          .value
                                                          .data
                                                          ?.resellerGroup !=
                                                      null &&
                                                  dashboardController
                                                          .alldashboardData
                                                          .value
                                                          .data!
                                                          .resellerGroup !=
                                                      "null",
                                              child: Text(
                                                dashboardController
                                                        .alldashboardData
                                                        .value
                                                        .data
                                                        ?.resellerGroup ??
                                                    '',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 13,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    )
                                  : SizedBox(),
                            ),
                            Spacer(),

                            Obx(() {
                              final unreadCount =
                                  notificationController.unreadlength.value;

                              return GestureDetector(
                                onTap: () {
                                  showNotificationPopup(context);
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Stack(
                                    clipBehavior: Clip.none,
                                    children: [
                                      const Icon(
                                        Icons.notifications_outlined,
                                        color: Colors.white,
                                        size: 29,
                                      ),

                                      if (unreadCount > 0)
                                        Positioned(
                                          right: -7,
                                          top: -7,
                                          child: Container(
                                            constraints: const BoxConstraints(
                                              minWidth: 19,
                                              minHeight: 19,
                                            ),
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 5,
                                              vertical: 2,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.red,
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              border: Border.all(
                                                color: Colors.white,
                                                width: 1.5,
                                              ),
                                            ),
                                            alignment: Alignment.center,
                                            child: Text(
                                              unreadCount > 99
                                                  ? '99+'
                                                  : unreadCount.toString(),
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 10,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              );
                            }),

                            SizedBox(width: 8),
                            GestureDetector(
                              onTap: () {
                                Get.to(() => AccountingBaseScreen());
                              },

                              child: Icon(
                                Icons.account_balance,
                                color: Colors.white,
                              ),
                            ),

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
                                      child: Icon(
                                        Icons.menu,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 10),
                  Expanded(
                    child: ListView(
                      padding: EdgeInsets.all(0.0),
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: Obx(() {
                            if (dashboardController.isLoading.value) {
                              return SizedBox(
                                height: 160,
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              );
                            }

                            final sliderList =
                                dashboardController
                                    .alldashboardData
                                    .value
                                    .data
                                    ?.advertisementSliders ??
                                [];

                            if (sliderList.isEmpty) {
                              return SizedBox(
                                height: 130,
                                child: Center(
                                  child: Text("هیچ تبلیغی موجود نیست"),
                                ),
                              );
                            }

                            return CarouselSlider.builder(
                              itemCount: sliderList.length,
                              itemBuilder: (context, index, realIdx) {
                                final item = sliderList[index];
                                final imageUrl = item.adSliderImageUrl;

                                final ImageProvider imageProvider =
                                    (imageUrl != null && imageUrl.isNotEmpty)
                                    ? NetworkImage(imageUrl)
                                    : AssetImage("assets/images/demoslider.png")
                                          as ImageProvider;

                                return Container(
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 0,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    image: DecorationImage(
                                      image: imageProvider,
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                );
                              },
                              options: CarouselOptions(
                                height: 160,
                                autoPlay: true,
                                autoPlayInterval: Duration(seconds: 3),
                                enlargeCenterPage: true,
                                viewportFraction: 1,
                                initialPage: 0,
                                enableInfiniteScroll: true,
                              ),
                            );
                          }),
                        ),
                        SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: Container(
                            height: 110,
                            width: screenWidth,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(
                                12,
                              ), // optional, makes it modern
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(
                                    0.09,
                                  ), // light shadow
                                  spreadRadius: 8,
                                  blurRadius: 8,
                                  offset: Offset(
                                    0,
                                    4,
                                  ), // shadow direction (x,y)
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Column(
                                children: [
                                  Expanded(
                                    flex: 3,
                                    child: Container(
                                      // color: Colors.red,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Obx(
                                                () =>
                                                    dashboardController
                                                            .isLoading
                                                            .value ==
                                                        false
                                                    ? Text(
                                                        userBalanceController
                                                            .balance
                                                            .toString(),
                                                        style: TextStyle(
                                                          fontSize: 18,
                                                          color:
                                                              userBalanceController
                                                                      .selectedIndex ==
                                                                  0
                                                              ? Colors
                                                                    .green // Balance
                                                              : userBalanceController
                                                                        .selectedIndex ==
                                                                    1
                                                              ? Colors
                                                                    .red // Debit
                                                              : userBalanceController
                                                                        .selectedIndex ==
                                                                    2
                                                              ? Colors
                                                                    .blue // Profit
                                                              : userBalanceController
                                                                        .selectedIndex ==
                                                                    3
                                                              ? Colors
                                                                    .amber // Sale
                                                              : AppColors
                                                                    .primaryColor,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      )
                                                    : Text(
                                                        "",
                                                        style: TextStyle(
                                                          fontSize: 18,
                                                          color:
                                                              userBalanceController
                                                                      .selectedIndex ==
                                                                  0
                                                              ? Colors
                                                                    .green // Balance
                                                              : userBalanceController
                                                                        .selectedIndex ==
                                                                    1
                                                              ? Colors
                                                                    .red // Debit
                                                              : userBalanceController
                                                                        .selectedIndex ==
                                                                    2
                                                              ? Colors
                                                                    .blue // Profit
                                                              : userBalanceController
                                                                        .selectedIndex ==
                                                                    3
                                                              ? Colors
                                                                    .amber // Sale
                                                              : AppColors
                                                                    .primaryColor,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                              ),
                                              SizedBox(width: 10),
                                              Text(
                                                box.read("currency_code"),
                                                style: TextStyle(
                                                  fontSize: 11,
                                                  color:
                                                      userBalanceController
                                                              .selectedIndex ==
                                                          0
                                                      ? Colors
                                                            .green // Balance
                                                      : userBalanceController
                                                                .selectedIndex ==
                                                            1
                                                      ? Colors
                                                            .red // Debit
                                                      : userBalanceController
                                                                .selectedIndex ==
                                                            2
                                                      ? Colors
                                                            .blue // Profit
                                                      : userBalanceController
                                                                .selectedIndex ==
                                                            3
                                                      ? Colors
                                                            .amber // Sale
                                                      : AppColors.primaryColor,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Visibility(
                                            visible:
                                                userBalanceController
                                                        .selectedIndex ==
                                                    2 ||
                                                userBalanceController
                                                        .selectedIndex ==
                                                    3,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Obx(
                                                  () =>
                                                      dashboardController
                                                              .isLoading
                                                              .value ==
                                                          false
                                                      ? Text(
                                                          userBalanceController
                                                              .todayvalue
                                                              .toString(),
                                                          style: TextStyle(
                                                            fontSize: 15,
                                                            color:
                                                                userBalanceController
                                                                        .selectedIndex ==
                                                                    0
                                                                ? Colors
                                                                      .green // Balance
                                                                : userBalanceController
                                                                          .selectedIndex ==
                                                                      1
                                                                ? Colors
                                                                      .red // Debit
                                                                : userBalanceController
                                                                          .selectedIndex ==
                                                                      2
                                                                ? Colors
                                                                      .blue // Profit
                                                                : userBalanceController
                                                                          .selectedIndex ==
                                                                      3
                                                                ? Colors
                                                                      .amber // Sale
                                                                : AppColors
                                                                      .primaryColor,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        )
                                                      : Text(
                                                          "",
                                                          style: TextStyle(
                                                            fontSize: 20,
                                                            color:
                                                                userBalanceController
                                                                        .selectedIndex ==
                                                                    1
                                                                ? Colors
                                                                      .red // Debit
                                                                : userBalanceController
                                                                          .selectedIndex ==
                                                                      2
                                                                ? Colors
                                                                      .blue // Profit
                                                                : userBalanceController
                                                                          .selectedIndex ==
                                                                      3
                                                                ? Colors
                                                                      .amber // Sale
                                                                : AppColors
                                                                      .primaryColor,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                ),
                                                SizedBox(width: 10),
                                                Row(
                                                  children: [
                                                    Text(
                                                      box.read("currency_code"),
                                                      style: TextStyle(
                                                        fontSize: 10,
                                                        color:
                                                            userBalanceController
                                                                    .selectedIndex ==
                                                                0
                                                            ? Colors
                                                                  .green // Balance
                                                            : userBalanceController
                                                                      .selectedIndex ==
                                                                  1
                                                            ? Colors
                                                                  .red // Debit
                                                            : userBalanceController
                                                                      .selectedIndex ==
                                                                  2
                                                            ? Colors
                                                                  .blue // Profit
                                                            : userBalanceController
                                                                      .selectedIndex ==
                                                                  3
                                                            ? Colors
                                                                  .amber // Sale
                                                            : AppColors
                                                                  .primaryColor,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),

                                  Expanded(
                                    flex: 2,
                                    child: Container(
                                      // color: Colors.green,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: List.generate(5, (index) {
                                          final isSelected =
                                              selectedIndex == index;
                                          return GestureDetector(
                                            onTap: () {
                                              setState(() {
                                                selectedIndex = index;
                                                if (index == 0) {
                                                  titleKey.value = "BALANCE";
                                                  userBalanceController
                                                          .balance
                                                          .value =
                                                      dashboardController
                                                          .alldashboardData
                                                          .value
                                                          .data!
                                                          .balance
                                                          .toString();
                                                  userBalanceController
                                                          .selectedIndex
                                                          .value =
                                                      0;
                                                  print(
                                                    userBalanceController
                                                        .selectedIndex
                                                        .toString(),
                                                  );
                                                } else if (index == 1) {
                                                  titleKey.value = "DEBIT";
                                                  userBalanceController
                                                          .balance
                                                          .value =
                                                      dashboardController
                                                          .alldashboardData
                                                          .value
                                                          .data!
                                                          .loanBalance
                                                          .toString();

                                                  userBalanceController
                                                          .selectedIndex
                                                          .value =
                                                      1;
                                                  print(
                                                    userBalanceController
                                                        .selectedIndex
                                                        .toString(),
                                                  );
                                                } else if (index == 2) {
                                                  titleKey.value = "PROFIT";
                                                  userBalanceController
                                                          .balance
                                                          .value =
                                                      dashboardController
                                                          .alldashboardData
                                                          .value
                                                          .data!
                                                          .totalRevenue
                                                          .toString();
                                                  userBalanceController
                                                          .todayvalue
                                                          .value =
                                                      dashboardController
                                                          .alldashboardData
                                                          .value
                                                          .data!
                                                          .todayProfit
                                                          .toString();
                                                  userBalanceController
                                                          .selectedIndex
                                                          .value =
                                                      2;
                                                } else if (index == 3) {
                                                  titleKey.value = "SALE";
                                                  userBalanceController
                                                          .balance
                                                          .value =
                                                      dashboardController
                                                          .alldashboardData
                                                          .value
                                                          .data!
                                                          .totalSoldAmount
                                                          .toString();
                                                  userBalanceController
                                                          .todayvalue
                                                          .value =
                                                      dashboardController
                                                          .alldashboardData
                                                          .value
                                                          .data!
                                                          .todaySale
                                                          .toString();
                                                  userBalanceController
                                                          .selectedIndex
                                                          .value =
                                                      3;
                                                } else if (index == 4) {
                                                  title.value = titleKey.value =
                                                      "COMMISSION";
                                                  userBalanceController
                                                          .balance
                                                          .value =
                                                      dashboardController
                                                          .alldashboardData
                                                          .value
                                                          .data!
                                                          .userInfo!
                                                          .totalearning
                                                          .toString();
                                                  userBalanceController
                                                          .selectedIndex
                                                          .value =
                                                      4;
                                                } else {
                                                  title.value = "Unknown";
                                                }
                                                print(title);
                                              });
                                            },
                                            child: Obx(() {
                                              final item = items[index];
                                              return Container(
                                                decoration: BoxDecoration(
                                                  color: isSelected
                                                      ? index == 0
                                                            ? Colors
                                                                  .green // Balance
                                                            : index == 1
                                                            ? Colors
                                                                  .red // Debit / Loan
                                                            : index == 2
                                                            ? Colors
                                                                  .blue // Profit
                                                            : index == 3
                                                            ? Colors
                                                                  .amber // Sale / Gold
                                                            : AppColors
                                                                  .primaryColor
                                                      : Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsets.symmetric(
                                                    horizontal: 8,
                                                  ),
                                                  child: Center(
                                                    child: Text(
                                                      textAlign:
                                                          TextAlign.center,
                                                      item['name']!,
                                                      style: TextStyle(
                                                        fontSize: 13,
                                                        color: isSelected
                                                            ? Colors.white
                                                            : Colors.black,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }),
                                          );
                                        }),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 15),
                          child: GestureDetector(
                            onTap: () {
                              mypagecontroller.openSubPage(ServiceScreen());
                              categorisListController.fetchcategories();
                            },
                            child: Container(
                              height: 50,
                              width: screenWidth,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: AppColors.primarycolor2,
                              ),
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 10),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Image.asset(
                                      "assets/icons/menu.png",
                                      color: Colors.white,
                                      height: 22,
                                    ),
                                    KText(
                                      text: languagesController.tr(
                                        "VIEW_PRODUCTS",
                                      ),
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    Icon(
                                      Icons.arrow_forward,
                                      color: Colors.white,
                                      size: 30,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: DefaultButton1(
                            height: 45,
                            width: screenWidth,
                            buttonName: languagesController.tr(
                              "CREDIT_TRANSFER",
                            ),
                            onpressed: () {
                              mypagecontroller.openSubPage(CreditTransfer());
                            },
                          ),
                        ),
                        SizedBox(height: 8),
                        Obx(
                          () => historyController.isLoading.value == true
                              ? Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Center(
                                      child: CircularProgressIndicator(
                                        color: AppColors.primaryColor,
                                      ),
                                    ),
                                  ],
                                )
                              : SizedBox(),
                        ),
                        Obx(
                          () => historyController.isLoading.value == false
                              ? Container(
                                  child:
                                      historyController
                                          .allorderlist
                                          .value
                                          .data!
                                          .orders
                                          .isNotEmpty
                                      ? SizedBox()
                                      : Center(
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Image.asset(
                                                "assets/icons/empty.png",
                                                height: 80,
                                              ),
                                              Text("No Data found"),
                                            ],
                                          ),
                                        ),
                                )
                              : SizedBox(),
                        ),
                        Container(
                          height: 400,
                          width: screenWidth,
                          child: Obx(
                            () =>
                                historyController.isLoading.value == false &&
                                    historyController.finalList.isNotEmpty
                                ? RefreshIndicator(
                                    onRefresh: refresh,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                      ),
                                      child: ListView.separated(
                                        padding: EdgeInsets.all(0.0),
                                        shrinkWrap: false,
                                        physics:
                                            AlwaysScrollableScrollPhysics(),
                                        controller: scrollController,
                                        separatorBuilder: (context, index) {
                                          return SizedBox(height: 5);
                                        },
                                        itemCount:
                                            historyController.finalList.length,
                                        itemBuilder: (context, index) {
                                          final data = historyController
                                              .finalList[index];
                                          return GestureDetector(
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      OrderDetailsScreen(
                                                        createDate: data
                                                            .createdAt
                                                            .toString(),
                                                        status: data.status
                                                            .toString(),
                                                        rejectReason: data
                                                            .rejectReason
                                                            .toString(),
                                                        companyName: data
                                                            .bundle!
                                                            .service!
                                                            .company!
                                                            .companyName
                                                            .toString(),
                                                        bundleTitle: data
                                                            .bundle!
                                                            .bundleTitle!
                                                            .toString(),
                                                        rechargebleAccount: data
                                                            .rechargebleAccount!
                                                            .toString(),
                                                        validityType:
                                                            data
                                                                .bundle
                                                                ?.validityType
                                                                ?.toString() ??
                                                            "",
                                                        sellingPrice: data
                                                            .bundle!
                                                            .sellingPrice
                                                            .toString(),
                                                        orderID: data.id!
                                                            .toString(),
                                                        resellerName:
                                                            dashboardController
                                                                .alldashboardData
                                                                .value
                                                                .data!
                                                                .userInfo!
                                                                .contactName
                                                                .toString(),
                                                        resellerPhone:
                                                            dashboardController
                                                                .alldashboardData
                                                                .value
                                                                .data!
                                                                .userInfo!
                                                                .phone
                                                                .toString(),
                                                        companyLogo: data
                                                            .bundle!
                                                            .service!
                                                            .company!
                                                            .companyLogo
                                                            .toString(),
                                                      ),
                                                ),
                                              );
                                            },
                                            child: Container(
                                              height: 60,
                                              width: screenWidth,
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                  width: 1,
                                                  color: Colors.grey.shade200,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                color: AppColors
                                                    .listbuilderboxColor,
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.all(
                                                  5.0,
                                                ),
                                                child: Row(
                                                  children: [
                                                    Container(
                                                      height: 40,
                                                      width: 40,
                                                      decoration: BoxDecoration(
                                                        image: DecorationImage(
                                                          fit: BoxFit.fill,
                                                          image:
                                                              CachedNetworkImageProvider(
                                                                data
                                                                    .bundle!
                                                                    .service!
                                                                    .company!
                                                                    .companyLogo
                                                                    .toString(),
                                                              ),
                                                        ),
                                                        shape: BoxShape.circle,
                                                      ),
                                                    ),
                                                    SizedBox(width: 5),
                                                    Expanded(
                                                      flex: 3,
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets.only(
                                                              left: 5,
                                                            ),
                                                        child: Column(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Flexible(
                                                              child: KText(
                                                                text: data
                                                                    .bundle!
                                                                    .bundleTitle
                                                                    .toString(),
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontSize: 14,
                                                                isCustomFont:
                                                                    false,
                                                              ),
                                                            ),
                                                            Text(
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                              data.rechargebleAccount
                                                                  .toString(),
                                                              style: TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                fontSize: 14,
                                                                color:
                                                                    Colors.grey,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(width: 5),
                                                    Expanded(
                                                      flex: 2,
                                                      child: Row(
                                                        children: [
                                                          Text(
                                                            NumberFormat.currency(
                                                              locale: 'en_US',
                                                              symbol: '',
                                                              decimalDigits: 2,
                                                            ).format(
                                                              double.parse(
                                                                data
                                                                    .bundle!
                                                                    .sellingPrice
                                                                    .toString(),
                                                              ),
                                                            ),
                                                            style: TextStyle(
                                                              fontSize: 11,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                            ),
                                                          ),
                                                          SizedBox(width: 2),
                                                          Text(
                                                            " " +
                                                                box.read(
                                                                  "currency_code",
                                                                ),
                                                            style: TextStyle(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              fontSize: 11,
                                                              color:
                                                                  Colors.grey,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),

                                                    // Expanded(
                                                    //   flex: 2,
                                                    //   child: Container(
                                                    //     child: Column(
                                                    //       mainAxisAlignment:
                                                    //           MainAxisAlignment
                                                    //               .center,
                                                    //       children: [
                                                    //         Text(
                                                    //           data.status
                                                    //                       .toString() ==
                                                    //                   "0"
                                                    //               ? languagesController.tr(
                                                    //                   "PENDING",
                                                    //                 )
                                                    //               : data.status
                                                    //                         .toString() ==
                                                    //                     "1"
                                                    //               ? languagesController.tr(
                                                    //                   "CONFIRMED",
                                                    //                 )
                                                    //               : languagesController.tr(
                                                    //                   "REJECTED",
                                                    //                 ),
                                                    //           style: TextStyle(
                                                    //             fontSize: 12,
                                                    //             color: Colors
                                                    //                 .black,
                                                    //             fontWeight:
                                                    //                 FontWeight
                                                    //                     .w600,
                                                    //           ),
                                                    //         ),
                                                    //       ],
                                                    //     ),
                                                    //   ),
                                                    // ),
                                                    Expanded(
                                                      flex: 2,
                                                      child: Center(
                                                        child:
                                                            data.status
                                                                    .toString() ==
                                                                "0"
                                                            ? Lottie.asset(
                                                                "assets/loties/pending.json",
                                                                width: 45,
                                                                height: 45,
                                                                fit: BoxFit
                                                                    .contain,
                                                                repeat: true,
                                                              )
                                                            : Image.asset(
                                                                data.status.toString() ==
                                                                        "1"
                                                                    ? "assets/icons/confirmed.png"
                                                                    : "assets/icons/rejected.png",
                                                                width: 32,
                                                                height: 32,
                                                                fit: BoxFit
                                                                    .contain,
                                                              ),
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
                                  )
                                : historyController.finalList.isEmpty
                                ? SizedBox()
                                : RefreshIndicator(
                                    onRefresh: refresh,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                      ),
                                      child: ListView.separated(
                                        padding: EdgeInsets.all(0.0),
                                        shrinkWrap: false,
                                        physics:
                                            AlwaysScrollableScrollPhysics(),
                                        controller: scrollController,
                                        separatorBuilder: (context, index) {
                                          return SizedBox(height: 5);
                                        },
                                        itemCount:
                                            historyController.finalList.length,
                                        itemBuilder: (context, index) {
                                          final data = historyController
                                              .finalList[index];
                                          return GestureDetector(
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      OrderDetailsScreen(
                                                        createDate: data
                                                            .createdAt
                                                            .toString(),
                                                        status: data.status
                                                            .toString(),
                                                        rejectReason: data
                                                            .rejectReason
                                                            .toString(),
                                                        companyName: data
                                                            .bundle!
                                                            .service!
                                                            .company!
                                                            .companyName
                                                            .toString(),
                                                        bundleTitle: data
                                                            .bundle!
                                                            .bundleTitle!
                                                            .toString(),
                                                        rechargebleAccount: data
                                                            .rechargebleAccount!
                                                            .toString(),
                                                        validityType:
                                                            data
                                                                .bundle
                                                                ?.validityType
                                                                ?.toString() ??
                                                            "",
                                                        sellingPrice: data
                                                            .bundle!
                                                            .sellingPrice
                                                            .toString(),
                                                        orderID: data.id!
                                                            .toString(),
                                                        resellerName:
                                                            dashboardController
                                                                .alldashboardData
                                                                .value
                                                                .data!
                                                                .userInfo!
                                                                .contactName
                                                                .toString(),
                                                        resellerPhone:
                                                            dashboardController
                                                                .alldashboardData
                                                                .value
                                                                .data!
                                                                .userInfo!
                                                                .phone
                                                                .toString(),
                                                        companyLogo: data
                                                            .bundle!
                                                            .service!
                                                            .company!
                                                            .companyLogo
                                                            .toString(),
                                                      ),
                                                ),
                                              );
                                            },
                                            child: Container(
                                              height: 60,
                                              width: screenWidth,
                                              decoration: BoxDecoration(
                                                // border: Border.all(
                                                //   width: 1,
                                                //   color: Colors.grey,
                                                // ),
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                color: AppColors
                                                    .listbuilderboxColor,
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.all(
                                                  5.0,
                                                ),
                                                child: Row(
                                                  children: [
                                                    Container(
                                                      height: 40,
                                                      width: 40,
                                                      decoration: BoxDecoration(
                                                        image: DecorationImage(
                                                          fit: BoxFit.fill,
                                                          image:
                                                              CachedNetworkImageProvider(
                                                                data
                                                                    .bundle!
                                                                    .service!
                                                                    .company!
                                                                    .companyLogo
                                                                    .toString(),
                                                              ),
                                                        ),
                                                        shape: BoxShape.circle,
                                                      ),
                                                    ),
                                                    SizedBox(width: 5),
                                                    Expanded(
                                                      flex: 2,
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets.only(
                                                              left: 5,
                                                            ),
                                                        child: Column(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Flexible(
                                                              child: Text(
                                                                data
                                                                    .bundle!
                                                                    .bundleTitle
                                                                    .toString(),
                                                                style: TextStyle(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontSize: 14,
                                                                ),
                                                              ),
                                                            ),
                                                            Text(
                                                              data.rechargebleAccount
                                                                  .toString(),
                                                              style: TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                fontSize: 12,
                                                                color:
                                                                    Colors.grey,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(width: 5),
                                                    Expanded(
                                                      flex: 2,
                                                      child: Row(
                                                        children: [
                                                          Text(
                                                            NumberFormat.currency(
                                                              locale: 'en_US',
                                                              symbol: '',
                                                              decimalDigits: 2,
                                                            ).format(
                                                              double.parse(
                                                                data
                                                                    .bundle!
                                                                    .sellingPrice
                                                                    .toString(),
                                                              ),
                                                            ),
                                                            style: TextStyle(
                                                              fontSize: 11,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                            ),
                                                          ),
                                                          SizedBox(width: 2),
                                                          Text(
                                                            " " +
                                                                box.read(
                                                                  "currency_code",
                                                                ),
                                                            style: TextStyle(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              fontSize: 11,
                                                              color:
                                                                  Colors.grey,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    Expanded(
                                                      flex: 2,
                                                      child: Container(
                                                        child: Column(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            // Icon(
                                                            //   Icons.check,
                                                            //   color: Colors.green,
                                                            //   size: 14,
                                                            // ),
                                                            Text(
                                                              data.status
                                                                          .toString() ==
                                                                      "0"
                                                                  ? languagesController.tr(
                                                                      "PENDING",
                                                                    )
                                                                  : data.status
                                                                            .toString() ==
                                                                        "1"
                                                                  ? languagesController.tr(
                                                                      "CONFIRMED",
                                                                    )
                                                                  : languagesController.tr(
                                                                      "REJECTED",
                                                                    ),
                                                              style: TextStyle(
                                                                fontSize: 12,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                            ),
                                                            // Text(
                                                            //   "2 days ago",
                                                            //   style: TextStyle(
                                                            //     color: Colors.green,
                                                            //     fontSize: 10,
                                                            //     fontWeight:
                                                            //         FontWeight.w600,
                                                            //   ),
                                                            // ),
                                                          ],
                                                        ),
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
                                  ),
                          ),
                        ),

                        SizedBox(height: 80),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }
    });
  }

  void showNotificationPopup(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.35),
      builder: (context) {
        return Dialog(
          alignment: Alignment.topRight,
          insetPadding: const EdgeInsets.only(
            top: 70,
            right: 15,
            left: 25,
            bottom: 30,
          ),
          backgroundColor: Colors.transparent,
          child: Container(
            width: MediaQuery.of(context).size.width,
            constraints: const BoxConstraints(maxHeight: 480),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.12),
                  blurRadius: 20,
                  spreadRadius: 2,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Obx(() {
              final isLoading = notificationController.isLoading.value;

              final notifications =
                  notificationController
                      .allnotificationlist
                      .value
                      .data
                      ?.notifications ??
                  [];

              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(18, 16, 12, 12),
                    child: Row(
                      children: [
                        Container(
                          height: 38,
                          width: 38,
                          decoration: BoxDecoration(
                            color: AppColors.primaryColor.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            Icons.notifications_none_rounded,
                            color: AppColors.primaryColor,
                            size: 23,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            languagesController.tr("NOTIFICATIONS"),
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            Get.back();
                          },
                          icon: const Icon(
                            Icons.close_rounded,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Divider(height: 1, thickness: 1, color: Colors.grey.shade200),

                  if (isLoading)
                    const SizedBox(
                      height: 250,
                      child: Center(child: CircularProgressIndicator()),
                    )
                  else if (notifications.isEmpty)
                    SizedBox(
                      height: 250,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.notifications_off_outlined,
                            size: 55,
                            color: Colors.grey.shade400,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            languagesController.tr("NO_NOTIFICATIONS"),
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade600,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    Flexible(
                      child: ListView.separated(
                        shrinkWrap: true,
                        padding: EdgeInsets.zero,

                        // Popup-এ শুধু latest 10 notifications দেখাবে
                        itemCount: notifications.length > 10
                            ? 10
                            : notifications.length,

                        separatorBuilder: (context, index) {
                          return Divider(
                            height: 1,
                            thickness: 1,
                            indent: 70,
                            color: Colors.grey.shade200,
                          );
                        },

                        itemBuilder: (context, index) {
                          final notification = notifications[index];

                          return InkWell(
                            onTap: () async {
                              Get.back();

                              await Get.to(
                                () => NotificationDetailsPage(
                                  notification: notification,
                                ),
                              );

                              await notificationController.fetchData();
                            },
                            child: Container(
                              color: notification.isRead == false
                                  ? AppColors.primaryColor.withOpacity(0.05)
                                  : Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                                vertical: 13,
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Stack(
                                    clipBehavior: Clip.none,
                                    children: [
                                      Container(
                                        height: 43,
                                        width: 43,
                                        decoration: BoxDecoration(
                                          color: notification.isRead == false
                                              ? AppColors.primaryColor
                                                    .withOpacity(0.13)
                                              : Colors.grey.shade100,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          Icons.notifications_rounded,
                                          size: 21,
                                          color: notification.isRead == false
                                              ? AppColors.primaryColor
                                              : Colors.grey,
                                        ),
                                      ),

                                      if (notification.isRead == false)
                                        Positioned(
                                          right: 1,
                                          top: 1,
                                          child: Container(
                                            height: 9,
                                            width: 9,
                                            decoration: BoxDecoration(
                                              color: Colors.red,
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                color: Colors.white,
                                                width: 1.5,
                                              ),
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),

                                  const SizedBox(width: 12),

                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          notification.title ?? "",
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight:
                                                notification.isRead == false
                                                ? FontWeight.bold
                                                : FontWeight.w600,
                                            color: Colors.black87,
                                          ),
                                        ),

                                        const SizedBox(height: 4),

                                        Text(
                                          notification.message ?? "",
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 12,
                                            height: 1.4,
                                            color: Colors.grey.shade600,
                                          ),
                                        ),

                                        const SizedBox(height: 6),

                                        Text(
                                          notification.createdAt == null
                                              ? ""
                                              : DateFormat(
                                                  "dd MMM yyyy, hh:mm a",
                                                ).format(
                                                  notification.createdAt!
                                                      .toLocal(),
                                                ),
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: Colors.grey.shade500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                  Divider(height: 1, thickness: 1, color: Colors.grey.shade200),

                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: SizedBox(
                      width: double.infinity,
                      height: 45,
                      child: ElevatedButton(
                        onPressed: () async {
                          Get.back();

                          await Get.to(() => const AllNotificationsPage());

                          await notificationController.fetchData();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryColor,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          languagesController.tr("VIEW_ALL"),
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }),
          ),
        );
      },
    );
  }
}
