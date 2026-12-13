class PageIndexController {
  PageIndexController._internal();
  static final PageIndexController _instance = PageIndexController._internal();
  factory PageIndexController() {
    return _instance;
  }
  int pageindex = 0;

  void toggle_page(int page) {
    pageindex = page;
  }
}
