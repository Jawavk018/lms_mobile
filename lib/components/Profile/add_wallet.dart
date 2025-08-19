import 'package:flutter/material.dart';
import 'package:lms/components/Profile/wallet.dart';
import 'package:lms/components/common/app_text.dart';
import 'package:lms/cores/cores.dart';

class AddWallet extends StatefulWidget {
  const AddWallet({super.key});

  @override
  State<AddWallet> createState() => _AddWalletState();
}

class _AddWalletState extends State<AddWallet> {
  List<String> priceList = ['200', '500', '1000'];
  int? _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = 0;
  }

  @override
  Widget build(BuildContext context) {
    final selectedText = _selectedIndex != null ? '₹${priceList[_selectedIndex!]}' : '';
    return Scaffold(
      backgroundColor: AppColors.darkBlack,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: AppColors.white),
        backgroundColor: AppColors.black,
        centerTitle: false,
        title: const AppText(
          text: "Add money to wallet",
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: AppColors.white,
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: Card(
                    color: AppColors.ashGrey,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      side: BorderSide(
                        color: AppColors.grey.withOpacity(0.3),
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(25.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const AppText(
                            text: "₹ 8430 available",
                            fontSize: 14,
                            color: AppColors.grey,
                            fontWeight: FontWeight.w400,
                          ),
                          const SizedBox(
                            height: 12,
                          ),
                          AppText(
                            text: selectedText,
                            fontSize: 24,
                            color: AppColors.white,
                            fontWeight: FontWeight.w600,
                          ),
                          const SizedBox(
                            height: 12,
                          ),
                          Wrap(
                            spacing: 8.0,
                            runSpacing: 4.0,
                            children: List.generate(priceList.length, (index) {
                              final isSelected = _selectedIndex == index;
                              return Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 2.0),
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _selectedIndex = isSelected ? null : index;
                                    });
                                  },
                                  child: Chip(
                                    backgroundColor: isSelected ? AppColors.white : AppColors.ashBlackShade,
                                    shape: const RoundedRectangleBorder(
                                        side: BorderSide(color: AppColors.ashBlackShade),
                                        borderRadius: BorderRadius.all(Radius.circular(100))),
                                    label: AppText(
                                      text: '+ ₹${priceList[index]}',
                                      fontSize: 14,
                                      color: isSelected ? AppColors.black : AppColors.white,
                                    ),
                                  ),
                                ),
                              );
                            }),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 12,
                ),
                Container(
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      color: AppColors.purple),
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      foregroundColor: Colors.transparent,
                      backgroundColor: Colors.transparent,
                    ),
                    onPressed: () {
                      if (_selectedIndex != null) {
                        final selectedAmount = priceList[_selectedIndex!];
                        Navigator.pop(
                          context,
                          selectedAmount,
                        );
                      }
                    },
                    child: const AppText(
                      text: 'Add money',
                      fontSize: 14,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
