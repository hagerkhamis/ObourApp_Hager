import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';

enum InputFieldType { normal, password, uploadImage, phone }

class CustomInputField extends StatefulWidget {
  final String label;
  final String hintText;
  final String value;
  final Function(String) onChanged;
  final InputFieldType type;
  final Widget? leftIcon; 
  final Widget? rightIcon;

  const CustomInputField({
    super.key,
    required this.label,
    required this.hintText,
    required this.value,
    required this.onChanged,
    this.type = InputFieldType.normal,
    this.leftIcon,
    this.rightIcon,
  });

  @override
  State<CustomInputField> createState() => _CustomInputFieldState();
}

class _CustomInputFieldState extends State<CustomInputField> {
  bool _obscureText = true;
  String fieldValue = '';

  @override
  void initState() {
    super.initState();
    fieldValue = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController(text: fieldValue);

    Widget? leftIcon;
    if (widget.type == InputFieldType.password) {
      leftIcon = IconButton(
        icon: Icon(_obscureText ? Icons.visibility_off : Icons.remove_red_eye),
        onPressed: () {
          setState(() {
            _obscureText = !_obscureText;
          });
        },
      );
    } else if (widget.type == InputFieldType.uploadImage) {
      leftIcon = IconButton(
        icon: const Icon(Icons.download, size: 22),
        onPressed: () => _showUploadOptions(context),
      );
    } else if (widget.leftIcon != null) {
      leftIcon = widget.leftIcon;
    }

    Widget? rightIcon = widget.type == InputFieldType.phone ? widget.rightIcon : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            widget.label,
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              fontFamily: 'Tajawal',
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          readOnly: widget.type == InputFieldType.uploadImage,
          keyboardType:
              widget.type == InputFieldType.normal || widget.type == InputFieldType.phone
                  ? TextInputType.text
                  : null,
          obscureText: widget.type == InputFieldType.password ? _obscureText : false,
          textAlign: widget.type == InputFieldType.phone ? TextAlign.left : TextAlign.right,
          onChanged: (val) {
            fieldValue = val;
            widget.onChanged(val);
          },
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: const TextStyle(color: Colors.grey, fontFamily: 'Tajawal'),
            filled: true,
            fillColor: Colors.grey.shade100,
            contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide(color: Colors.grey.shade400),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide(color: Colors.grey.shade400),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: const BorderSide(color: Colors.green, width: 1.5),
            ),
            prefixIcon: leftIcon != null
                ? Padding(
                    padding: const EdgeInsets.only(left: 12),
                    child: leftIcon,
                  )
                : null,
            suffixIcon: rightIcon != null
                ? Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: rightIcon,
                  )
                : null,
          ),
        ),
      ],
    );
  }

  void _showUploadOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.image),
              title: const Text('اختر من الصور'),
              onTap: () async {
                Navigator.pop(context);
                final pickedImage =
                    await ImagePicker().pickImage(source: ImageSource.gallery);
                if (pickedImage != null) {
                  setState(() {
                    fieldValue = pickedImage.path;
                  });
                  widget.onChanged(pickedImage.path);
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.folder),
              title: const Text('اختر من الملفات'),
              onTap: () async {
                Navigator.pop(context);
                final result = await FilePicker.platform.pickFiles(type: FileType.any);
                if (result != null && result.files.isNotEmpty) {
                  setState(() {
                    fieldValue = result.files.single.path!;
                  });
                  widget.onChanged(result.files.single.path!);
                }
              },
            ),
          ],
        );
      },
    );
  }
}
