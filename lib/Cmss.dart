class Cmss {
  static final Cmss instance = Cmss._init();
  Cmss._init();

  int SumofDigit(int passNum) {
    int sum = 0;
    while (passNum > 0) {
      sum = sum + passNum % 10;
      passNum ~/= 10;
    }
    return sum;
  }

  findLargestandSecondLargest(List<int> passList) {
    int largest = -1;
    int secondLargest = -1;
    for (var num in passList) {
      if (num > largest) {
        secondLargest = largest;
        largest = num;
      } else if (num > secondLargest && num != largest) {
        secondLargest = num;
      }
    }
    return [largest, secondLargest];
  }

  findLastFourWordLength(String strpass) {
    int count = 0;
    bool breakLoop = false;
    for (var i = strpass.length - 1; i >= 0; i--) {
      if (strpass[i] != ' ') {
        breakLoop = true;
        print("the breakloop is ${breakLoop} ${strpass[i]}");
        count++;
      } else if (breakLoop) {
        break;
      }
    }
    print("the lengh of string is ${count}");
  }

  List<int> twoSum(List<int> nums, int target) {
    Map<int, int> map = {};

    for (int i = 0; i < nums.length; i++) {
      int diff = target - nums[i];
      print("the diff is ${diff}");
      if (map.containsKey(diff)) {
        print("the map[diff] is ${map[diff]!} ${i} ");
        return [map[diff]!, i];
      }
      map[nums[i]] = i;
    }
    return [];
  }

  List<int> bubbleSort(List<int> arr) {
    int n = arr.length;
    for (int i = 0; i < n - 1; i++) {
      for (int j = 0; j < n - i - 1; j++) {
        print("the array j is ${arr[j]}");
        if (arr[j] > arr[j + 1]) {
          // swap
          int temp = arr[j];
          arr[j] = arr[j + 1];
          arr[j + 1] = temp;
        }
      }
    }
    return arr;
  }

  int findSecondLargest(List<int> arr) {
    if (arr.length < 2) {
      throw ArgumentError("Array must contain at least two distinct elements");
    }

    int firstMax = arr[0];
    int secondMax = arr[1];

    if (secondMax > firstMax) {
      int temp = firstMax;
      firstMax = secondMax;
      secondMax = temp;
    }

    for (int i = 2; i < arr.length; i++) {
      if (arr[i] > firstMax) {
        secondMax = firstMax;
        firstMax = arr[i];
      } else if (arr[i] > secondMax) {
        secondMax = arr[i];
      }
    }

    return secondMax;
  }

  // int pracsSecondMax(List<int> arrayPass){
  //   if(arrayPass.length < 2){
  //     throw Exception("Array should contain 2 distince elements");
  //   }
  //   int firstMax = arrayPass[0];
  //   int secondMax = arrayPass[1];
  //   return 1;
  // }
}

void main() {
  List<int> arr = [10, 5, 8, 20, 9, 15];
  int secondLargest = Cmss.instance.findSecondLargest(arr);
  print("The second largest number is: $secondLargest");
  // Cmss.instance.findLastFourWordLength(' I AM Moon ');
  // var char = Cmss.instance.twoSum([2, 7, 9, 1], 9);
  // var bubSorts = Cmss.instance.bubbleSort([3, 8, 9, 6]);
  // print("the char is $bubSorts");

  // var result = Cmss.instance.SumofDigit(125);
  // var resultlargesecondlarge = Cmss.instance.findLargestandSecondLargest([
  //   4,
  //   7,
  //   8,
  //   10,
  //   88,
  //   78,
  //   1,
  // ]);
  // print("the result is ${result} ${resultlargesecondlarge}");
}
