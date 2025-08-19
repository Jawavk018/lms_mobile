import 'package:flutter/material.dart';
import 'package:lms/components/Profile/add_wallet.dart';
import 'package:lms/components/common/app_text.dart';
import 'package:lms/cores/cores.dart';

class Wallet extends StatefulWidget {
  final String selectedAmount;
  const Wallet({Key? key, required this.selectedAmount}) : super(key: key);

  @override
  State<Wallet> createState() => _WalletState();
}

class _WalletState extends State<Wallet> {
  List walletList = [
    {
      "logo": "assets/images/png/bank-logo.png",
      "msg": "Refund received from ABC",
      "createdOn": "11:52 pm, 01 March, 2024",
      "amt": " +₹32",
      "amtStatus": "success"
    },
    {
      "logo": "assets/images/png/bank-logo.png",
      "msg": "Refund received from ABC",
      "createdOn": "11:52 pm, 01 March, 2024",
      "amt": " -₹32",
      "amtStatus": "fail"
    },
    {
      "logo": "assets/images/png/bank-logo.png",
      "msg": "Refund received from ABC",
      "createdOn": "11:52 pm, 01 March, 2024",
      "amt": " -₹32",
      "amtStatus": "fail"
    },
    {
      "logo": "assets/images/png/bank-logo.png",
      "msg": "Refund received from ABC",
      "createdOn": "11:52 pm, 01 March, 2024",
      "amt": " +₹32",
      "amtStatus": "success"
    },
    {
      "logo": "assets/images/png/bank-logo.png",
      "msg": "Refund received from ABC",
      "createdOn": "11:52 pm, 01 March, 2024",
      "amt": " +₹32",
      "amtStatus": "success"
    },
    {
      "logo": "assets/images/png/bank-logo.png",
      "msg": "Refund received from ABC",
      "createdOn": "11:52 pm, 01 March, 2024",
      "amt": " -₹32",
      "amtStatus": "fail"
    },
    {
      "logo": "assets/images/png/bank-logo.png",
      "msg": "Refund received from ABC",
      "createdOn": "11:52 pm, 01 March, 2024",
      "amt": " -₹32",
      "amtStatus": "fail"
    },
    {
      "logo": "assets/images/png/bank-logo.png",
      "msg": "Refund received from ABC",
      "createdOn": "11:52 pm, 01 March, 2024",
      "amt": " +₹32",
      "amtStatus": "success"
    },
  ];


  double _currentBalance = 0;

  @override
  void initState() {
    super.initState();
    _currentBalance = double.tryParse(widget.selectedAmount) ?? 0;
  }

  void _updateBalance(String newAmount) {
    setState(() {
      _currentBalance += double.tryParse(newAmount) ?? 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBlack,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: AppColors.white),
        backgroundColor: AppColors.black,
        centerTitle: false,
        title: const AppText(
          text: "Wallet",
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: AppColors.white,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView(
          children: [
            Card(
              color: AppColors.purple,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const AppText(
                      text: "Current balance",
                      fontSize: 14,
                      color: AppColors.white,
                      fontWeight: FontWeight.w400,
                    ),
                    AppText(
                      text: "Rs.${_currentBalance.toStringAsFixed(0)}",
                      fontSize: 24,
                      color: AppColors.white,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Container(
                      decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          color: AppColors.white),
                      width: MediaQuery.of(context).size.width * 0.8,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          foregroundColor: Colors.white,
                          backgroundColor: Colors.white,
                        ),
                        onPressed: () async {
                          final result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const AddWallet(),
                            ),
                          );
                          if (result != null) {
                            _updateBalance(result);
                          }
                        },
                        child: const AppText(
                          text: 'Add money',
                          fontSize: 14,
                          color: AppColors.purple,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 12,
            ),
            const AppText(
              text: "Transaction history",
              fontSize: 16,
              color: AppColors.white,
              fontWeight: FontWeight.w600,
            ),
            SingleChildScrollView(
              child: Column(
                children: [
                  for (int index = 0; index < walletList.length; index++)
                    Card(
                      color: AppColors.black,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(
                          color: AppColors.grey.withOpacity(0.3),
                        ), // Set the border color and width
                        borderRadius: BorderRadius.circular(
                            12), // Set border radius if needed
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: ListTile(
                          leading: ClipOval(
                            child: Builder(
                              builder: (context) {
                                if (walletList[index].isNotEmpty &&
                                    walletList[index]['logo'] != null) {
                                  return Image.asset(
                                    '${walletList[index]['logo']}',
                                    fit: BoxFit.cover,
                                    width: 40,
                                    height: 40,
                                  );
                                } else {
                                  return Image.network(
                                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSrHu2W_cj-YHz2V48nnFRAWM__S4wc369qH7HzrmnDgB_6-KV7xSb9UoR5zrOQMGMoAr8&usqp=CAU',
                                    fit: BoxFit.cover,
                                    width: 40,
                                    height: 40,
                                  );
                                }
                              },
                            ),
                          ),
                          title: AppText(
                            text: "${walletList[index]['msg']}",
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.white,
                          ),
                          subtitle: Row(
                            children: [
                              Flexible(
                                child: AppText(
                                  text:
                                  "${walletList[index]['createdOn'] ?? '--'}",
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              walletList[index]['amtStatus'] == 'success'
                                  ? Image.asset(
                                  "assets/images/png/success-arrow.png")
                                  : Image.asset(
                                  "assets/images/png/fail-arrow.png"),
                              // const SizedBox(width: 4),
                              Flexible(
                                child: AppText(
                                  text: '${walletList[index]['amt'] ?? '0'}',
                                  color: walletList[index]['amtStatus'] ==
                                      'success'
                                      ? Colors.green
                                      : Colors.redAccent,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
