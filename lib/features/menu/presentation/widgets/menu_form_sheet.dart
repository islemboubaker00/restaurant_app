import 'package:flutter/material.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:reestaurant_app/core/utils/validators.dart';
import 'package:reestaurant_app/features/reusable_widgets/feedback.dart';
import 'package:reestaurant_app/features/reusable_widgets/loading_button.dart';
import 'package:reestaurant_app/features/reusable_widgets/text_form_field.dart';

/// Saves the form and returns the error, or null when it worked.
typedef SaveMenuForm =
    Future<Object?> Function(String name, String description, num? price);

/// Bottom sheet used to add or edit a category or an item.
Future<void> showMenuFormSheet(
  BuildContext context, {
  required String title,
  required SaveMenuForm onSave,
  String? name,
  String? description,
  num? price,
  bool withPrice = false,
}) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  useRootNavigator: true,
  useSafeArea: true,
  backgroundColor: seatlyCream,
  showDragHandle: true,
  builder: (_) => _MenuFormSheet(
    title: title,
    onSave: onSave,
    name: name,
    description: description,
    price: price,
    withPrice: withPrice,
  ),
);

class _MenuFormSheet extends StatefulWidget {
  final String title;
  final SaveMenuForm onSave;
  final String? name;
  final String? description;
  final num? price;
  final bool withPrice;

  const _MenuFormSheet({
    required this.title,
    required this.onSave,
    required this.name,
    required this.description,
    required this.price,
    required this.withPrice,
  });

  @override
  State<_MenuFormSheet> createState() => _MenuFormSheetState();
}

class _MenuFormSheetState extends State<_MenuFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final _nameController = TextEditingController(text: widget.name);
  late final _descriptionController = TextEditingController(
    text: widget.description,
  );
  late final _priceController = TextEditingController(
    text: widget.price?.toString(),
  );
  bool _isSaving = false;
  String? _error;

  num? get _price =>
      num.tryParse(_priceController.text.trim().replaceAll(',', '.'));

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _isSaving = true;
      _error = null;
    });
    final error = await widget.onSave(
      _nameController.text.trim(),
      _descriptionController.text.trim(),
      widget.withPrice ? _price : null,
    );
    if (!mounted) return;
    if (error == null) {
      Navigator.pop(context);
      return;
    }
    setState(() {
      _isSaving = false;
      _error = friendlyError(error, 'Could not save. Please try again.');
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 18),
            CustomTextFormField(
              controller: _nameController,
              labelText: 'Name',
              hintText: 'Enter a name',
              textInputAction: TextInputAction.next,
              validator: requiredField('Please enter a name'),
            ),
            const SizedBox(height: 14),
            CustomTextFormField(
              controller: _descriptionController,
              labelText: 'Description',
              hintText: 'Describe it in a few words',
              validator: requiredField('Please enter a description'),
            ),
            if (widget.withPrice) ...[
              const SizedBox(height: 14),
              CustomTextFormField(
                controller: _priceController,
                labelText: 'Price (TND)',
                hintText: 'e.g. 15',
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (_) => (_price ?? 0) > 0
                    ? null
                    : 'Please enter a price above 0',
              ),
            ],
            if (_error case final error?) ...[
              const SizedBox(height: 14),
              Text(error, style: TextStyle(color: Colors.red.shade700)),
            ],
            const SizedBox(height: 20),
            LoadingButton(
              label: 'Save',
              isLoading: _isSaving,
              onPressed: _save,
            ),
          ],
        ),
      ),
    );
  }
}
