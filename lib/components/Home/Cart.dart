import 'dart:ui';

import 'package:confetti/confetti.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:lms/components/NoDataFound/no_data_found.dart';
import 'package:lms/components/common/app_text.dart';
import 'package:lms/cores/cores.dart';
import 'package:lms/service/apiservice/apiservice.dart';
import 'package:lms/service/tokenservice/tokenservice.dart';

import '../../service/commonservice/commonservice.dart';
import '../common/app_image_asset.dart';

class AddCart extends StatefulWidget {
  static const String routeName = '/cart';

  const AddCart({super.key});

  @override
  State<AddCart> createState() => _AddCartState();
}

class _AddCartState extends State<AddCart> {
  ApiService apiService = ApiService();
  TokenService tokenService = TokenService();
  var user;
  List cartList = [];
  List couponDetails = [];
  bool _isLoading = true;
  ConfettiController _controllerCenter = ConfettiController();
  CommonService commonService = CommonService();
  final TextEditingController _couponValue = TextEditingController();
  bool _isApplyEnabled = false;
  String _appliedCouponMessage = '';
  dynamic courseCouponSno;
  dynamic courseCouponType;
  dynamic couponCourseMasterSno;
  double availCoursePrice = 0.0;
  bool couponApplied = false;
  String courseName = '';
  int coursePrice = 0; // Example value; replace with your actual value
  double couponPercentage = 0.0;
  double couponAmount = 0.0;
  double availDiscountPrice = 0.0;

  var favouriteSno;

  @override
  void initState() {
    // TODO: implement initState
    _controllerCenter =
        ConfettiController(duration: const Duration(seconds: 10));
    getCard();
    _couponValue.addListener(_onTextChanged);
    super.initState();
  }

  void _onTextChanged() {
    setState(() {
      _isApplyEnabled = _couponValue.text.isNotEmpty;
    });
  }

  void _applyCoupon() {
    _appliedCouponMessage = _couponValue.text;
    checkCoupon();
  }

  void checkCoupon() {
    final course = cartList[0]['cartCourse'];
    for (final courses in course) {
      final coupons = courses['myCourseCoupons'];
      coursePrice = int.parse(courses['price'].toString());

      if (coupons != null && coupons.length > 0) {
        for (final coupon in courses['myCourseCoupons']) {
          if (coupon['couponCode'] == _appliedCouponMessage) {
            couponApplied = true;
            couponPercentage = double.parse(coupon['couponValue'].toString());
            courseCouponSno = coupon['courseCouponSno'];
            courseCouponType = coupon['couponValueTypeName'];
            couponCourseMasterSno = coupon['courseMasterSno'];
            availCoursePrice = double.parse(coursePrice.toString());
            courseName = courses['title'];

            if (courseCouponType == 'Flat') {
              couponAmount =
                  ((coursePrice / 100) * couponPercentage).roundToDouble() - 1;
              availDiscountPrice = coursePrice - couponAmount;
            } else {
              couponAmount = couponPercentage.roundToDouble();
              availDiscountPrice = coursePrice - couponAmount;
            }
          }
        }
      } else {
        commonService.presentErrorToast('Coupon not applied for the course');
      }
    }

    if (couponApplied) {
      checkCoupons();
    } else {
      commonService
          .presentErrorToast('You cannot apply this coupon for these courses');
    }
  }

  Future<void> checkCoupons() async {
    // _isLoading = true;
    var params = {
      'appUserSno': user['appUserSno'],
      'couponCode': _appliedCouponMessage
    };
    var result = await apiService.get("8019", "check_coupon_used", params);
    if (result != null && result['data'] != null) {
      couponDetails = result['data'];
      final price = cartList[0]['totalPrice'];
      couponAmount = price - couponAmount;
      int formattedCouponAmount = couponAmount.toInt();
      setState(() {}); // Only call setState if the UI needs updating
    }
  }

  @override
  void dispose() {
    _controllerCenter.dispose();
    _couponValue.removeListener(_onTextChanged);
    _couponValue.dispose();
    super.dispose();
  }

  void _removeCoupon() {
    setState(() {
      _appliedCouponMessage = '';
      _couponValue.text = _appliedCouponMessage;
      courseCouponSno = null;
    });
    print('courseCouponSnos $courseCouponSno');
  }

  Future<void> getCard() async {
    setState(() {
      _isLoading = true;
    });
    user = await tokenService.getUser();
    print("userdata $user");
    Map<String, dynamic> params = {
      'appUserSno': user['appUserSno'],
      // 'limit': 12
    };
    print('params$params');
    var result = await apiService.get("8010", "get_cart", params);
    if (result != null && result['data'] != null) {
      cartList = result['data'];
      print('cartList${cartList}');
    } else {
      cartList = [];
    }
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context, true); // Pass true when back button is pressed
        return false; // Return false to disable default back button behavior
      },
      child: Scaffold(
          backgroundColor: AppColors.darkBlack,
          appBar: AppBar(
            backgroundColor: AppColors.black,
            automaticallyImplyLeading: true,
            iconTheme: const IconThemeData(
              color: AppColors.white, //change your color here
            ),
            // leading: Icon(Icons.shopping_cart),
            title: const Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                AppText(
                  text: 'Shopping cart',
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: AppColors.white,
                )
              ],
            ),
          ),
          body: _isLoading
              ? const Center(
                  child: CircularProgressIndicator(
                    backgroundColor: Colors.white,
                    color: AppColors.purple,
                    strokeWidth: 2.0,
                  ),
                )
              : (cartList != null &&
                      cartList.isNotEmpty &&
                      cartList[0]['cartCourse'] != null)
                  ? getBody()
                  : const NoCart()),
    );
  }

  Future<void> confirmDismiss(int index) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button to dismiss
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.black,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          title: const AppText(
            text: "Remove Course",
            fontSize: 16,
            color: AppColors.white,
            textAlign: TextAlign.center,
          ),
          content: const SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                AppText(
                  text:
                      'Are you sure you want to remove this course from cart?',
                  fontSize: 12,
                  color: AppColors.grey,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          actions: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.purple),
                    foregroundColor: AppColors.grey,
                  ),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const AppText(
                    text: 'Cancel',
                    fontSize: 14,
                    color: AppColors.grey,
                  ),
                ),
                const SizedBox(
                  width: 5,
                ),
                FilledButton(
                  style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all<Color>(
                        const Color(
                            0xFF673AB7)), // Set the background color here
                  ),
                  onPressed: () {
                    setState(() {
                      removeCard(
                          cartList[0]?['cartCourse']?[index]?['cartCourseSno']);
                    });
                  },
                  child: const AppText(
                    text: 'Confirm',
                    fontSize: 14,
                    color: AppColors.white,
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  getBody() {
    const radius = 20.00;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: AppText(
            text:
                "${cartList[0]['count']} ${cartList[0]['count'] > 1 ? 'courses' : 'course'} in your cart",
            fontSize: 16,
            color: AppColors.white,
          ),
        ),
        const SizedBox(
          height: 8,
        ),
        Expanded(
            child: ListView.builder(
              itemCount: cartList[0]['cartCourse']?.length,
              itemBuilder: (context, index) {
                return Dismissible(
                  key: Key((cartList[0]['cartCourse']?[index]
                              ?['cartCourseSno']
                          ?.toString()) ??
                      ''),
                  confirmDismiss: (direction) async {
                    await confirmDismiss(index);
                    return false; // Return false to prevent automatic dismissal
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.darkBlack,
                      boxShadow: const [
                        BoxShadow(
                          color: AppColors.white,
                          spreadRadius: 0,
                          blurRadius: 1,
                          offset: Offset(0, 0),
                        ),
                      ],
                      borderRadius: BorderRadius.circular(
                          4.0), // Adjust the radius as needed
                    ),
                    padding: const EdgeInsets.all(0.0),
                    margin: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 3), // Adjust the padding as needed
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Opacity(
                                opacity: 0.8,
                                child: ClipRRect(
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(6.0),
                                  ),
                                  child: Image.network(
                                    "${cartList[0]['cartCourse']?[index]?['courseImage'] ?? 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTUNtoCkHS-VdKEDXnYBlh94iwGdh6P6ofuXw&s'}",
                                    width: 130,
                                    height: 100,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: ListTile(
                                  title: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      SizedBox(
                                        width:140,
                                        child: AppText(
                                          text:
                                              '${cartList[0]['cartCourse']?[index]?['title'] ?? '--'}',
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.white,
                                        ),
                                      ),
                                      AppText(
                                        text:
                                            '₹ ${cartList[0]['cartCourse']?[index]?['price'] ?? '--'}',
                                        fontSize: 12,
                                        color: AppColors.white,
                                        fontWeight: FontWeight.w600,
                                      )
                                    ],
                                  ),
                                  subtitle: Column(
                                    children: [
                                      cartList[0]['cartCourse']?[index]
                                                      ?['rating'] ==
                                                  0 ||
                                              cartList[0]['cartCourse']
                                                      ?[index]?['rating'] ==
                                                  null
                                          ? Container()
                                          : Row(
                                              children: [
                                                Image.asset(
                                                  'assets/images/png/star.png',
                                                  width: 15,
                                                ),
                                                AppText(
                                                  text:
                                                      '${cartList[0]['cartCourse']?[index]?['rating']}',
                                                  fontSize: 12,
                                                  fontWeight:
                                                      FontWeight.w500,
                                                  color: AppColors.white,
                                                ),
                                              ],
                                            ),
                                      Row(
                                        children: [
                                          AppText(
                                            text:
                                                "${cartList[0]['cartCourse']?[index]['lectureCount']} ${cartList[0]['cartCourse']?[index]['lectureCount'] > 1 ? 'lectures' : 'lecture'}",
                                            fontSize: 12,
                                            color: AppColors.grey,
                                          ),
                                          const SizedBox(
                                            width: 5,
                                          ),
                                          const AppText(
                                            text: ".",
                                            fontSize: 16,
                                            color: AppColors.grey,
                                          ),
                                          const SizedBox(
                                            width: 5,
                                          ),
                                          AppText(
                                            text:
                                                "${_formatDuration("${cartList[0]['cartCourse']?[index]['totalHours']}")} duration",
                                            fontSize: 12,
                                            color: AppColors.grey,
                                          )
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        cartList[0]['cartCourse']?[index]
                                    ?['myCourseCoupons'] !=
                                null
                            ? Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(
                                    height: 8,
                                  ),
                                  const Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 12.0),
                                    child: AppText(
                                      text: "Coupon code",
                                      fontSize: 14,
                                      color: AppColors.grey,
                                    ),
                                  ),
                                  ListTile(
                                    leading: Image.asset(
                                      "assets/images/png/coupon2.png",
                                    ),
                                    title: Wrap(
                                      spacing:
                                          8.0, // Space between chips horizontally
                                      runSpacing:
                                          8.0, // Space between lines of chips vertically
                                      children: List.generate(
                                        cartList[0]['cartCourse']?[index]
                                                    ?['myCourseCoupons']
                                                ?.length ??
                                            0,
                                        (couponIndex) {
                                          final coupon = cartList[0]
                                                      ['cartCourse']?[index]
                                                  ?['myCourseCoupons']
                                              ?[couponIndex];
                                          return Container(
                                            decoration: const BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.all(
                                                Radius.circular(10),
                                              ),
                                              color: AppColors.purple,
                                            ),
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 8),
                                            child: Text(
                                              coupon?['couponCode'] ??
                                                  'No Code', // Default text if couponCode is null
                                              style: const TextStyle(
                                                color: AppColors.white,
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            : Container(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  if (cartList[0]['cartCourse']?[index]
                                          ?['favoriteSno'] !=
                                      'null') {
                                    moveToFavorite(index);
                                  } else {
                                    commonService.presentErrorToast(
                                        "Cannot move to wishlist");
                                  }
                                },
                                label: const AppText(
                                  text: 'Move to wishlist',
                                  fontSize: 12.0,
                                  color: AppColors.lightPurple,
                                ),
                                style: ElevatedButton.styleFrom(
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  backgroundColor:
                                      AppColors.purple.withOpacity(0.1),
                                ),
                                icon: const Icon(
                                  Icons.favorite_border,
                                  color: AppColors.lightPurple,
                                  size: 18,
                                ),
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            )),
        // Fixed Footer
        Container(
          color: Colors.black.withOpacity(0.1),
          padding: const EdgeInsets.all(12), // Example color
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppText(
                text: "Promotions",
                fontSize: 16,
                color: AppColors.white,
              ),
              const SizedBox(
                height: 8,
              ),
              _appliedCouponMessage.isEmpty
                  ? Card(
                      elevation: 5,
                      color: AppColors.black,
                      child: TextFormField(
                        style: const TextStyle(color: AppColors.white),
                        controller: _couponValue,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.all(16),
                          suffix: GestureDetector(
                            onTap: _isApplyEnabled ? _applyCoupon : null,
                            child: AppText(
                              text: "Apply",
                              fontSize: 14,
                              color: _isApplyEnabled
                                  ? AppColors.lightPurple
                                  : Colors.grey,
                            ),
                          ),
                          hintText: 'Enter coupon',
                          hintStyle: const TextStyle(color: AppColors.white),
                          labelStyle: const TextStyle(color: AppColors.white),
                          fillColor: Colors.transparent,
                          filled: true,
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                            borderSide: const BorderSide(color: Colors.white),
                          ),
                        ),
                      ),
                    )
                  : Column(
                      children: [
                        DottedBorder(
                          color: AppColors.grey, // Border color
                          strokeWidth: 1, // Border width
                          dashPattern: [3, 3], // Pattern of dashes
                          borderType: BorderType.RRect, // Border type
                          radius: const Radius.circular(12),
                          child: Card(
                            color: Colors.transparent,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: ListTile(
                                title: AppText(
                                  text: "$_appliedCouponMessage is applied",
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.white,
                                ),
                                subtitle: const AppText(
                                  text: "Ascend coupon",
                                  fontSize: 12,
                                  fontWeight: FontWeight.w300,
                                  color: AppColors.grey,
                                ),
                                trailing: IconButton(
                                  onPressed: _removeCoupon,
                                  icon: const Icon(
                                    Icons.close,
                                    color: AppColors.lightPurple,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        if (courseCouponSno != null) ...[
                          Padding(
                            padding: const EdgeInsets.only(
                                top: 16.0), // Add spacing between widgets
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text:
                                              'Total cost: ₹${availDiscountPrice.toInt()}',
                                          style: const TextStyle(
                                            color: AppColors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        if (courseCouponType == 'Flat' ||
                                            courseCouponType == 'Absolute')
                                          WidgetSpan(
                                            child: SizedBox(
                                                width:
                                                    100), // Adjust the width as needed
                                          ),
                                        if (courseCouponType == 'Flat')
                                          TextSpan(
                                            text:
                                                '₹${availCoursePrice.toInt()}',
                                            style: const TextStyle(
                                              decoration:
                                                  TextDecoration.lineThrough,
                                              color: AppColors.white,
                                            ),
                                          ),
                                        if (courseCouponType == 'Absolute')
                                          TextSpan(
                                            text:
                                                '₹${availCoursePrice.toInt()}',
                                            style: const TextStyle(
                                              decoration:
                                                  TextDecoration.lineThrough,
                                              color: AppColors.white,
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                ),
                                if (courseCouponType == 'Flat')
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8.0,
                                        vertical: 4.0), // Adjust padding
                                    decoration: BoxDecoration(
                                      color: AppColors
                                          .ashBlack, // Background color of the container
                                      borderRadius: BorderRadius.circular(
                                          8.0), // Border radius
                                    ),
                                    child: RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text:
                                                '${couponPercentage.toInt()}% off',
                                            style: const TextStyle(
                                              color: AppColors.purple,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                if (courseCouponType == 'Absolute')
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8.0,
                                        vertical: 4.0), // Adjust padding
                                    decoration: BoxDecoration(
                                      color: AppColors
                                          .ashBlack, // Background color of the container
                                      borderRadius: BorderRadius.circular(
                                          8.0), // Border radius
                                    ),
                                    child: RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text:
                                                '₹${couponPercentage.toInt()}',
                                            style: const TextStyle(
                                              color: AppColors.purple,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
              const SizedBox(
                height: 8,
              ),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 60,
                      decoration: const BoxDecoration(
                        color: AppColors.purple,
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Dismissible Image
                            Dismissible(
                              key: Key(cartList[0]['cartCourse'].toString()),
                              confirmDismiss: (direction) async {
                                buyNow(); // Your logic for "buy now"
                                return false; // Return false to prevent dismiss
                              },
                              child:
                                  Image.asset("assets/images/png/pay-icon.png"),
                            ),
                            // Grand Total Display
                            courseCouponSno == null
                                ? Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        'Slide to pay:',
                                        style:
                                            TextStyle(color: AppColors.white),
                                      ),
                                      SizedBox(
                                        width: 10,
                                      ),
                                      AppTextTwoText(
                                        firstText: '',
                                        secondText:
                                            '₹ ${cartList[0]['totalPrice']}',
                                        fontSize: 14,
                                        firstColor: AppColors.white,
                                        secondColor: AppColors.white,
                                        firstfontWeight: FontWeight.bold,
                                      ),
                                    ],
                                  )
                                : Row(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            SizedBox(
                                              width: 10,
                                            ),
                                            AppTextTwoText(
                                              firstText: 'Slide to pay:  ',
                                              secondText:
                                                  '₹ ${couponAmount.toInt()}', // Adjust this if needed
                                              fontSize: 14,
                                              firstColor: AppColors.white,
                                              secondColor: AppColors.white,
                                              firstfontWeight: FontWeight.bold,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _formatDuration(String durationStr) {
    try {
      final durationParts = durationStr.split(':');
      final hours = int.parse(durationParts[0]);
      final minutes = int.parse(durationParts[1]);
      final seconds = int.parse(durationParts[2]);
      final hoursStr = hours > 0 ? '${hours}hr' : '';
      final minutesStr = minutes > 0 ? '${minutes}m' : '';
      final secondsStr = seconds > 0 ? '${seconds}s' : '';
      final formattedDuration = '${hoursStr}${minutesStr}${secondsStr}';
      return formattedDuration.isEmpty ? '--' : formattedDuration.trim();
    } catch (e) {
      return '--';
    }
  }

  Future<void> moveToFavorite(int index) async {
    try {
      user = await tokenService.getUser();
      print("userdata $user");
      Map<String, dynamic> body = {
        'courseSno': cartList[0]['cartCourse'][index]['courseSno'],
        'appUserSno': user['appUserSno'],
      };
      var result = await apiService.post("8010", "insert_favorite", body);
      if (result != null) {
        setState(() {
          favouriteSno = cartList[0]['cartCourse'][index]['favoriteSno'];
          favouriteSno = result['data']['favoriteSno'];
          dissmissCard(cartList[0]?['cartCourse']?[index]?['cartCourseSno']);
        });
        commonService.presentToast('Moved to your wishlist');
      } else {
        commonService.presentErrorToast("Failed to move to favorite");
      }
    } catch (e) {
      commonService.presentErrorToast("Already in wishlist!");
    }
  }

  removeCard(cartCourseSno) async {
    Map<String, dynamic> params = {
      'cartSno': cartList[0]?['cartSno'],
      'cartCourseSno': cartCourseSno
    };
    print(params);
    var result = (await apiService.delete("8010", "delete_cart", params));
    if (result != null && result['data'] != null) {
      cartList[0]?['cartCourse']
          .removeWhere((element) => element?['cartCourseSno'] == cartCourseSno);
      if (cartList[0]?['cartCourse'].length == 0) {
        cartList = [];
      }
      Navigator.pop(context, true);
      commonService.presentToast('Removed successfully');
      getCard();
      print("cartList $cartList");
      setState(() {});
    }
  }

  dissmissCard(cartCourseSno) async {
    Map<String, dynamic> params = {
      'cartSno': cartList[0]?['cartSno'],
      'cartCourseSno': cartCourseSno
    };
    var result = (await apiService.delete("8010", "delete_cart", params));
    if (result != null && result['data'] != null) {
      cartList[0]?['cartCourse']
          .removeWhere((element) => element?['cartCourseSno'] == cartCourseSno);
      if (cartList[0]?['cartCourse'].length == 0) {
        cartList = [];
      }
      Navigator.pop(context, true);
      getCard();
      setState(() {});
    }
  }

  Future<void> _showPaymentSuccessBottomSheet(BuildContext context) async {
    final ScrollController scrollController = ScrollController();
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.lightBlack,
      elevation: 0,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(70),
          topRight: Radius.circular(70),
        ),
      ),
      builder: (context) {
        return SingleChildScrollView(
          controller: scrollController,
          child: Stack(
              clipBehavior: Clip.none,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 50.0),
                  child: Column(
                    children: [
                      Center(child: Image.asset("assets/images/png/payment-success.png")),
                      SizedBox(height: 8,),
                      AppText(textAlign: TextAlign.center,text: "Hooray!! Your payment has been successfully paid. ", fontSize: 20,fontWeight: FontWeight.w600,color: AppColors.white,),
                      SizedBox(height: 8,),
                      const AppText(textAlign: TextAlign.center,text: "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Proin accumsan nunc tellus", fontSize: 16,color: AppColors.grey,),
                      SizedBox(height: 8,),
                      GestureDetector(
                        onTap: (){
                          Navigator.pop(context, true);
                          _controllerCenter.stop(); // Stop the confetti animation
                          getCard();
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const AppText(text: "View the course", fontSize: 16,fontWeight: FontWeight.w600,color: AppColors.lightPurple),
                            SizedBox(width: 5,),
                            Image.asset("assets/images/png/right-arrow.png")
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                Positioned(
                  top: -50,
                  right: MediaQuery.of(context).size.width / 1.8 - 40,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child:  const Icon(Icons.close, color: AppColors.black,size: 16,),
                    ),
                  ),
                ),
              ]),
        );
      },
    );
  }

  Future<void> buyNow() async {
    user = await tokenService.getUser();
    print("userdata $user");
    Map<String, dynamic> body = {
      'appUserSno': user['appUserSno'],
      'cartSno': cartList[0]['cartSno']
    };
    print('params $body');
    var result = await apiService.post("8010", "create_purchase_course", body);
    print("result $result");
    if (result != null && result['data'] != null) {
      _controllerCenter.play();
      _showPaymentSuccessBottomSheet(context);
    }

    setState(() {});
  }
}

