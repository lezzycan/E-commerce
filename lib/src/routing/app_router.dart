import 'package:ecommerce_app/src/features/account/account_screen.dart';
import 'package:ecommerce_app/src/features/checkout/checkout_screen.dart';
import 'package:ecommerce_app/src/features/leave_review_page/leave_review_screen.dart';
import 'package:ecommerce_app/src/features/not_found/not_found_screen.dart';
import 'package:ecommerce_app/src/features/orders_list/orders_list_screen.dart';
import 'package:ecommerce_app/src/features/product_page/product_screen.dart';
import 'package:ecommerce_app/src/features/products_list/products_list_screen.dart';
import 'package:ecommerce_app/src/features/shopping_cart/shopping_cart_screen.dart';
import 'package:ecommerce_app/src/features/sign_in/email_password_sign_in_screen.dart';
import 'package:ecommerce_app/src/features/sign_in/email_password_sign_in_state.dart';
import 'package:ecommerce_app/src/models/review.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

enum AppRoute {
  home,
  product,
  shoppingCart,
  ordersList,
  account,
  signIn,
  leaveReview,
  checkout
}

final goRouter = GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: false,
    routes: [
      GoRoute(
        path: '/',
        name: AppRoute.home.name,
        builder: (context, state) => const ProductsListScreen(),
        routes: [
          GoRoute(
              path: 'product/:id',
              name: AppRoute.product.name,
              builder: (context, state) => ProductScreen(
                    // * Extract the product ID from the path parameter
                    // * and pass it to the ProductScreen
                    productId: state.pathParameters['id']!,
                  ),
              routes: [
                GoRoute(
                    path: 'review',
                    name: AppRoute.leaveReview.name,
                    pageBuilder: (context, state) {
                      return MaterialPage(
                        fullscreenDialog: true,
                        child: LeaveReviewScreen(
                          productId: state.pathParameters['id']!,
                          // * Extract the Review object from the extra parameter
                          // * and pass it to the LeaveReviewScreen
                        ),
                      );
                    })
              ]),
          GoRoute(
              path: 'cart',
              name: AppRoute.shoppingCart.name,
              pageBuilder: (context, state) => MaterialPage(
                    fullscreenDialog: true,
                    child: const ShoppingCartScreen(),
                  ),
              routes: [
                GoRoute(
                  path: 'checkout',
                  name: AppRoute.checkout.name,
                  pageBuilder: (context, state) => MaterialPage(
                    fullscreenDialog: true,
                    child: const CheckoutScreen(),
                  ),
                ),
              ]),
          GoRoute(
            path: 'orders',
            name: AppRoute.ordersList.name,
            pageBuilder: (context, state) => MaterialPage(
              fullscreenDialog: true,
              child: const OrdersListScreen(),
            ),
          ),
          GoRoute(
            path: 'account',
            name: AppRoute.account.name,
            pageBuilder: (context, state) => MaterialPage(
              fullscreenDialog: true,
              child: const AccountScreen(),
            ),
          ),
        ],
      ),
      GoRoute(
        path: '/sign-in',
        pageBuilder: (context, state) => MaterialPage(
          name: AppRoute.signIn.name,
          fullscreenDialog: true,
          child: const EmailPasswordSignInScreen(
            formType: EmailPasswordSignInFormType.signIn,
          ),
        ),
      ),
    ],
    errorBuilder: (context, state) => NotFoundScreen());
