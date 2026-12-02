void main() {
  String text = "abc";

  stringTransformation(text, 'U');
  stringTransformation(text, 'L');
  stringTransformation(text, 'R');
  stringTransformation(text, 'D');
}

void stringTransformation(String text, String mode) {
  String result;
  switch (mode) {
    case 'U':
      result = text.toUpperCase();
      break;
    case 'L':
      result = text.toLowerCase();
      break;
    case 'R':
      result = text.split('').reversed.join('');
      break;
    case 'D':
      result = text.split('').map((c) => c + c).join('');
      break;
    default:
      result = text;
  }
  print(result);
}
