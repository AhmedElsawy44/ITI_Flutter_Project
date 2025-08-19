// Project: iti_flutter_projec

// ==============================
// Flutter & Dart packages
// ==============================
export 'package:flutter/material.dart';
export 'package:flutter/services.dart';
export 'package:flutter_bloc/flutter_bloc.dart';
export 'package:fluttertoast/fluttertoast.dart';
export 'package:cloud_firestore/cloud_firestore.dart';

// ==============================
// Firebase packages
// ==============================
export 'package:firebase_core/firebase_core.dart';
export 'package:firebase_auth/firebase_auth.dart';
export 'package:google_sign_in/google_sign_in.dart';
export 'package:iti_flutter_projec/firebase_options.dart';

// ==============================
// Core - Constants
// ==============================
export 'package:iti_flutter_projec/core/constants/app_strings.dart';
export 'package:iti_flutter_projec/core/constants/app_colors.dart';

// ==============================
// Core - Utils & Routes
// ==============================
export 'package:iti_flutter_projec/core/utils/app_theme.dart';
export 'package:iti_flutter_projec/core/routes/app_routes.dart';

// ==============================
// Shared Widgets
// ==============================
export 'package:iti_flutter_projec/widgets/custom_button.dart';
export 'package:iti_flutter_projec/widgets/custom_text_field.dart';
export 'package:iti_flutter_projec/widgets/custom_password_field.dart';
export 'package:iti_flutter_projec/widgets/loading_indicator.dart';
export 'package:iti_flutter_projec/widgets/custom_button_navbar.dart';
export 'package:iti_flutter_projec/widgets/show_snack_bar.dart';

// ==============================
// Features - Login
// ==============================
export 'package:iti_flutter_projec/features/login/pages/login_page.dart';
export 'package:iti_flutter_projec/features/login/bloc/login_bloc.dart';
export 'package:iti_flutter_projec/features/login/bloc/login_event.dart';
export 'package:iti_flutter_projec/features/login/bloc/login_state.dart';

// ==============================
// Features - Signup
// ==============================
export 'package:iti_flutter_projec/features/signup/pages/signup_page.dart';
export 'package:iti_flutter_projec/features/signup/bloc/register_bloc.dart';
export 'package:iti_flutter_projec/features/signup/bloc/register_event.dart';
export 'package:iti_flutter_projec/features/signup/bloc/register_state.dart';

// ==============================
// Features - Profile
// ==============================
export 'package:iti_flutter_projec/features/profile/pages/profile_page.dart';

// ==============================
// Features - Home
// ==============================
export 'package:iti_flutter_projec/features/home/main_home.dart';
export 'package:iti_flutter_projec/features/home/pages/home_page.dart';
export 'package:iti_flutter_projec/features/home/pages/notifications.dart';
export 'package:iti_flutter_projec/features/home/pages/places_card.dart';
export 'package:iti_flutter_projec/features/home/widgets/home_app_bar.dart';
export 'package:iti_flutter_projec/features/home/widgets/horizontal_places_list.dart';
export 'package:iti_flutter_projec/features/home/widgets/places_grid.dart';
export 'package:iti_flutter_projec/features/home/widgets/popular_places_title.dart';
export 'package:iti_flutter_projec/features/home/widgets/search_bar_section.dart';

// ==============================
// Features - Places
// ==============================
export 'package:iti_flutter_projec/features/places/pages/places_list_screan.dart';
export 'package:iti_flutter_projec/features/places/hotel_details_page.dart';
export 'package:iti_flutter_projec/features/places/place_image.dart';
export 'package:iti_flutter_projec/features/places/model/model.dart';
export 'package:iti_flutter_projec/features/places/model/repository.dart';
export 'package:iti_flutter_projec/features/places/bloc/place_bloc.dart';
export 'package:iti_flutter_projec/features/places/bloc/place_event.dart';
export 'package:iti_flutter_projec/features/places/bloc/place_state.dart';

// ==============================
// State Management
// ==============================
export 'package:provider/provider.dart';
