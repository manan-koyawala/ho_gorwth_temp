import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:udemy_x_ho_growth/models/countries_model.dart';
import 'package:udemy_x_ho_growth/utilities/line_divider.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/verify_order/verify_order_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/get_order_id/get_order_id_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_state.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/verify_order/verify_order_state.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/verify_order/verify_order_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/get_order_id/get_order_id_state.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/get_order_id/get_order_id_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/get_countries/get_countries_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/get_countries/get_countries_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/get_countries/get_countries_state.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/enroll_free_course/enroll_free_course_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/enroll_free_course/enroll_free_course_state.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/enroll_free_course/enroll_free_course_event.dart';

class PaymentScreen extends StatefulWidget {
  final String courseName;
  final String courseAuthors;
  final int amount;
  final int sellPrice;
  final String image_url;
  final String courseType;
  final String courseId;

  const PaymentScreen(
      {super.key,
      required this.image_url,
      required this.courseName,
      required this.courseAuthors,
      required this.amount,
      required this.sellPrice,
      required this.courseType,
      required this.courseId});

  @override
  _PaymentScreenState createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> with text_with_button {
  late Razorpay _razorpay;

  List<GetCountriesWithCode> getCountries = [];
  int discount = 0;

  List<String> currentCountries = [];
  List<String> currentStates = [];

  String? selectedCountry;
  String? selectedState;

  String selectedCountryId = "";
  String selectedStateId = "";
  @override
  void initState() {
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
    super.initState();
  }

  getCountryAndStates(String country) {
    // update country name
    setState(() {
      selectedCountry = country;
      currentCountries = getCountries.map((e) => e.countryName).toList();
      currentStates =
          getCountries.expand((e) => e.states.map((s) => s.stateName)).toList();
    });

    printDebug(">>> current countries ${currentCountries}");
    printDebug(">>> current states ${currentStates}");

    printDebug(">>> COUNTRY NAME $selectedCountry STATE NAME $selectedState");
  }

  getCountryAndStateId() {
    if (selectedCountry == null || selectedCountry == "") {
      toast(CustomStrings.err_select_country);
      return;
    }

    if (selectedState == null || selectedState == "") {
      toast(CustomStrings.err_select_state);
      return;
    }

    for (var country in getCountries) {
      if (country.countryName == selectedCountry) {
        setState(() {
          selectedCountryId = country.id;
        });
        for (var state in country.states) {
          if (state.stateName == selectedState) {
            setState(() {
              selectedStateId = state.id;
            });
          }
        }
      }
    }

    printDebug(">>> COUNTRY ID $selectedCountryId STATE ID $selectedStateId");

    enrollCourse();
  }

  enrollCourse() {
    if (widget.courseType.toLowerCase() ==
        CustomStrings.cost_type_free.toLowerCase()) {
      printDebug(">>> Free");
      context.read<EnrollFreeCourseBloc>().add(EnrollFreeCourseLoadEvent(
          courseId: widget.courseId,
          countryId: selectedCountryId,
          stateId: selectedStateId));
    } else {
      printDebug(">>> Paid");
      printDebug(
          ">>>courseID : ${widget.courseId} price : ${widget.amount} totalPrice : ${widget.sellPrice} subTotal : ${widget.sellPrice}");
      context.read<GetOrderIdBloc>().add(GetOrderIdLoadEvent(
            courseId: widget.courseId,
            price: widget.amount.toString(),
            totalPrice: widget.sellPrice.toString(),
            subTotal: widget.sellPrice.toString(),
            countryId: selectedCountryId,
            stateId: selectedStateId,
          ));
    }
  }

  @override
  void dispose() {
    getCountries.clear();
    selectedCountry = "India";
    selectedState = "";
    selectedCountryId = "";
    selectedStateId = "";
    CommonLoader.dismissLoader();
    _razorpay.clear();
    super.dispose();
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    printDebug(">>> Payment Success Called");
    printDebug(">>> response data :: ${response.data}");
    printDebug(">>> response data :: ${response.data?["razorpay_order_id"]}");
    CommonLoader.showLoader();
    context.read<VerifyOrderBloc>().add(
        VerifyOrderStartEvent(orderId: response.data?["razorpay_order_id"]));
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    printDebug('>>> message :: ${response.message!}');
    printDebug('>>> code :: ${response.code}');
    printDebug('>>> error :: ${response.error}');
    toast(CustomStrings.unable_to_make_payment);
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    printDebug(
        ">>> External Wallet Called Wallet name : ${response.walletName}");
  }

  void openCheckout(String orderId) async {
    String api_key = dotenv.get('RAZORPAY_API_KEY');
    printDebug(">>> api key $api_key");
    printDebug(
        ">>> $orderId ${CommonSharedPreferences.getUserName()} ${CommonSharedPreferences.getUserMobileNumber()}");
    CommonLoader.dismissLoader();
    var options = {
      'key': api_key,
      'amount': widget.sellPrice * 100,
      'name': CommonSharedPreferences.getUserName(),
      'description': widget.courseName,
      'currency': 'INR',
      'order_id': orderId,
      'prefill': {
        'name': CommonSharedPreferences.getUserName(),
        'contact': CommonSharedPreferences.getUserMobileNumber(),
        'email': 'test@razorpay.com',
      },
      'theme': {'color': '#FFCD00'},
      'external': {
        'wallets': ['paytm', 'phonepe']
      },
      'method': {
        'netbanking': true,
        'card': true,
        'wallet': true,
        'upi': true,
        'paylater': false
      },
    };

    try {
      CommonLoader.dismissLoader();
      _razorpay.open(options);
    } catch (e) {
      CommonLoader.dismissLoader();
      toast("Failed to initiate payment");
      printDebug(">>> ${e.toString()}");
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final textColor = theme.brightness == Brightness.dark
        ? theme.textTheme.bodyLarge?.color ?? Colors.white
        : Colors.black; // Set black for light mode, white for dark mode
    discount = widget.amount - widget.sellPrice;

    bool isFree = widget.courseType.toLowerCase() ==
        CustomStrings.cost_type_free.toLowerCase();

    return BlocProvider<UserProfileBloc>(
      create: (context) => UserProfileBloc()..add(UserProfileLoadEvent()),
      child: BlocProvider(
        create: (context) => GetCountriesBloc()..add(GetCountriesLoadEvent()),
        child: BlocConsumer<UserProfileBloc, UserProfileState>(
          listener: (context, state) {
            if (state is UserProfileLoadedState) {
              if (state.userProfileModel.getMe.userAddress.isNotEmpty &&
                  state.userProfileModel.getMe.userAddress[0].state != "") {
                printDebug(
                    ">>> state ${state.userProfileModel.getMe.userAddress[0].state}");
                setState(() {
                  selectedState =
                      state.userProfileModel.getMe.userAddress[0].state;
                });
              }
            }
          },
          builder: (context, state) {
            return BlocConsumer<VerifyOrderBloc, VerifyOrderState>(
              listener: (context, state) {
                if (state is VerifyOrderLoadingState) {
                  CommonLoader.showLoader();
                } else if (state is VerifyOrderNoInternetState) {
                  CommonLoader.dismissLoader();
                  toast(CustomStrings.no_internet,
                      toastLength: Toast.LENGTH_LONG);
                } else if (state is VerifyOrderSuccessState) {
                  printDebug(
                      ">>> ${state.verifyOrderModel.verifyOrderApp.transactionId} ${state.verifyOrderModel.verifyOrderApp.transactionStatus}");
                  if (state.verifyOrderModel.verifyOrderApp.transactionStatus ==
                      "COMPLETED") {
                    Navigation.pushNamedArgs(courseEnrollSuccessScreen, {
                      "courseName": widget.courseName,
                    });
                    CommonLoader.dismissLoader();
                  } else {
                    toast(CustomStrings.unable_to_make_payment);
                    CommonLoader.dismissLoader();
                  }
                } else if (state is VerifyOrderErrorState) {
                  CommonLoader.dismissLoader();
                  toast(state.errorMessage);
                }
              },
              builder: (context, state) {
                return BlocConsumer<GetOrderIdBloc, GetOrderIdState>(
                  listener: (context, state) {
                    if (state is GetOrderIdLoadingState) {
                      CommonLoader.showLoader();
                    } else if (state is GetOrderIdNoInternetState) {
                      CommonLoader.dismissLoader();
                      toast(CustomStrings.no_internet,
                          toastLength: Toast.LENGTH_LONG);
                    } else if (state is GetOrderIdLoadedState) {
                      printDebug(
                          ">>> Order id ${state.getOrderIdModel.createOrderFromAPP.id}");
                      openCheckout(state.getOrderIdModel.createOrderFromAPP.id);
                    } else if (state is GetOrderIdErrorState) {
                      CommonLoader.dismissLoader();
                      toast(state.errorMessage);
                    }
                  },
                  builder: (context, state) {
                    return BlocConsumer<EnrollFreeCourseBloc,
                        EnrollFreeCourseState>(
                      listener: (context, state) {
                        if (state is EnrollFreeCourseLoadingState) {
                          CommonLoader.showLoader();
                        } else if (state is EnrollFreeCourseNoInternetState) {
                          CommonLoader.dismissLoader();
                          toast(CustomStrings.no_internet,
                              toastLength: Toast.LENGTH_LONG);
                        } else if (state is EnrollFreeCourseLoadedState) {
                          Navigation.pushNamedArgs(courseEnrollSuccessScreen, {
                            "courseName": widget.courseName,
                          });
                          CommonLoader.dismissLoader();
                        } else if (state is EnrollFreeCourseErrorState) {
                          CommonLoader.dismissLoader();
                          toast(state.errorMessage);
                        }
                      },
                      builder: (context, state) {
                        return BlocConsumer<GetCountriesBloc,
                            GetCountriesState>(
                          listener: (context, state) {
                            if (state is GetCountriesLoadingState) {
                              CommonLoader.showLoader();
                            } else if (state is GetCountriesNoInternetState) {
                              CommonLoader.dismissLoader();
                              toast(CustomStrings.no_internet,
                                  toastLength: Toast.LENGTH_LONG);
                            } else if (state is GetCountriesLoadedState) {
                              CommonLoader.dismissLoader();
                              printDebug(">>> GOT THE DATA");
                              setState(() {
                                getCountries =
                                    state.countriesModel.getCountriesWithCode;
                              });
                              getCountryAndStates("India");
                            } else if (state is GetCountriesErrorState) {
                              CommonLoader.dismissLoader();
                              toast(CustomStrings.something_went_wrong);
                            }
                          },
                          builder: (context, state) {
                            return Scaffold(
                              backgroundColor: theme.canvasColor,
                              appBar: AppBar(
                                backgroundColor: theme.canvasColor,
                                elevation: 0,
                                leading: IconButton(
                                  icon:
                                      Icon(Icons.arrow_back, color: textColor),
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                ),
                              ),
                              body: SafeArea(
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(16.0),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                child: SizedBox(
                                                  width: 100,
                                                  height: 100,
                                                  child: CachedImageViewer(
                                                      image_url:
                                                          widget.image_url),
                                                ),
                                              ),
                                              const SizedBox(width: 12),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      maxLines: 2,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      widget.courseName,
                                                      style: TextStyle(
                                                        fontSize: 20,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: textColor,
                                                      ),
                                                    ),
                                                    const SizedBox(height: 4),
                                                    Text(
                                                      maxLines: 2,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      'by ${widget.courseAuthors}',
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                        color:
                                                            theme.brightness ==
                                                                    Brightness
                                                                        .light
                                                                ? Colors.black
                                                                : theme
                                                                    .hintColor,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: SingleChildScrollView(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 16.0),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            _buildDropdown(
                                                'Country*',
                                                currentCountries,
                                                selectedCountry, (newValue) {
                                              setState(() {
                                                selectedCountry =
                                                    newValue ?? "";
                                              });
                                            }, textColor, "Select Country"),
                                            const SizedBox(height: 12),
                                            _buildDropdown(
                                                'State*',
                                                currentStates,
                                                selectedState, (newValue) {
                                              setState(() {
                                                selectedState = newValue ?? "";
                                              });
                                            }, textColor, "Select State"),
                                            const SizedBox(height: 20),
                                            Text(
                                              'Order Summary:',
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                  color: textColor),
                                            ),
                                            isFree
                                                ? Column(
                                                    children: [
                                                      SizedBox(height: 10),
                                                      LineDivider(
                                                        dashlength: 5,
                                                        color: theme.focusColor,
                                                        dashGapGradient: [
                                                          theme.canvasColor,
                                                          theme.canvasColor
                                                        ],
                                                      ),
                                                      SizedBox(height: 10),
                                                      _buildSummaryRow(
                                                          'Total Payable:',
                                                          CustomStrings
                                                              .cost_type_free,
                                                          textColor,
                                                          isBold: true),
                                                    ],
                                                  )
                                                : Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      const SizedBox(height: 8),
                                                      _buildSummaryRow(
                                                          'Course Amount:',
                                                          '$rupeeSymbol${widget.amount.toStringAsFixed(2)}',
                                                          textColor),
                                                      _buildSummaryRow(
                                                          'Discount:',
                                                          '$rupeeSymbol${discount.toStringAsFixed(2)}',
                                                          textColor),
                                                      _buildSummaryRow(
                                                          'Subtotal:',
                                                          '$rupeeSymbol${widget.sellPrice.toStringAsFixed(2)}',
                                                          textColor,
                                                          isBold: true),
                                                      SizedBox(height: 10),
                                                      LineDivider(
                                                        dashlength: 5,
                                                        color: theme.focusColor,
                                                        dashGapGradient: [
                                                          theme.canvasColor,
                                                          theme.canvasColor
                                                        ],
                                                      ),
                                                      SizedBox(height: 10),
                                                      _buildSummaryRow(
                                                          'Total Payable:',
                                                          '$rupeeSymbol${widget.sellPrice.toStringAsFixed(2)}',
                                                          textColor,
                                                          isBold: true),
                                                      const SizedBox(height: 4),
                                                      Text(
                                                        '*Includes Taxes',
                                                        style: TextStyle(
                                                            fontSize: 12,
                                                            color: theme.brightness ==
                                                                    Brightness
                                                                        .light
                                                                ? Colors.black
                                                                : theme
                                                                    .hintColor),
                                                      ),
                                                    ],
                                                  ),
                                            const SizedBox(height: 20),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(16.0),
                                      child: Column(
                                        children: [
                                          SizedBox(
                                            width: double.infinity,
                                            height: 50,
                                            child: ElevatedButton(
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: isDark
                                                    ? Color(0XFFFFCD00)
                                                    : Color(0XFFFFCD00),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                ),
                                              ),
                                              onPressed: () {
                                                getCountryAndStateId();
                                              },
                                              child: Text(
                                                isFree
                                                    ? CustomStrings
                                                        .proceed_to_enroll
                                                    : 'Proceed to Pay $rupeeSymbol${widget.sellPrice.toStringAsFixed(2)}',
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.black),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(height: 10),
                                          Center(
                                            child: Text(
                                              'By proceeding you agree to our Terms, Privacy & Refund Policy',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: theme.brightness ==
                                                        Brightness.light
                                                    ? Colors.black
                                                    : theme.hintColor,
                                              ),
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
                        );
                      },
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildDropdown(
    String label,
    List<String> items,
    String? value,
    ValueChanged<String?>? onChanged,
    Color textColor,
    String hintText,
  ) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final borderColor =
        isDark ? Colors.white : Colors.black; // Set border color

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
              fontSize: 16, fontWeight: FontWeight.bold, color: textColor),
        ),
        const SizedBox(height: 8),
        Material(
          child: InkWell(
            splashFactory: NoSplash.splashFactory,
            child: DropdownButtonFormField<String>(
              hint: text(
                  text: hintText, fontSize: 16, textColor: theme.cardColor),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderSide:
                      BorderSide(color: borderColor), // Set border color
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                      color: borderColor), // Set enabled border color
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                      color: borderColor, width: 2), // Set focused border color
                ),
              ),
              value: value,
              items: items.map((String item) {
                return DropdownMenuItem(value: item, child: Text(item));
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryRow(String title, String value, Color textColor,
      {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
                fontSize: 16,
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
                color: textColor),
          ),
          Text(
            value,
            style: TextStyle(
                fontSize: 16,
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
                color: textColor),
          ),
        ],
      ),
    );
  }
}
