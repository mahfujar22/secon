import 'package:flutter/material.dart';
import 'package:yanivash/features/settings/presentation/general_settings/widgets/danger_zone_widget.dart';
import 'package:yanivash/features/settings/presentation/general_settings/widgets/general_configuration_widget.dart';

class GeneralSettings extends StatefulWidget {
  const GeneralSettings({super.key});

  @override
  State<GeneralSettings> createState() => _GeneralSettingsState();
}

class _GeneralSettingsState extends State<GeneralSettings> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            GeneralConfigurationWidget(),
            DangerZoneWidget()
          ],
        ),
      ),
    );
  }
}