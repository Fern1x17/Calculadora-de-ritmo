import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_theme.dart';
import '../models/app_language.dart';
import '../models/measurement_system.dart';
import '../providers/settings_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final s = settings.strings;

    return Scaffold(
      appBar: AppBar(
        title: Text(s.titleSettings),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: context.colorDivider),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SettingsCard(
              title: s.settingsMeasurementSystem,
              child: Column(
                children: [
                  _RadioOption(
                    label: s.settingsMetric,
                    subtitle: s.settingsMetricSubtitle,
                    selected: settings.system == MeasurementSystem.metric,
                    onTap: () => settings.setSystem(MeasurementSystem.metric),
                  ),
                  Divider(height: 1, color: context.colorDivider),
                  _RadioOption(
                    label: s.settingsImperial,
                    subtitle: s.settingsImperialSubtitle,
                    selected: settings.system == MeasurementSystem.imperial,
                    onTap: () =>
                        settings.setSystem(MeasurementSystem.imperial),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _SettingsCard(
              title: s.settingsLanguage,
              child: Column(
                children: [
                  _RadioOption(
                    label: s.settingsSpanish,
                    subtitle: 'Español',
                    selected: settings.language == AppLanguage.spanish,
                    onTap: () => settings.setLanguage(AppLanguage.spanish),
                  ),
                  Divider(height: 1, color: context.colorDivider),
                  _RadioOption(
                    label: s.settingsEnglish,
                    subtitle: 'English',
                    selected: settings.language == AppLanguage.english,
                    onTap: () => settings.setLanguage(AppLanguage.english),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _SettingsCard(
              title: s.settingsAppearance,
              child: _SwitchOption(
                label: s.settingsDarkMode,
                subtitle: s.settingsDarkModeSubtitle,
                value: settings.isDarkMode,
                onChanged: settings.setDarkMode,
              ),
            ),
            const SizedBox(height: 32),
            _InfoCard(text: s.settingsInfoText),
          ],
        ),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  final String title;
  final Widget child;

  const _SettingsCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 10),
          child: Text(
            title.toUpperCase(),
            style: TextStyle(
              color: context.colorTextSecondary,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: context.colorSurface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: context.colorDivider),
          ),
          child: child,
        ),
      ],
    );
  }
}

class _RadioOption extends StatelessWidget {
  final String label;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  const _RadioOption({
    required this.label,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      color: context.colorTextPrimary,
                      fontSize: 15,
                      fontWeight:
                          selected ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: context.colorTextSecondary,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: selected ? AppColors.accent : context.colorDivider,
                  width: selected ? 6 : 2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SwitchOption extends StatelessWidget {
  final String label;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SwitchOption({
    required this.label,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: context.colorTextPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: context.colorTextSecondary,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: AppColors.accent,
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String text;
  const _InfoCard({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colorChipUnselected,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline_rounded,
              color: context.colorTextSecondary, size: 18),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: context.colorTextSecondary,
                fontSize: 13,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
