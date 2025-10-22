import 'package:flutter/material.dart';

class CustomDropdownField extends StatefulWidget {
  final String? label;
  final String? value;
  final List<String>? items;
  final Function(String)? onChanged;
  final String? hint;

  const CustomDropdownField({
    super.key,
    this.label,
    this.value,
    this.items,
    this.onChanged,
    this.hint,
  });

  @override
  State<CustomDropdownField> createState() => _CustomDropdownFieldState();
}

class _CustomDropdownFieldState extends State<CustomDropdownField> {
  String? selectedValue;

  @override
  void initState() {
    super.initState();
    selectedValue =
        (widget.items?.contains(widget.value) ?? false) ? widget.value : null;
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end, 
      children: [
        if (widget.label != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                widget.label!,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Tajawal',
                ),
              ),
            ),
          ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: Colors.grey.shade400),
            color: Colors.grey.shade100,
          ),
          child: Row(
            children: [
              Icon(
                Icons.arrow_drop_down,
                color: Colors.grey.shade600,
                size: 30,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedValue,
                    isExpanded: true,
                    onChanged: (val) {
                      if (val != null) {
                        setState(() {
                          selectedValue = val;
                        });
                        if (widget.onChanged != null) widget.onChanged!(val);
                      }
                    },
                    items: widget.items?.map((item) {
                      return DropdownMenuItem<String>(
                        value: item,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            item,
                            textAlign: TextAlign.right,
                            style: const TextStyle(fontFamily: 'Tajawal'),
                          ),
                        ),
                      );
                    }).toList(),
                  hint: Align(
  alignment: Alignment.centerRight,
  child: Text(
    widget.hint ?? '',
    textAlign: TextAlign.right,
    style: const TextStyle(
      color: Colors.grey,
      fontFamily: 'Tajawal',
    ),
  ),
),
                    icon: const SizedBox.shrink(), 
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
