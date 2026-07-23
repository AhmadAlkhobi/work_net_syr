
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../shared/custom_widgets/custom_container_button.dart';

class SelectionListView<T> extends StatefulWidget {
  final String title;
  final List<T> items;
  final T? selectedItem;
  final Function(T) onSave;
  final Widget Function(T item, bool isSelected)
      itemBuilder;

  const SelectionListView({
    Key? key,
    required this.title,
    required this.items,
    this.selectedItem,
    required this.onSave,
    required this.itemBuilder,
  }) : super(key: key);

  @override
  State<SelectionListView<T>> createState() => _SelectionListViewState<T>();
}

class _SelectionListViewState<T> extends State<SelectionListView<T>> {
  late Rx<T?> tempSelectedItem;

  @override
  void initState() {
    super.initState();
    tempSelectedItem = Rx(widget.selectedItem);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title), centerTitle: true),
      body: Column(
        children: [
          Expanded(
            child: ListView.separated(
              itemCount: widget.items.length,
              itemBuilder: (context, index) {
                final item = widget.items[index];

                return Obx(() {
                  final isSelected = tempSelectedItem.value == item;

                  return InkWell(
                    onTap: () => tempSelectedItem.value = item,
                    child: widget.itemBuilder(item, isSelected),
                  );
                });
              },
              separatorBuilder: (context, index) => Divider(height: 1),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: customButton(
              text: 'حفظ',
              onTap: () {
                if (tempSelectedItem.value != null) {
                  widget.onSave(tempSelectedItem.value!);

                }
              },
            ),
          )
        ],
      ),
    );
  }
}
