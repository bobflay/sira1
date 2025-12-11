import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sira/presentation/screens/auth/login_screen.dart';
import 'package:sira/presentation/screens/home/home_screen.dart';
import 'package:sira/presentation/screens/clients/clients_list_screen.dart';
import 'package:sira/presentation/screens/clients/client_detail_screen.dart';
import 'package:sira/presentation/screens/clients/client_form_screen.dart';
import 'package:sira/presentation/screens/routing/route_screen.dart';
import 'package:sira/presentation/screens/routing/route_map_screen.dart';
import 'package:sira/presentation/screens/visits/visit_form_screen.dart';
import 'package:sira/presentation/screens/visits/visits_list_screen.dart';
import 'package:sira/presentation/screens/alerts/alerts_list_screen.dart';
import 'package:sira/presentation/screens/alerts/alert_form_screen.dart';
import 'package:sira/presentation/screens/orders/orders_list_screen.dart';
import 'package:sira/presentation/screens/orders/order_form_screen.dart';
import 'package:sira/presentation/screens/profile/profile_screen.dart';

class AppRouter {
  static const String login = '/login';
  static const String home = '/';
  static const String clients = '/clients';
  static const String clientDetail = '/clients/:id';
  static const String clientForm = '/clients/form';
  static const String route = '/route';
  static const String routeMap = '/route/map';
  static const String visits = '/visits';
  static const String visitForm = '/visits/form';
  static const String alerts = '/alerts';
  static const String alertForm = '/alerts/form';
  static const String orders = '/orders';
  static const String orderForm = '/orders/form';
  static const String profile = '/profile';

  static GoRouter router({required bool isAuthenticated}) {
    return GoRouter(
      initialLocation: isAuthenticated ? home : login,
      redirect: (BuildContext context, GoRouterState state) {
        final isLoginRoute = state.matchedLocation == login;

        if (!isAuthenticated && !isLoginRoute) {
          return login;
        }

        if (isAuthenticated && isLoginRoute) {
          return home;
        }

        return null;
      },
      routes: [
        GoRoute(
          path: login,
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: home,
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: clients,
          builder: (context, state) => const ClientsListScreen(),
        ),
        GoRoute(
          path: clientDetail,
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return ClientDetailScreen(clientId: id);
          },
        ),
        GoRoute(
          path: clientForm,
          builder: (context, state) {
            final clientId = state.uri.queryParameters['id'];
            return ClientFormScreen(clientId: clientId);
          },
        ),
        GoRoute(
          path: route,
          builder: (context, state) => const RouteScreen(),
        ),
        GoRoute(
          path: routeMap,
          builder: (context, state) => const RouteMapScreen(),
        ),
        GoRoute(
          path: visits,
          builder: (context, state) => const VisitsListScreen(),
        ),
        GoRoute(
          path: visitForm,
          builder: (context, state) {
            final clientId = state.uri.queryParameters['clientId']!;
            final routeItemId = state.uri.queryParameters['routeItemId'];
            return VisitFormScreen(
              clientId: clientId,
              routeItemId: routeItemId,
            );
          },
        ),
        GoRoute(
          path: alerts,
          builder: (context, state) => const AlertsListScreen(),
        ),
        GoRoute(
          path: alertForm,
          builder: (context, state) {
            final clientId = state.uri.queryParameters['clientId'];
            final visitId = state.uri.queryParameters['visitId'];
            return AlertFormScreen(
              clientId: clientId,
              visitId: visitId,
            );
          },
        ),
        GoRoute(
          path: orders,
          builder: (context, state) => const OrdersListScreen(),
        ),
        GoRoute(
          path: orderForm,
          builder: (context, state) {
            final clientId = state.uri.queryParameters['clientId'];
            final visitId = state.uri.queryParameters['visitId'];
            final orderId = state.uri.queryParameters['orderId'];
            return OrderFormScreen(
              clientId: clientId,
              visitId: visitId,
              orderId: orderId,
            );
          },
        ),
        GoRoute(
          path: profile,
          builder: (context, state) => const ProfileScreen(),
        ),
      ],
    );
  }
}
