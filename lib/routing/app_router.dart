import 'package:go_router/go_router.dart';
import 'package:iam_relawan/detail_bencana/widgets/detail_bencana_screen.dart';
import 'package:iam_relawan/domain/models/bencana_list.dart';
import 'package:iam_relawan/ui/bencana/widgets/daftar_bencana_screen.dart';
import 'package:iam_relawan/ui/bencana/widgets/form_bencana_screen.dart';
import 'package:iam_relawan/ui/core/ui/splash_screen.dart';

final router = GoRouter(
  initialLocation: '/splash-screen',
  debugLogDiagnostics: true,
  routes: [
    GoRoute(
      name: 'home',
      path: '/',
      builder: (context, state) => DaftarBencanaScreen(),
      routes: [
        GoRoute(
          name: 'detail',
          path: 'detail/:id',
          builder: (context, state) => 
          DetailBencanaScreen(id: state.pathParameters["id"] ?? ""),
        ),
        GoRoute(
          name: 'tambah',
          path: 'form',
          builder: (context, state) => FormBencanaScreen(),
        ),
        GoRoute(
          name: 'edit',
          path: 'edit',
          builder: (context, state) =>
          EditBencanaScreen(bencana: state.extra as BencanaList),
        ),
      ],
    ),
    GoRoute(
      name: 'splash',
      path: '/splash-screen',
      builder: (context, state) => SplashScreen(),
    ),
  ],
);