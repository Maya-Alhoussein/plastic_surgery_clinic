class MenuItem {
  final String title;
  final String routeName;

  MenuItem(this.title, this.routeName);
}

List<MenuItem> menuItems = [
  MenuItem('Tab 1', '/screen1'),
  MenuItem('Tab 2', '/screen2'),
  MenuItem('Tab 3', '/screen3'),
];