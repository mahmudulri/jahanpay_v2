import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:jahanpay/widgets/drawer.dart';

import '../controllers/dashboard_controller.dart';
import '../controllers/hawala_currency_controller.dart';
import '../global_controller/languages_controller.dart';
import '../global_controller/page_controller.dart';
import '../utils/colors.dart';

class HawalaCurrencyScreen extends StatefulWidget {
  const HawalaCurrencyScreen({super.key});

  @override
  State<HawalaCurrencyScreen> createState() => _HawalaCurrencyScreenState();
}

class _HawalaCurrencyScreenState extends State<HawalaCurrencyScreen> {
  final box = GetStorage();

  final HawalaCurrencyController hawalacurrencycontroller = Get.put(
    HawalaCurrencyController(),
  );

  final LanguagesController languagesController = Get.put(
    LanguagesController(),
  );

  final Mypagecontroller mypagecontroller = Get.find();

  final DashboardController dashboardController =
      Get.find<DashboardController>();

  @override
  void initState() {
    super.initState();

    hawalacurrencycontroller.fetchcurrency();

    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: AppColors.primaryColor,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.light,
      ),
    );
  }

  // ============================================================
  // LOCALIZED CURRENCY NAME
  // ============================================================

  String getLocalizedCurrencyName({
    required String? code,
    required String? fallbackName,
  }) {
    final currencyCode = code?.trim().toUpperCase() ?? "";
    final defaultName = fallbackName?.trim() ?? "";

    if (currencyCode.isEmpty) {
      return defaultName.isEmpty ? "-" : defaultName;
    }

    final translationKey = "CURRENCY_$currencyCode";

    final translatedName = languagesController.tr(translationKey).trim();

    if (translatedName.isEmpty || translatedName == translationKey) {
      return defaultName.isEmpty ? currencyCode : defaultName;
    }

    return translatedName;
  }

  // ============================================================
  // CURRENCY FLAG
  // ============================================================

  String getCurrencyFlag({required String? code, required String? symbol}) {
    final currencyCode = code?.trim().toUpperCase() ?? "";

    final currencySymbol = symbol?.trim().toUpperCase() ?? "";

    switch (currencyCode) {
      case "AFN":
        return "assets/flags/afghanistan.png";

      case "IRR":
      case "TMN":
        return "assets/flags/iran.png";

      case "TRY":
      case "LIR":
      case "TL":
        return "assets/flags/turkey.png";

      case "USD":
        return "assets/flags/usa.png";

      case "BDT":
        return "assets/flags/bangladesh.png";
    }

    switch (currencySymbol) {
      case "AFN":
        return "assets/flags/afghanistan.png";

      case "IRR":
      case "TMN":
        return "assets/flags/iran.png";

      case "TRY":
      case "LIR":
      case "TL":
      case "₺":
        return "assets/flags/turkey.png";

      case "USD":
      case "\$":
        return "assets/flags/usa.png";

      case "BDT":
      case "৳":
      case "TK":
        return "assets/flags/bangladesh.png";

      default:
        return "assets/flags/default.png";
    }
  }

  // ============================================================
  // DISPLAY CODE
  // ============================================================

  String getDisplayCode({required String? code, required String? symbol}) {
    final currencyCode = code?.trim() ?? "";
    final currencySymbol = symbol?.trim() ?? "";

    if (currencyCode.isNotEmpty) {
      return currencyCode.toUpperCase();
    }

    if (currencySymbol.isNotEmpty) {
      return currencySymbol.toUpperCase();
    }

    return "-";
  }

  // ============================================================
  // AMOUNT TO WORDS
  // ============================================================

  String getAmountInLetter(String? amount) {
    final amountText = amount?.trim() ?? "";

    if (amountText.isEmpty) {
      return "-";
    }

    final parsedAmount = double.tryParse(amountText);

    if (parsedAmount == null) {
      return "-";
    }

    final wholeNumber = parsedAmount.truncate();

    final decimalText = amountText.contains(".")
        ? amountText.split(".").last
        : "";

    String result = numberToEnglishWords(wholeNumber);

    final cleanedDecimal = decimalText.replaceFirst(RegExp(r'0+$'), "");

    if (cleanedDecimal.isNotEmpty) {
      final decimalWords = cleanedDecimal
          .split("")
          .map((digit) {
            final value = int.tryParse(digit);

            if (value == null) {
              return "";
            }

            return numberToEnglishWords(value);
          })
          .where((word) => word.isNotEmpty)
          .join(" ");

      if (decimalWords.isNotEmpty) {
        result = "$result Point $decimalWords";
      }
    }

    return result.trim().isEmpty ? "-" : result.trim();
  }

  String numberToEnglishWords(int number) {
    if (number == 0) {
      return "Zero";
    }

    if (number < 0) {
      return "Minus ${numberToEnglishWords(number.abs())}";
    }

    const belowTwenty = [
      "",
      "One",
      "Two",
      "Three",
      "Four",
      "Five",
      "Six",
      "Seven",
      "Eight",
      "Nine",
      "Ten",
      "Eleven",
      "Twelve",
      "Thirteen",
      "Fourteen",
      "Fifteen",
      "Sixteen",
      "Seventeen",
      "Eighteen",
      "Nineteen",
    ];

    const tens = [
      "",
      "",
      "Twenty",
      "Thirty",
      "Forty",
      "Fifty",
      "Sixty",
      "Seventy",
      "Eighty",
      "Ninety",
    ];

    String convertBelowThousand(int value) {
      final words = <String>[];

      var remainingValue = value;

      if (remainingValue >= 100) {
        words.add("${belowTwenty[remainingValue ~/ 100]} Hundred");

        remainingValue %= 100;
      }

      if (remainingValue >= 20) {
        words.add(tens[remainingValue ~/ 10]);

        if (remainingValue % 10 != 0) {
          words.add(belowTwenty[remainingValue % 10]);
        }
      } else if (remainingValue > 0) {
        words.add(belowTwenty[remainingValue]);
      }

      return words.join(" ");
    }

    final words = <String>[];

    var remainingNumber = number;

    if (remainingNumber >= 1000000000000) {
      words.add(
        "${numberToEnglishWords(remainingNumber ~/ 1000000000000)} Trillion",
      );

      remainingNumber %= 1000000000000;
    }

    if (remainingNumber >= 1000000000) {
      words.add(
        "${numberToEnglishWords(remainingNumber ~/ 1000000000)} Billion",
      );

      remainingNumber %= 1000000000;
    }

    if (remainingNumber >= 1000000) {
      words.add("${numberToEnglishWords(remainingNumber ~/ 1000000)} Million");

      remainingNumber %= 1000000;
    }

    if (remainingNumber >= 1000) {
      words.add("${numberToEnglishWords(remainingNumber ~/ 1000)} Thousand");

      remainingNumber %= 1000;
    }

    if (remainingNumber > 0) {
      words.add(convertBelowThousand(remainingNumber));
    }

    return words.join(" ").trim();
  }

  // ============================================================
  // DESCRIPTION
  // ============================================================

  String getRateDescription({
    required String amountInLetter,
    required String fromName,
    required String toName,
    required String buyingRate,
    required String sellingRate,
    required String toCurrencyCode,
  }) {
    return "$amountInLetter $fromName to $toName. "
        "Buying $buyingRate $toCurrencyCode, "
        "Selling $sellingRate $toCurrencyCode.";
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      drawer: DrawerWidget(),
      backgroundColor: const Color(0xffF1F3FF),

      body: Container(
        height: screenHeight,
        width: screenWidth,

        // KEEPING YOUR ORIGINAL BACKGROUND
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/back.webp'),
            fit: BoxFit.fill,
          ),
        ),

        child: Column(
          children: [
            // ===================================================
            // ORIGINAL TOP HEADER
            // ===================================================
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15, top: 40),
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
                      child: const Center(
                        child: FaIcon(FontAwesomeIcons.chevronLeft),
                      ),
                    ),
                  ),

                  const Spacer(),

                  Obx(
                    () => Text(
                      languagesController.tr("HAWALA_RATES"),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: screenWidth * 0.045,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  const Spacer(),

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
                          child: const Padding(
                            padding: EdgeInsets.all(8),
                            child: Icon(Icons.menu, color: Colors.black),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // ===================================================
            // CONTENT
            // ===================================================
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Obx(() {
                  if (hawalacurrencycontroller.isLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final rates =
                      hawalacurrencycontroller
                          .allcurrencylist
                          .value
                          .data
                          ?.rates ??
                      [];

                  if (rates.isEmpty) {
                    return Center(
                      child: Text(
                        languagesController.tr("NO_DATA_FOUND"),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                        ),
                      ),
                    );
                  }

                  return Column(
                    children: [
                      // =============================================
                      // EXCHANGE RATE LIVE BANNER
                      // =============================================
                      _exchangeRateBanner(),

                      const SizedBox(height: 10),

                      // =============================================
                      // HEADER
                      // =============================================
                      HawalaHeaderBox(languagesController: languagesController),

                      const SizedBox(height: 8),

                      // =============================================
                      // RATE ITEMS
                      // =============================================
                      Expanded(
                        child: ListView.separated(
                          padding: const EdgeInsets.only(bottom: 15),
                          physics: const BouncingScrollPhysics(),
                          itemCount: rates.length,
                          separatorBuilder: (context, index) {
                            return const SizedBox(height: 5);
                          },
                          itemBuilder: (context, index) {
                            final data = rates[index];

                            // -------------------------------
                            // AMOUNT
                            // -------------------------------

                            final amount =
                                data.amount?.toString().trim() ?? "-";

                            final amountInLetter = getAmountInLetter(
                              data.amount?.toString(),
                            );

                            // -------------------------------
                            // FROM
                            // -------------------------------

                            final fromName = getLocalizedCurrencyName(
                              code: data.fromCurrency?.code?.toString(),
                              fallbackName: data.fromCurrency?.name?.toString(),
                            );

                            final fromCode = getDisplayCode(
                              code: data.fromCurrency?.code?.toString(),
                              symbol: data.fromCurrency?.symbol?.toString(),
                            );

                            final fromFlag = getCurrencyFlag(
                              code: data.fromCurrency?.code?.toString(),
                              symbol: data.fromCurrency?.symbol?.toString(),
                            );

                            // -------------------------------
                            // TO
                            // -------------------------------

                            final toName = getLocalizedCurrencyName(
                              code: data.toCurrency?.code?.toString(),
                              fallbackName: data.toCurrency?.name?.toString(),
                            );

                            final toCode = getDisplayCode(
                              code: data.toCurrency?.code?.toString(),
                              symbol: data.toCurrency?.symbol?.toString(),
                            );

                            final toFlag = getCurrencyFlag(
                              code: data.toCurrency?.code?.toString(),
                              symbol: data.toCurrency?.symbol?.toString(),
                            );

                            // -------------------------------
                            // RATES
                            // -------------------------------

                            final buyingRate =
                                data.buyRate?.toString().trim() ?? "-";

                            final sellingRate =
                                data.sellRate?.toString().trim() ?? "-";

                            final description = getRateDescription(
                              amountInLetter: amountInLetter,
                              fromName: fromName,
                              toName: toName,
                              buyingRate: buyingRate,
                              sellingRate: sellingRate,
                              toCurrencyCode: toCode,
                            );

                            return Container(
                              height: 120,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(
                                  color: AppColors.primaryColor,
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Column(
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                      ),
                                      child: Row(
                                        children: [
                                          // =====================
                                          // AMOUNT
                                          // =====================
                                          Expanded(
                                            flex: 2,
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  amount,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    color:
                                                        AppColors.primaryColor,
                                                    fontSize: 11,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                const SizedBox(height: 6),
                                                Text(
                                                  amountInLetter,
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.center,
                                                  style: const TextStyle(
                                                    color: Colors.black54,
                                                    fontSize: 7,
                                                    height: 1.2,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),

                                          Container(
                                            width: 1,
                                            height: 52,
                                            margin: const EdgeInsets.symmetric(
                                              horizontal: 5,
                                            ),
                                            color: AppColors.primaryColor
                                                .withOpacity(.18),
                                          ),

                                          // =====================
                                          // FROM
                                          // =====================
                                          Expanded(
                                            flex: 3,
                                            child: _currencyCell(
                                              flag: fromFlag,
                                              name: fromName,
                                              code: fromCode,
                                            ),
                                          ),

                                          // =====================
                                          // TO
                                          // =====================
                                          Expanded(
                                            flex: 3,
                                            child: _currencyCell(
                                              flag: toFlag,
                                              name: toName,
                                              code: toCode,
                                            ),
                                          ),

                                          // =====================
                                          // BUY
                                          // =====================
                                          Expanded(
                                            flex: 2,
                                            child: _rateCell(
                                              value: buyingRate,
                                              currency: toCode,
                                              color: const Color(0xff159A67),
                                            ),
                                          ),

                                          // =====================
                                          // SELL
                                          // =====================
                                          Expanded(
                                            flex: 2,
                                            child: _rateCell(
                                              value: sellingRate,
                                              currency: toCode,
                                              color: Colors.red,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),

                                  Container(
                                    height: 1,
                                    width: double.infinity,
                                    color: AppColors.primaryColor.withOpacity(
                                      .18,
                                    ),
                                  ),

                                  // ===========================
                                  // DESCRIPTION
                                  // ===========================
                                  Expanded(
                                    flex: 1,
                                    child: Container(
                                      width: double.infinity,
                                      alignment: Alignment.centerLeft,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                      ),
                                      child: Text(
                                        description,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Colors.black54,
                                          fontSize: 8,
                                          height: 1.25,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // EXCHANGE RATE LIVE BANNER
  // ============================================================

  Widget _exchangeRateBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.primaryColor, width: 1),
      ),
      child: Row(
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: AppColors.primaryColor.withOpacity(.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.currency_exchange,
              color: AppColors.primaryColor,
              size: 22,
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  languagesController.tr("EXCHANGE_RATES"),
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  languagesController.tr(
                    "LIVE_RATES_ARE_UPDATED_EVERY_60_SECONDS",
                  ),
                  style: const TextStyle(color: Colors.black54, fontSize: 8),
                ),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xff159A67).withOpacity(.08),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: const Color(0xff159A67).withOpacity(.25),
              ),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.circle, color: Color(0xff159A67), size: 7),
                    const SizedBox(width: 4),
                    Text(
                      languagesController.tr("LIVE"),
                      style: const TextStyle(
                        color: Color(0xff159A67),
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  languagesController.tr("UPDATED_NOW"),
                  style: const TextStyle(color: Colors.black45, fontSize: 7),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // CURRENCY CELL
  // ============================================================

  Widget _currencyCell({
    required String flag,
    required String name,
    required String code,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: Image.asset(
            flag,
            width: 28,
            height: 23,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: 28,
                height: 23,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Icon(
                  Icons.flag_outlined,
                  size: 13,
                  color: Colors.grey.shade500,
                ),
              );
            },
          ),
        ),

        const SizedBox(width: 4),

        Flexible(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 7,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 2),

              Text(
                code,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.black45, fontSize: 7),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ============================================================
  // RATE CELL
  // ============================================================

  Widget _rateCell({
    required String value,
    required String currency,
    required Color color,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: color,
            fontSize: 9,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 5),

        Container(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
          decoration: BoxDecoration(
            color: color.withOpacity(.08),
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: color.withOpacity(.25)),
          ),
          child: Text(
            currency,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: color,
              fontSize: 7,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

// ================================================================
// TABLE HEADER
// ================================================================

class HawalaHeaderBox extends StatelessWidget {
  const HawalaHeaderBox({super.key, required this.languagesController});

  final LanguagesController languagesController;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.primaryColor, width: 1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          // AMOUNT
          Expanded(
            flex: 2,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  languagesController.tr("AMOUNT"),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 8,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  languagesController.tr("IN_LETTER"),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.black45, fontSize: 6),
                ),
              ],
            ),
          ),

          Container(
            width: 1,
            height: 28,
            margin: const EdgeInsets.symmetric(horizontal: 5),
            color: AppColors.primaryColor.withOpacity(.2),
          ),

          // FROM
          Expanded(
            flex: 3,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.flag, color: AppColors.primaryColor, size: 11),
                const SizedBox(width: 3),
                Flexible(
                  child: Text(
                    languagesController.tr("FROM"),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 8,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // TO
          Expanded(
            flex: 3,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.flag, color: AppColors.primaryColor, size: 11),
                const SizedBox(width: 3),
                Flexible(
                  child: Text(
                    languagesController.tr("TO"),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 8,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // BUY
          Expanded(
            flex: 2,
            child: Text(
              languagesController.tr("BUY"),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xff159A67),
                fontSize: 8,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // SELL
          Expanded(
            flex: 2,
            child: Text(
              languagesController.tr("SELL"),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.red,
                fontSize: 8,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
