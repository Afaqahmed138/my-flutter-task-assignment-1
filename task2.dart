import 'dart:io';

void main()
{
  stdout.write("Enter your name: ");
  String? name = stdin.readLineSync();

  stdout.write("Enter your age: ");
  int age = int.parse(stdin.readLineSync()!);

  if (age < 18)
  {
    print("Sorry $name, you are not eligible to register.");
    return;
  }

  stdout.write("How many numbers do you want to enter? ");
  int n = int.parse(stdin.readLineSync()!);
  List<int> numbers = [];

  for (int i = 0; i < n; i++)
  {
    stdout.write("Enter number ${i + 1}: ");
    numbers.add(int.parse(stdin.readLineSync()!));
  }

  int sumeven = 0;
  int sumodd = 0;
  int largest = numbers[0];
  int smallest = numbers[0];

  for (int num in numbers)
  {
    if (num % 2 == 0)
      sumeven += num;
    else
      sumodd += num;

    if (num > largest) largest = num;
    if (num < smallest) smallest = num;
  }

  print("\nResults:");
  print("Sum of even numbers: $sumeven");
  print("Sum of odd numbers: $sumodd");
  print("Largest number: $largest");
  print("Smallest number: $smallest");
}
