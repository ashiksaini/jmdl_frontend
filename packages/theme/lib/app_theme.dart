import 'package:jmdl_theme/material_theme.dart';

class AppTheme {
  const AppTheme({required this.lightTheme, required this.darkTheme});

  factory AppTheme.admin() => AppTheme(
    lightTheme: MaterialTheme.light(
      bodyFont: 'Open Sans',
      displayFont: 'Raleway',
    ),
    darkTheme: MaterialTheme.dark(
      bodyFont: 'Open Sans',
      displayFont: 'Raleway',
    ),
  );

  factory AppTheme.customer() => AppTheme(
    lightTheme: MaterialTheme.light(
      bodyFont: 'Lato',
      displayFont: 'Montserrat',
    ),
    darkTheme: MaterialTheme.dark(
      bodyFont: 'Lato',
      displayFont: 'Montserrat',
    ),
  );

  factory AppTheme.deliveryPartner() => AppTheme(
    lightTheme: MaterialTheme.light(
      bodyFont: 'Roboto',
      displayFont: 'Poppins',
    ),
    darkTheme: MaterialTheme.dark(
      bodyFont: 'Roboto',
      displayFont: 'Poppins',
    ),
  );

  final MaterialTheme lightTheme;
  final MaterialTheme darkTheme;
}
