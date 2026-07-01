import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/core/di/injection_container.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/product.dart';
import 'package:isd_application/features%20new/incentives/presentation/bloc/product/add_product_cubit.dart';
import 'package:isd_application/features%20new/incentives/presentation/screens/widgets/product_label_widget.dart';
import 'package:isd_application/shared/widgets/my_container.dart';
import 'package:isd_application/shared/widgets/my_text_field.dart';

class ProductCard extends StatefulWidget {
  const ProductCard({
    super.key,
    this.isEdit,
    this.onTap,
    required this.incentiveId,
    required this.categoryId,
    this.product,
    this.onSave,
  });
  final bool? isEdit;
  final VoidCallback? onTap;
  final String incentiveId;
  final String categoryId;
  final Product? product;
  final VoidCallback? onSave;

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _defaultAmtController = TextEditingController();
  final TextEditingController _comboController = TextEditingController();
  final TextEditingController _agingController = TextEditingController();
  late Product product;
  bool? isEdit;
  @override
  void initState() {
    if (widget.product != null) {
      product = widget.product!;
    } else {
      product = Product(
        name: '',
        defaultAmt: 0,
        comboAmt: 0,
        agingAmt: 0,
        id: '',
      );
    }

    super.initState();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _defaultAmtController.dispose();
    _comboController.dispose();
    _agingController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    isEdit = widget.isEdit;

    return Column(
      children: [
        MyContainer(
          padding: 16,
          child: Column(
            spacing: 12,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  isEdit != null && !isEdit!
                      ? Text(
                        product.name,
                        style: myFont.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      )
                      : Expanded(
                        child: MyTextField(
                          controller: _nameController,
                          placeholder: 'Name',
                        ),
                      ),
                  if (isEdit != null)
                    SizedBox(
                      width: 25,
                      height: 25,
                      child: IconButton(
                        style: IconButton.styleFrom(
                          padding: EdgeInsets.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        iconSize: 20,
                        onPressed: () {
                          _nameController.text = product.name;
                          _defaultAmtController.text =
                              product.defaultAmt.toString();
                          _agingController.text = product.agingAmt.toString();
                          _comboController.text = product.comboAmt.toString();
                          widget.onTap!();
                        },
                        icon: Icon(Icons.edit_outlined),
                      ),
                    ),
                ],
              ),
              Row(
                spacing: 12,
                children: [
                  isEdit != null && !isEdit!
                      ? ProductLabelWidget(
                        label: 'DEFAULT',
                        value: product.defaultAmt,
                      )
                      : Expanded(
                        child: MyTextField(
                          controller: _defaultAmtController,
                          placeholder: '₹',
                          label: 'DEFAULT',
                        ),
                      ),
                  isEdit != null && !isEdit!
                      ? ProductLabelWidget(
                        label: 'AGING',
                        value: product.agingAmt,
                      )
                      : Expanded(
                        child: MyTextField(
                          controller: _agingController,
                          placeholder: '₹',
                          label: 'AGING',
                        ),
                      ),
                  isEdit != null && !isEdit!
                      ? ProductLabelWidget(
                        label: 'COMBO',
                        value: product.comboAmt,
                      )
                      : Expanded(
                        child: MyTextField(
                          controller: _comboController,
                          placeholder: '₹',
                          label: 'COMBO',
                        ),
                      ),
                ],
              ),
              SizedBox(),
              if (isEdit != null && isEdit!) _onEdit(),
            ],
          ),
        ),
        if (isEdit == null)
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Align(alignment: Alignment.bottomRight, child: _onAdd()),
          ),
      ],
    );
  }

  _onEdit() {
    return BlocProvider(
      create: (context) => sl<AddProductCubit>(),
      child: BlocConsumer<AddProductCubit, AddProductState>(
        listener: (context, state) {
          if (state is AddProductSuccess) {
            product = state.product;
            widget.onSave!();
          }
          if (state is AddProductError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: Colors.red[800],
                content: Text(
                  state.error!,
                  style: myFont.copyWith(color: Colors.white),
                ),
              ),
            );
          }
        },
        builder: (context, state) {
          return state is AddProductProcessing
              ? CircularProgressIndicator()
              : Row(
                spacing: 12,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      minimumSize: Size.zero,
                      foregroundColor: Colors.red.shade900,
                      side: BorderSide(color: Colors.red.shade900),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(4),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                    onPressed: () {},
                    icon: Icon(Icons.delete_outline),
                    label: Text('Delete'),
                  ),

                  FilledButton.icon(
                    style: OutlinedButton.styleFrom(
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      minimumSize: Size.zero,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(4),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                    onPressed: () {
                      final updateProduct = Product(
                        name: _nameController.text.trim(),
                        defaultAmt: double.parse(
                          _defaultAmtController.text.trim(),
                        ),
                        comboAmt: double.parse(_comboController.text.trim()),
                        agingAmt: double.parse(_agingController.text.trim()),
                        id: widget.product != null ? product.id : '',
                      );

                      context.read<AddProductCubit>().onEditProduct(
                        widget.incentiveId,
                        widget.categoryId,
                        updateProduct,
                      );
                    },
                    icon: Icon(Icons.save_outlined),
                    label: Text('Save'),
                  ),
                ],
              );
        },
      ),
    );
  }

  _onAdd() {
    return BlocProvider(
      create: (context) => sl<AddProductCubit>(),
      child: BlocConsumer<AddProductCubit, AddProductState>(
        listener: (context, state) {
          if (state is AddProductSuccess) {
            Navigator.pop(context);
          }
        },
        builder: (context, state) {
          return state is AddProductProcessing
              ? CircularProgressIndicator()
              : FilledButton(
                onPressed: () {
                  final updateProduct = Product(
                    name: _nameController.text.trim(),
                    defaultAmt: double.parse(_defaultAmtController.text.trim()),
                    comboAmt: double.parse(_comboController.text.trim()),
                    agingAmt: double.parse(_agingController.text.trim()),
                    id: '',
                  );

                  context.read<AddProductCubit>().onAddProduct(
                    widget.incentiveId,
                    widget.categoryId,
                    updateProduct,
                  );
                },
                child: Text('Add'),
              );
        },
      ),
    );
  }
}
