import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

import '../../cubits/get departments/get_departments_cubit.dart';

class DepartmentsDropDown extends StatelessWidget {
  const DepartmentsDropDown({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetDepartmentsCubit, GetDepartmentsState>(
      builder: (context, state) {
        final isLoading = state is GetDepartmentsLoading;
        final hasError = state is GetDepartmentsFailure;
        final String? backendError = hasError
            // ignore: unnecessary_cast
            ? (state as GetDepartmentsFailure).message
            : null;
        List<DropdownMenuItem<int>> items = [];
        if (state is GetDepartmentsSuccess) {
          items = state.departments
              .map(
                (d) => DropdownMenuItem<int>(value: d.id, child: Text(d.name)),
              )
              .toList();
        } else if (state is GetDepartmentsFailure) {
          items = [
            const DropdownMenuItem<int>(
              enabled: false,
              child: Text(
                'تعذر',
                style: TextStyle(color: Colors.red, fontSize: 12),
              ),
            ),
          ];
        }

        return FormBuilderDropdown<int>(
          name: 'department_id',
          isExpanded: true,
          items: items,
          enabled: !isLoading && !hasError && items.isNotEmpty,
          decoration: InputDecoration(
            labelText: 'الجهة / الدائرة المسؤولة',

            hintText: isLoading
                ? 'جاري التحميل...'
                : 'اختر الجهة / الدائرة المسؤولة',

            suffixIcon: isLoading
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: Padding(
                      padding: EdgeInsets.all(4),
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                : null,

            errorText: backendError,
          ),
          validator: (value) {
            if (hasError || isLoading) return null;

            if (value == null) {
              return 'يرجى اختيار الجهة المسؤولة';
            }
            return null;
          },
        );
      },
    );
  }
}
