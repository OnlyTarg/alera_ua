import 'package:alera_ua/common/constants/region_uid.dart';
import 'package:alera_ua/common/theme/app_colors.dart';
import 'package:alera_ua/common/theme/app_paddings.dart';
import 'package:alera_ua/common/theme/app_radius.dart';
import 'package:alera_ua/common/theme/text_styles.dart';
import 'package:flutter/material.dart';

class RegionDropdown extends StatefulWidget {
  const RegionDropdown({required this.onSelected, super.key});
  final ValueChanged<Region> onSelected;
  @override
  State<RegionDropdown> createState() => _RegionDropdownState();
}

class _RegionDropdownState extends State<RegionDropdown> {
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final fillColor = _isFocused
        ? Colors.white.withValues(alpha: 0.6)
        : Colors.white;

    final borderColor = _isFocused ? Colors.transparent : Colors.white;

    final border = OutlineInputBorder(
      borderRadius: AppRadius.dropdown,
      borderSide: BorderSide(color: borderColor),
    );

    return Focus(
      onFocusChange: (focused) {
        setState(() => _isFocused = focused);
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: AppRadius.dropdown,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.25),
              blurRadius: 4,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: DropdownMenu(
          focusNode: _focusNode,
          onSelected: (value) {
            if (value == null) return;
            widget.onSelected(value);
          },
          width: MediaQuery.of(context).size.width - 24,
          hintText: 'Оберіть місто або регіон',
          leadingIcon: const Icon(
            Icons.search,
            color: AppColors.searchIconColor,
          ),
          textStyle: TextStyles.searchHint,
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: fillColor,
            border: border,
            enabledBorder: border,
            focusedBorder: border,
            hintStyle: TextStyles.searchHint,
          ),
          menuStyle: MenuStyle(
            backgroundColor: const WidgetStatePropertyAll(Colors.white),
            surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(borderRadius: AppRadius.dropdown),
            ),
            elevation: const WidgetStatePropertyAll(8),
            maximumSize: const WidgetStatePropertyAll(
              Size(double.infinity, 300),
            ),
          ),
          dropdownMenuEntries: Region.values
              .map(
                (region) => DropdownMenuEntry<Region>(
                  value: region,
                  label: region.label,
                  labelWidget: Text(
                    region.label,
                    style: TextStyles.searchItemsHint,
                  ),
                  style: ButtonStyle(
                    visualDensity: const VisualDensity(vertical: -4),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    padding: const WidgetStatePropertyAll(
                      AppPaddings.horizontal12,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}
