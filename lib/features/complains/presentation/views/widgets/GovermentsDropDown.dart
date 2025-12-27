import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

import '../../cubits/get departments/get_departments_cubit.dart';
import '../../cubits/get goverments/get_goverments_cubit.dart';

class GovermentsDropDown extends StatefulWidget {
  const GovermentsDropDown({super.key});

  @override
  State<GovermentsDropDown> createState() => _GovermentsDropDownState();
}

class _GovermentsDropDownState extends State<GovermentsDropDown> {
  @override
  void initState() {
    context.read<GetGovermentsCubit>().getGoverments();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetGovermentsCubit, GetGovermentsState>(
      builder: (context, state) {
        final isLoading = state is GetGovermentsLoading;
        final hasError = state is GetGovermentsError;
        final String? backendError = hasError
            // ignore: unnecessary_cast
            ? (state as GetGovermentsError).message
            : null;
        List<DropdownMenuItem<int>> items = [];
        if (state is GetGovermentsSuccess) {
          items = state.goverments
              .map(
                (g) => DropdownMenuItem<int>(value: g.id, child: Text(g.name)),
              )
              .toList();
        } else if (state is GetGovermentsError) {
          items = [
            const DropdownMenuItem<int>(
              enabled: false,
              child: Text(
                'تعذّر تحميل المحافظات، اضغط لإعادة المحاولة ',
                style: TextStyle(color: Colors.red, fontSize: 12),
              ),
            ),
          ];
        }

        return FormBuilderDropdown<int>(
          name: 'governorate_id',
          isExpanded: true,
          items: items,
          enabled: !isLoading && !hasError && items.isNotEmpty,
          decoration: InputDecoration(
            labelText: 'المحافظة',

            hintText: isLoading
                ? 'جاري تحميل المحافظات...'
                : hasError
                ? 'حدث خطأ أثناء تحميل المحافظات'
                : 'اختر المحافظة',

            suffixIcon: isLoading
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: Padding(
                      padding: EdgeInsets.all(4),
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                : hasError
                ? IconButton(
                    icon: const Icon(Icons.refresh),
                    onPressed: () {
                      context.read<GetGovermentsCubit>().getGoverments();
                    },
                  )
                : null,

            errorText: backendError,
          ),
          validator: (value) {
            if (hasError || isLoading) return null;

            if (value == null) {
              return 'يرجى اختيار المحافظة';
            }
            return null;
          },
          onChanged: (value) {
            if (value != null) {
              context.read<GetDepartmentsCubit>().getDepartments(
                governorateId: value,
              );
            }
          },
        );
      },
    );
  }
}
