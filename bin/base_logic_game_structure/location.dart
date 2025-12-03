class Location {
  final int row;
  final int column;

  Location(this.row, this.column);

  @override
  String toString() => '($row, $column)';
}