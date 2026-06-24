import 'package:bloc/bloc.dart';

part 'help_and_feed_back_state.dart';

class HelpAndFeedBackCubit extends Cubit<HelpAndFeedBackState> {
  HelpAndFeedBackCubit() : super(HelpAndFeedBackState(faq: true));

  final faqs = [
    DataModel(
      title: "What is the Ez ElArab app?",
      body:
          "Ez ElArab is a one-stop platform connecting Egyptians in the U.S. to trusted services (restaurants, lawyers, doctors, etc.) with search,",
    ),
    DataModel(
      title: "How do I find a specific service?",
      body:
          "Ez ElArab is a one-stop platform connecting Egyptians in the U.S. to trusted services (restaurants, lawyers, doctors, etc.) with search,",
    ),
    DataModel(
      title: "How can I verify service providers?",
      body:
          "Ez ElArab is a one-stop platform connecting Egyptians in the U.S. to trusted services (restaurants, lawyers, doctors, etc.) with search,",
    ),
    DataModel(
      title: "How do I book/contact a service provider?",
      body:
          "Ez ElArab is a one-stop platform connecting Egyptians in the U.S. to trusted services (restaurants, lawyers, doctors, etc.) with search,",
    ),
    DataModel(
      title: "How do I register my business?",
      body:
          "Ez ElArab is a one-stop platform connecting Egyptians in the U.S. to trusted services (restaurants, lawyers, doctors, etc.) with search,",
    ),
    DataModel(
      title: "Is there a registration fee?",
      body:
          "Ez ElArab is a one-stop platform connecting Egyptians in the U.S. to trusted services (restaurants, lawyers, doctors, etc.) with search,",
    ),
  ];
  
  
  final contacts = [
    DataModel(
      title: "whats_app",
      body: "+1 (929) 701-7159",
      image: "assets/svg/whatsapp.svg",
    ),
    DataModel(
      title: "customer_service",
      body: "(+1 (929) 701-7159",
      image: "assets/svg/wechat.svg",
    ),
    DataModel(
      title: "wbsite",
      body:
          "https://ezzalarabs.com/lander",
      image: "assets/svg/firefox.svg",
    ),
    DataModel(
      title: "face_book",
      body:
          "https://www.facebook.com/profile.php?id=61579183193031",
      image: "assets/svg/facebook.svg",
    ),
    DataModel(
      title: "insta",
      body:
          "https://www.instagram.com/ezzalarab.app/?utm_source=ig_web_button_share_sheet",
      image:"assets/svg/insta.svg",
    ),
  ];

  void setFaqsOrContactUs(bool value) {
    emit(HelpAndFeedBackState(faq: value));
  }
}

class DataModel {
  final String title;
  final String body;
  String? image;

  DataModel({required this.title, required this.body, this.image});
}
