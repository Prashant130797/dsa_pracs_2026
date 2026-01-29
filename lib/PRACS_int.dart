import 'dart:isolate';

class PracsInt {
  static final PracsInt instance = PracsInt._init();
  PracsInt._init();

  Future<List<Map<String, dynamic>>> getDataList(
    Map<String, dynamic> json,
  ) async {
    List<Map<String, dynamic>> data = [];
    if (json["name"] == "Prashant") {
      await Future.delayed(Duration(seconds: 5), () {
        data = [
          {'Name': 'Prashant', 'Surname': 'Sanadi'},
        ];
      });
      return data;
    }
    return [];
  }

  sendPort(Map<String, dynamic> json) async {
    SendPort sport = json["sendport"];
    List<Map<String, dynamic>> sendData = [
      await Future.delayed(Duration(seconds: 2), () {
        return {"name": "dhaval", "age": 45};
      }),
    ];
    sport.send(sendData);
  }

  static receiveData() async {
    ReceivePort rcport = ReceivePort();
    await Isolate.spawn(instance.sendPort, {"sendport": rcport.sendPort});
    rcport.listen((message) {
      print("the data is ${message}");
    });
  }
}

class DsaTypeQuestions {
  static final DsaTypeQuestions instance = DsaTypeQuestions.init();
  DsaTypeQuestions.init();

  String reverseString(String normalString) {
    var reverseString = "";
    for (var i = normalString.length - 1; i >= 0; i--) {
      reverseString = reverseString + normalString[i];
    }
    return reverseString;
  }

  int fibonacci(int passNum) {
    int a = 0;
    int b = 1;
    for (var i = 2; i < passNum; i++) {
      int temp = a + b;
      a = b;
      b = temp;
    }
    return b;
  }

  bool isPalindromeTwoPointer(String passName) {
    int left = 0;
    int right = passName.length - 1;
    while (left < right) {
      if (passName[left] != passName[right]) {
        print("the passName is ${passName[left]} ${passName[right]}");
        return false;
      }
      left++;
      right--;
    }
    return true;
  }

  bool isPalindromeInbuild(String passName) {
    var reveString = passName.split('').reversed.join();
    print("the reversed String is ${reveString}");
    if (reveString != passName) return false;
    return true;
  }

  bool isPrimeNumber(int passNum) {
    if (passNum <= 1) {
      return false;
    }
    for (var i = 2; i * i <= passNum; i++) {
      if (passNum % i == 0) return false;
    }
    return true;
  }

  int factorial(int passNum) {
    int factNumber = 1;
    for (var i = 1; i <= passNum; i++) {
      factNumber = factNumber * i;
    }
    return factNumber;
  }

  List<int> commonListComponents(List<int> firstList, List<int> secondList) {
    List<int> resultedList = [];
    for (var i in firstList) {
      if (secondList.contains(i) && !resultedList.contains(i)) {
        resultedList.add(i);
      }
    }
    return resultedList;
  }

  int sumofDigit(int passNum) {
    int sum = 0;
    while (passNum > 0) {
      sum = sum + passNum % 10;
      passNum ~/= 10;
    }
    return sum;
  }

  printallFunction() {
    print("Normal print print 1");
    Future.sync(() async {
      
      print("Inside the future sync");
    });
    Future.microtask(() {
      print("Inside the future microtask");
    });
    Future(() {
      print("Inside the future");
    });
    print("Normal print print 2");
  }
}

void main() {
  DsaTypeQuestions.instance.reverseString('Prashant');
  DsaTypeQuestions.instance.printallFunction();
}
