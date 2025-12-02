import 'package:expenses_tracker/data/data.dart';
import 'package:expenses_tracker/utils/format_date.dart';
import 'package:expenses_tracker/utils/format_rupiah.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddExpensesScreen extends StatefulWidget {
  const AddExpensesScreen({super.key});

  @override
  State<AddExpensesScreen> createState() => _AddExpensesScreenState();
}

class _AddExpensesScreenState extends State<AddExpensesScreen> {
  TextEditingController categoryController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  DateTime currentDate = DateTime.now();

  @override
  void initState() {
    dateController.text = formatDate(DateTime.now().toString());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.background,
          // title: const Text('Add Expense'),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(25.sp),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Add Expense',
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
                SizedBox(height: 40.h),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.7,
                  child: TextFormField(
                    keyboardType: TextInputType.number,
                    controller: amountController,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      RupiahInputFormatter(),
                    ],
                    style: TextStyle(fontSize: 18.sp),
                    decoration: InputDecoration(
                      hintText: formatRupiah(100000),
                      // labelText: 'Expense Amount',
                      filled: true,
                      fillColor: Colors.white,
                      prefixIcon: Icon(
                        CupertinoIcons.money_dollar,
                        size: 18.sp,
                        color: Colors.blueGrey,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30.sp),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 30.h),
                // TextFormField(
                //   controller: categoryController,
                //   decoration: InputDecoration(
                //     hintText: 'Category',
                //     fillColor: Colors.white,
                //     filled: true,
                //     prefixIcon: Icon(
                //       CupertinoIcons.tag,
                //       size: 18.sp,
                //       color: Colors.blueGrey,
                //     ),
                // suffixIcon: IconButton(
                //   icon: Icon(
                //     CupertinoIcons.plus,
                //     size: 18.sp,
                //     color: Colors.blueGrey,
                //   ),
                //   onPressed: () {
                //     showDialog(
                //       context: context,
                //       builder: (context) {
                //         return AlertDialog(
                //           title: Text('Add New Category'),
                //           content: Column(
                //             mainAxisSize: MainAxisSize.min,
                //             children: [
                //               SizedBox(height: 15.h),
                //               TextFormField(
                //                 decoration: InputDecoration(
                //                   hintText: 'Name',
                //                   fillColor: Colors.white,
                //                   filled: true,
                //                   border: OutlineInputBorder(
                //                     borderRadius: BorderRadius.circular(12.sp),
                //                     borderSide: BorderSide.none,
                //                   ),
                //                 ),
                //               ),
                //               SizedBox(height: 15.h),
                //               TextFormField(
                //                 decoration: InputDecoration(
                //                   hintText: 'Icon',
                //                   fillColor: Colors.white,
                //                   filled: true,
                //                   border: OutlineInputBorder(
                //                     borderRadius: BorderRadius.circular(12.sp),
                //                     borderSide: BorderSide.none,
                //                   ),
                //                 ),
                //               ),
                //               SizedBox(height: 15.h),
                //               TextFormField(
                //                 decoration: InputDecoration(
                //                   hintText: 'Color',
                //                   fillColor: Colors.white,
                //                   filled: true,
                //                   border: OutlineInputBorder(
                //                     borderRadius: BorderRadius.circular(12.sp),
                //                     borderSide: BorderSide.none,
                //                   ),
                //                 ),
                //               ),
                //               SizedBox(height: 15.h),

                //             ],
                //           ),
                //         );
                //       },
                //     );
                //   },
                // ),
                //     border: OutlineInputBorder(
                //       borderRadius: BorderRadius.circular(12.sp),
                //       borderSide: BorderSide.none,
                //     ),
                //   ),
                // ),
                DropdownButtonFormField<String>(
                  value: categoryController.text.isEmpty
                      ? null
                      : categoryController.text,
                  items: categoryList.map((value) {
                        return DropdownMenuItem(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                  onChanged: (value) {
                    categoryController.text = value!;
                  },
                  decoration: InputDecoration(
                    hintText: 'Category',
                    filled: true,
                    fillColor: Colors.white,
                    prefixIcon: Icon(
                      CupertinoIcons.tag,
                      size: 18.sp,
                      color: Colors.blueGrey,
                      fontWeight: FontWeight.normal,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.sp),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                SizedBox(height: 15.h),
                TextFormField(
                  controller: descriptionController,
                  decoration: InputDecoration(
                    // labelText: 'Expense Type',
                    hintText: 'Description (e.g., Dinner at Bonte)',
                    fillColor: Colors.white,
                    filled: true,
                    prefixIcon: Icon(
                      CupertinoIcons.text_justify,
                      size: 18.sp,
                      color: Colors.blueGrey,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.sp),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                SizedBox(height: 15.h),
                TextFormField(
                  controller: dateController,
                  readOnly: true,
                  decoration: InputDecoration(
                    // labelText: 'Expense Type',
                    hintText: 'Date',
                    fillColor: Colors.white,
                    filled: true,
                    prefixIcon: Icon(
                      CupertinoIcons.calendar,
                      size: 18.sp,
                      color: Colors.blueGrey,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.sp),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onTap: () async {
                    DateTime? selectedDate = await showDatePicker(
                      context: context,
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(Duration(days: 1095)),
                      initialDate: currentDate,
                    );

                    if (selectedDate != null) {
                      String formattedDate = formatDate(
                        selectedDate.toString(),
                      );
                      setState(() {
                        dateController.text = formattedDate;
                        currentDate = selectedDate;
                      });
                    }
                  },
                ),
                SizedBox(height: 50.h),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(
                        horizontal: 50.sp,
                        vertical: 15.sp,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.sp),
                      ),
                    ),
                    onPressed: () {
                      // Handle save action
                    },
                    child: Text(
                      'Save',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                // Add your form fields and buttons here
              ],
            ),
          ),
        ),
      ),
    );
  }
}
