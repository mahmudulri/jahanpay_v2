import 'package:jahanpay/utils/colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:jahanpay/controllers/dashboard_controller.dart';
import 'package:jahanpay/controllers/drawer_controller.dart';
import 'package:jahanpay/global_controller/languages_controller.dart';
import 'package:jahanpay/global_controller/page_controller.dart';
import 'package:jahanpay/screens/add_new_user.dart';
import 'package:jahanpay/widgets/bottomsheet.dart';
import 'package:jahanpay/widgets/drawer.dart';
import '../controllers/payments_controller.dart';
import '../global_controller/font_controller.dart';
import '../widgets/custom_text.dart';
import 'create_payments_screen.dart';

class ReceiptsScreen extends StatefulWidget {
  const ReceiptsScreen({super.key});

  @override
  State<ReceiptsScreen> createState() => _ReceiptsScreenState();
}

final Mypagecontroller mypagecontroller = Get.find();

LanguagesController languagesController = Get.put(LanguagesController());

class _ReceiptsScreenState extends State<ReceiptsScreen> {
  List orderStatus = [];
  String defaultValue = "";

  String secondDropDown = "";
  @override
  void initState() {
    super.initState();
    paymentsController.fetchpayments();
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: AppColors.primaryColor,
        statusBarIconBrightness: Brightness.light, // For Android
        statusBarBrightness: Brightness.light, // For iOS
      ),
    );
  }

  final box = GetStorage();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final dashboardController = Get.find<DashboardController>();
  MyDrawerController drawerController = Get.put(MyDrawerController());

  PaymentsController paymentsController = Get.put(PaymentsController());

  @override
  Widget build(BuildContext context) {
    var screenHeight = MediaQuery.of(context).size.height;
    var screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      resizeToAvoidBottomInset: false,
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
                      GestureDetector(
                        onTap: () {
                          mypagecontroller.handleBack();
                          ;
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
                          text: languagesController.tr(
                            "PAYMENT_RECEIPT_REQUEST",
                          ),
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
            ),
            SizedBox(height: 10),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 2,
                      offset: Offset(0, 0),
                    ),
                  ],
                  borderRadius: BorderRadius.circular(8),
                ),
                width: screenWidth,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          mypagecontroller.openSubPage(CreatePaymentsScreen());
                        },
                        child: Container(
                          height: 50,
                          width: screenWidth,
                          child: Obx(
                            () => Container(
                              decoration: BoxDecoration(
                                color: Color(0xff04B75D),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Stack(
                                children: [
                                  Positioned.fill(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        gradient: LinearGradient(
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                          colors: [
                                            Colors.white.withOpacity(
                                              0.3,
                                            ), // উপরের দিকের হালকা সাদা
                                            Colors.transparent, // নিচে স্বচ্ছ
                                          ],
                                        ),
                                      ),
                                      child: Center(
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.add,
                                              color: Colors.white,
                                            ),
                                            SizedBox(width: 10),
                                            KText(
                                              text: languagesController.tr(
                                                "ADD_NEW_RECEIPT",
                                              ),
                                              color: Colors.white,
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            width: 1,
                            color: Colors.grey.shade300,
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              icon: FaIcon(
                                FontAwesomeIcons.chevronDown,
                                color: Colors.grey,
                              ),
                              isDense: true,
                              value: defaultValue,
                              isExpanded: true,
                              items: [
                                DropdownMenuItem(
                                  value: "",
                                  child: KText(
                                    text: languagesController.tr("ALL"),
                                    fontSize: screenWidth * 0.040,
                                  ),
                                ),
                                ...orderStatus.map<DropdownMenuItem<String>>((
                                  data,
                                ) {
                                  return DropdownMenuItem(
                                    value: data['value'],
                                    child: KText(text: data['title']),
                                  );
                                }).toList(),
                              ],
                              onChanged: (value) {},
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            width: 1,
                            color: Colors.grey.shade300,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Icon(
                                Icons.search_sharp,
                                color: Colors.grey,
                                size: screenHeight * 0.040,
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: Obx(
                                  () => TextField(
                                    decoration: InputDecoration(
                                      hintText: languagesController.tr(
                                        "SEARCH",
                                      ),
                                      border: InputBorder.none,
                                      hintStyle: TextStyle(
                                        color: Colors.grey,
                                        fontSize: screenWidth * 0.040,
                                        fontFamily:
                                            box.read("language").toString() ==
                                                "Fa"
                                            ? Get.find<FontController>()
                                                  .currentFont
                                            : null,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
            Expanded(
              child: Container(
                width: screenWidth,
                // color: Colors.grey,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  child: Obx(
                    () => paymentsController.isLoading.value == false
                        ? ListView.separated(
                            physics: BouncingScrollPhysics(),
                            padding: EdgeInsets.all(0),
                            separatorBuilder: (context, index) {
                              return SizedBox(height: 10);
                            },
                            itemCount: paymentsController
                                .allpaymentslist
                                .value
                                .data!
                                .payments
                                .length,
                            itemBuilder: (context, index) {
                              final data = paymentsController
                                  .allpaymentslist
                                  .value
                                  .data!
                                  .payments[index];
                              return GestureDetector(
                                onTap: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) {
                                      return AlertDialog(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            17,
                                          ),
                                        ),
                                        contentPadding: EdgeInsets.zero,
                                        content: PaymentDialog(
                                          status: data.status?.toString() ?? "",
                                          paymentmethod:
                                              data.paymentMethod?.methodName
                                                  ?.toString() ??
                                              "",
                                          amount: data.amount?.toString() ?? "",
                                          performedByName:
                                              data.performedByName
                                                  ?.toString() ??
                                              "",
                                          currency:
                                              data.currency?.code?.toString() ??
                                              "",
                                          notes: data.notes?.toString() ?? "",
                                          date:
                                              data.paymentDate?.toString() ??
                                              "",
                                          image1: data.paymentImageUrl
                                              ?.toString(),
                                          image2: data.extraImage1Url
                                              ?.toString(),
                                          image3: data.extraImage2Url
                                              ?.toString(),
                                        ),
                                      );
                                    },
                                  );
                                },
                                child: Container(
                                  height: 230,
                                  width: screenWidth,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      width: 1,
                                      color: data.status.toString() == "pending"
                                          ? const Color(0xffFFC107)
                                          : data.status.toString() ==
                                                "completed"
                                          ? Colors.green
                                          : const Color(0xffFF4842),
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      /// ================================
                                      /// AMOUNT HEADER
                                      /// ================================
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            color:
                                                data.status.toString() ==
                                                    "pending"
                                                ? const Color(
                                                    0xffFFC107,
                                                  ).withOpacity(0.12)
                                                : data.status.toString() ==
                                                      "completed"
                                                ? Colors.green.withOpacity(0.12)
                                                : const Color(
                                                    0xffFF4842,
                                                  ).withOpacity(0.4),
                                            borderRadius:
                                                const BorderRadius.only(
                                                  topRight: Radius.circular(10),
                                                  topLeft: Radius.circular(10),
                                                ),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                            ),
                                            child: Row(
                                              children: [
                                                Expanded(
                                                  child: KText(
                                                    text: languagesController
                                                        .tr("AMOUNT"),
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                ),

                                                const SizedBox(width: 8),

                                                Flexible(
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      Flexible(
                                                        child: Text(
                                                          data.amount
                                                                  ?.toString() ??
                                                              "",
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style:
                                                              const TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w700,
                                                              ),
                                                        ),
                                                      ),

                                                      const SizedBox(width: 4),

                                                      KText(
                                                        text:
                                                            data
                                                                .currency
                                                                ?.symbol
                                                                ?.toString() ??
                                                            "",
                                                        fontWeight:
                                                            FontWeight.w700,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),

                                      /// ================================
                                      /// PAYMENT DETAILS
                                      /// ================================
                                      Expanded(
                                        flex: 4,
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                          ),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: [
                                              /// PAYMENT METHOD
                                              _paymentInfoRow(
                                                label: languagesController.tr(
                                                  "PAYMENT_METHOD",
                                                ),
                                                value:
                                                    data
                                                        .paymentMethod
                                                        ?.methodName
                                                        ?.toString() ??
                                                    "",
                                              ),

                                              /// PERFORMED BY
                                              _paymentInfoRow(
                                                label: languagesController.tr(
                                                  "PERFORMED_BY",
                                                ),
                                                value:
                                                    data.performedByName
                                                        ?.toString() ??
                                                    "",
                                              ),

                                              /// NOTES
                                              _paymentInfoRow(
                                                label: languagesController.tr(
                                                  "NOTES",
                                                ),
                                                value:
                                                    data.notes?.toString() ??
                                                    "",
                                              ),

                                              /// STATUS
                                              Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Expanded(
                                                    flex: 4,
                                                    child: KText(
                                                      text: languagesController
                                                          .tr("STATUS"),
                                                    ),
                                                  ),

                                                  const SizedBox(width: 8),

                                                  Flexible(
                                                    flex: 6,
                                                    child: Align(
                                                      alignment:
                                                          Alignment.centerRight,
                                                      child: Container(
                                                        constraints:
                                                            const BoxConstraints(
                                                              maxWidth: 140,
                                                            ),
                                                        padding:
                                                            const EdgeInsets.symmetric(
                                                              horizontal: 7,
                                                              vertical: 3,
                                                            ),
                                                        decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                8,
                                                              ),
                                                          color:
                                                              data.status
                                                                      .toString() ==
                                                                  "pending"
                                                              ? Colors.grey
                                                              : data.status
                                                                        .toString() ==
                                                                    "completed"
                                                              ? Colors.green
                                                              : const Color(
                                                                  0xffFF4842,
                                                                ).withOpacity(
                                                                  0.4,
                                                                ),
                                                        ),
                                                        child: Text(
                                                          data.status
                                                                  ?.toString() ??
                                                              "",
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          textAlign:
                                                              TextAlign.center,
                                                          style:
                                                              const TextStyle(
                                                                color: Colors
                                                                    .white,
                                                                fontSize: 12,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),

                                              /// DATE
                                              _paymentInfoRow(
                                                label: languagesController.tr(
                                                  "DATE",
                                                ),
                                                value:
                                                    data.paymentDate == null ||
                                                        data.paymentDate
                                                            .toString()
                                                            .isEmpty
                                                    ? ""
                                                    : DateFormat(
                                                        'dd MMM yyyy',
                                                      ).format(
                                                        DateTime.parse(
                                                          data.paymentDate
                                                              .toString(),
                                                        ),
                                                      ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),

                                      /// ================================
                                      /// PAYMENT IMAGES
                                      /// ================================
                                      Expanded(
                                        flex: 2,
                                        child: SizedBox(
                                          width: screenWidth,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                            ),
                                            child: ListView(
                                              scrollDirection: Axis.horizontal,
                                              physics:
                                                  const BouncingScrollPhysics(),
                                              children: [
                                                /// PAYMENT IMAGE
                                                _paymentImageBox(
                                                  imageUrl: data.paymentImageUrl
                                                      ?.toString(),
                                                ),

                                                const SizedBox(width: 5),

                                                /// EXTRA IMAGE 1
                                                _paymentImageBox(
                                                  imageUrl: data.extraImage1Url
                                                      ?.toString(),
                                                ),

                                                const SizedBox(width: 5),

                                                /// EXTRA IMAGE 2
                                                _paymentImageBox(
                                                  imageUrl: data.extraImage2Url
                                                      ?.toString(),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),

                                      const SizedBox(height: 5),
                                    ],
                                  ),
                                ),
                              );
                            },
                          )
                        : Center(child: CircularProgressIndicator()),
                  ),
                ),
              ),
            ),
            SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _paymentInfoRow({required String label, required String value}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        /// LEFT LABEL
        Expanded(
          flex: 4,
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 13),
          ),
        ),

        const SizedBox(width: 8),

        /// RIGHT VALUE
        Expanded(
          flex: 6,
          child: Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.right,
            style: const TextStyle(fontSize: 13),
          ),
        ),
      ],
    );
  }

  Widget _paymentImageBox({String? imageUrl}) {
    final String url = imageUrl?.trim() ?? "";

    return Container(
      width: 120,
      height: 100,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: url.isEmpty
            ? Image.asset('assets/icons/no_image.png', fit: BoxFit.contain)
            : Image.network(
                url,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Image.asset(
                    'assets/icons/no_image.png',
                    fit: BoxFit.contain,
                  );
                },
              ),
      ),
    );
  }
}

class PaymentDialog extends StatelessWidget {
  PaymentDialog({
    super.key,
    this.status,
    this.paymentmethod,
    this.amount,
    this.performedByName,
    this.notes,
    this.currency,
    this.date,
    this.image1,
    this.image2,
    this.image3,
  });

  String? status;
  String? paymentmethod;
  String? amount;
  String? performedByName;
  String? notes;
  String? currency;
  String? date;
  String? image1;
  String? image2;
  String? image3;

  final box = GetStorage();

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      height: 500,
      width: screenWidth,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Container(
              height: 420,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  width: 1,
                  color: status.toString() == "pending"
                      ? const Color(0xffFFC107)
                      : status.toString() == "completed"
                      ? Colors.green
                      : const Color(0xffFF4842),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                child: Column(
                  children: [
                    /// STATUS IMAGE
                    Container(
                      height: 60,
                      width: 60,
                      padding: const EdgeInsets.all(5),
                      child: Image.asset(
                        status.toString() == "pending"
                            ? "assets/icons/pending.png"
                            : status.toString() == "completed"
                            ? "assets/icons/successful.png"
                            : "assets/icons/rejected.png",
                        height: 60,
                      ),
                    ),

                    /// STATUS TEXT
                    KText(
                      text: status.toString() == "pending"
                          ? languagesController.tr("PENDING")
                          : status.toString() == "completed"
                          ? languagesController.tr("COMPLETED")
                          : languagesController.tr("REJECTED"),
                      color: status.toString() == "pending"
                          ? const Color(0xffFFC107)
                          : status.toString() == "completed"
                          ? Colors.green
                          : Colors.red,
                      fontWeight: FontWeight.w500,
                    ),

                    const SizedBox(height: 10),

                    /// IMAGES
                    SizedBox(
                      height: 80,
                      width: double.infinity,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics(),
                        children: [
                          Container(
                            width: 120,
                            height: 80,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child:
                                  image1 == null ||
                                      image1.toString().trim().isEmpty
                                  ? Image.asset(
                                      'assets/icons/no_image.png',
                                      fit: BoxFit.contain,
                                    )
                                  : Image.network(
                                      image1.toString(),
                                      fit: BoxFit.contain,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                            return Image.asset(
                                              'assets/icons/no_image.png',
                                              fit: BoxFit.contain,
                                            );
                                          },
                                    ),
                            ),
                          ),

                          const SizedBox(width: 5),

                          Container(
                            width: 120,
                            height: 80,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child:
                                  image2 == null ||
                                      image2.toString().trim().isEmpty
                                  ? Image.asset(
                                      'assets/icons/no_image.png',
                                      fit: BoxFit.contain,
                                    )
                                  : Image.network(
                                      image2.toString(),
                                      fit: BoxFit.contain,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                            return Image.asset(
                                              'assets/icons/no_image.png',
                                              fit: BoxFit.contain,
                                            );
                                          },
                                    ),
                            ),
                          ),

                          const SizedBox(width: 5),

                          Container(
                            width: 120,
                            height: 80,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child:
                                  image3 == null ||
                                      image3.toString().trim().isEmpty
                                  ? Image.asset(
                                      'assets/icons/no_image.png',
                                      fit: BoxFit.contain,
                                    )
                                  : Image.network(
                                      image3.toString(),
                                      fit: BoxFit.contain,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                            return Image.asset(
                                              'assets/icons/no_image.png',
                                              fit: BoxFit.contain,
                                            );
                                          },
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 35),

                    /// PAYMENT METHOD
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 4,
                          child: Text(
                            languagesController.tr("PAYMENT_METHOD"),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Color(0xff637381),
                              fontSize: 15,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          flex: 6,
                          child: Text(
                            paymentmethod?.toString() ?? "",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.right,
                            style: TextStyle(
                              color: const Color(0xff637381),
                              fontSize: 15,
                              fontFamily:
                                  box.read("language").toString() == "Fa"
                                  ? Get.find<FontController>().currentFont
                                  : null,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    /// AMOUNT
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 4,
                          child: Text(
                            languagesController.tr("AMOUNT"),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Color(0xff637381),
                              fontSize: 15,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          flex: 6,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Flexible(
                                child: Text(
                                  amount?.toString() ?? "",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Color(0xff637381),
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 4),
                              Flexible(
                                child: Text(
                                  currency?.toString() ?? "",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Color(0xff637381),
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    /// PERFORMED BY
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 4,
                          child: Text(
                            languagesController.tr("PERFORMED_BY"),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Color(0xff637381),
                              fontSize: 15,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          flex: 6,
                          child: Text(
                            performedByName?.toString() ?? "",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.right,
                            style: TextStyle(
                              color: const Color(0xff637381),
                              fontSize: 15,
                              fontFamily:
                                  box.read("language").toString() == "Fa"
                                  ? Get.find<FontController>().currentFont
                                  : null,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    /// NOTES
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 4,
                          child: Text(
                            languagesController.tr("NOTES"),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Color(0xff637381),
                              fontSize: 15,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          flex: 6,
                          child: Text(
                            notes?.toString() ?? "",
                            style: TextStyle(
                              color: const Color(0xff637381),
                              fontSize: 15,
                              fontFamily:
                                  box.read("language").toString() == "Fa"
                                  ? Get.find<FontController>().currentFont
                                  : null,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.right,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    /// DATE
                    Container(
                      height: 50,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          width: 1,
                          color: status.toString() == "pending"
                              ? const Color(0xffFFC107)
                              : status.toString() == "completed"
                              ? Colors.green
                              : Colors.red,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 4,
                              child: Text(
                                languagesController.tr("DATE"),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              flex: 6,
                              child: Text(
                                date == null || date.toString().trim().isEmpty
                                    ? ""
                                    : DateFormat(
                                        'dd MMM yyyy',
                                      ).format(DateTime.parse(date.toString())),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.right,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            /// CLOSE BUTTON
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                height: 45,
                width: screenWidth,
                decoration: BoxDecoration(
                  border: Border.all(width: 1, color: Colors.grey.shade600),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: KText(
                    text: languagesController.tr("CLOSE"),
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
