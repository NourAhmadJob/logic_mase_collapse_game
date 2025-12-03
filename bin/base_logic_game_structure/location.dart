class Location {
  final int row;
  final int column;

  Location(this.row, this.column);

  @override
  String toString() => '($row, $column)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Location &&
        other.row == row &&
        other.column == column;
  }

  @override
  int get hashCode => row.hashCode ^ column.hashCode;
}