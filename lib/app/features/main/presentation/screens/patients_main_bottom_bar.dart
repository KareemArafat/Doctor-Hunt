import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/app/core/widgets/custom_scaffold.dart';
import 'package:doctor_hunt/app/features/appointments/presentation/screens/appointments_page.dart';
import 'package:doctor_hunt/app/features/favorite/presentation/controllers/fav_cubit/fav_cubit.dart';
import 'package:doctor_hunt/app/features/favorite/presentation/screens/fav_doctors_page.dart';
import 'package:doctor_hunt/app/features/patient_home/presentation/screens/home_page.dart';
import 'package:doctor_hunt/app/features/settings/presentation/screens/settings_page.dart';
import 'package:doctor_hunt/app/shared/controllers/user_model_cubit/user_model_cubit.dart';
import 'package:doctor_hunt/app/shared/functions/bottom_bar_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class PatientsMainBottomBar extends StatefulWidget {
  const PatientsMainBottomBar({super.key});

  @override
  State<PatientsMainBottomBar> createState() => _PatientsMainBottomBarState();
}

class _PatientsMainBottomBarState extends State<PatientsMainBottomBar> {
  final List<Widget> pages = [
    HomePage(),
    FavDoctorsPage(),
    AppointmentsPage(),
    SettingsPage(),
  ];
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    context.read<UserModelCubit>().getUserModel();
    context.read<FavCubit>().getAllFav();
  }

  void onTap(int value) {
    FocusManager.instance.primaryFocus?.unfocus();
    SystemChannels.textInput.invokeMethod<void>('TextInput.hide');
    setState(() => currentIndex = value);
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      withPadding: currentIndex != 0,
      body: IndexedStack(index: currentIndex, children: pages),
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          highlightColor: Colors.transparent,
          splashFactory: NoSplash.splashFactory,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          child: BottomNavigationBar(
            backgroundColor: AppColors.white,
            currentIndex: currentIndex,
            selectedFontSize: 0,
            onTap: onTap,
            items: [
              bottomBarItem(icon: FontAwesomeIcons.solidHouse.data),
              bottomBarItem(icon: FontAwesomeIcons.solidHeart.data),
              bottomBarItem(icon: FontAwesomeIcons.bookOpen.data),
              bottomBarItem(icon: FontAwesomeIcons.userGear.data),
            ],
          ),
        ),
      ),
    );
  }
}
