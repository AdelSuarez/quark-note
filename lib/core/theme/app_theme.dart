import 'package:flutter/material.dart';
import 'package:quark_note/core/const/colors.dart';

class AppTheme {
  ThemeData getTheme() => ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.black,
      // brightness: Brightness.dark,
    ),
    // colorSchemeSeed: Colors.grey,
    scaffoldBackgroundColor: AppColor.neutral.value,
    useMaterial3: true,

    appBarTheme: AppBarTheme(
      elevation: 0,
      foregroundColor: AppColor.primary.value,
      backgroundColor: AppColor.neutral.value,
      scrolledUnderElevation: 0,
    ),

    textSelectionTheme: TextSelectionThemeData(
      // El color de fondo del texto resaltado/seleccionado
      selectionColor: AppColor.select.value.withValues(alpha: 0.5),
      //  El color del cursor (la barra que parpadea)
      cursorColor: AppColor.primary.value,
      // El color de los tiradores/gotitas para arrastrar la selección
      selectionHandleColor: AppColor.primary.value,
    ),

    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColor.neutral.value,
      indicatorColor: AppColor.primary.value,

      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return IconThemeData(color: AppColor.neutral.value, size: 24);
        }
        return IconThemeData(color: AppColor.primary.value, size: 24);
      }),

      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return TextStyle(
            color: AppColor.primary.value,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          );
        }
        return null;
      }),

      indicatorShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      // shape: CircleBorder(),
      backgroundColor: AppColor.primary.value,
      foregroundColor: AppColor.neutral.value,
      elevation: 3,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return AppColor.primary.value.withValues(alpha: .5);
          }
          return AppColor.primary.value;
        }),
        foregroundColor: WidgetStateProperty.all(AppColor.neutral.value),
      ),
    ),

    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppColor.background.value,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: ButtonStyle(
        iconColor: WidgetStateProperty.all(AppColor.primary.value),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: ButtonStyle(
        iconColor: WidgetStateProperty.all(AppColor.primary.value),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: AppColor.primary.value, width: 2),
      ),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
    ),

    checkboxTheme: CheckboxThemeData(
      // Controla el color de fondo del checkbox según su estado
      fillColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.selected)) {
          return Colors.black; // Fondo negro al estar seleccionado
        }
        return Colors.transparent; // Fondo transparente al estar desmarcado
      }),

      // Controla el color del borde externo cuando está desmarcado o seleccionado
      side: WidgetStateBorderSide.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const BorderSide(color: Colors.black, width: 2);
        }
        return const BorderSide(
          color: Colors.grey,
          width: 2,
        ); // Borde gris desmarcado
      }),

      // Color de la palomita/visto bueno
      checkColor: WidgetStateProperty.all(Colors.white),

      // Opcional: Da forma redondeada a las esquinas del checkbox en toda la app
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
    ),
  );
}
