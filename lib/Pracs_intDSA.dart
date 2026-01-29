int pracsSecondMax(List<int> arrayPass) {

  if (arrayPass.length < 2) {
    throw Exception("Array should contain 2 distince elements");
  }

  int firstMax = arrayPass[0];
  int secondMax = arrayPass[1];

  if (secondMax > firstMax) {
    int temp = firstMax;
    firstMax = secondMax;
    secondMax = temp;
  }

  for (var i = 2; i < arrayPass.length; i++) {
    if (arrayPass[i] > firstMax) {
      secondMax = firstMax;
      firstMax = arrayPass[i];
    } else if (arrayPass[i] > secondMax) {
      secondMax = arrayPass[i];
    }
  }
  return secondMax;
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

int pracsMaxSubArray(List<int> maxSubArray) {

  if (maxSubArray.isEmpty) {
    throw ArgumentError("List is empty");
  }

  int maxEndingHere = maxSubArray[0];
  int maxSoFar = maxSubArray[0];

  for (var i = 1; i < maxSubArray.length; i++) {
    if (maxEndingHere < 0) {
      maxEndingHere = maxSubArray[i];
    } else {
      maxEndingHere = maxEndingHere + maxSubArray[i];
    }

    if (maxEndingHere > maxSoFar) {
      maxSoFar = maxEndingHere;
    }
  }
  return maxSoFar;
}

bool isPalindrome(int number) {
  
  if (number < 0 || (number % 10 == 0 && number != 0)) {
    return false;
  }

  int reversed = 0;
  while (number > reversed) {
    int digit = number % 10;
    reversed = reversed * 10 + digit;
    number ~/= 10;
  }

  print("the reve numm ${reversed ~/ 10}");

  return number == reversed || number == reversed ~/ 10;
}

bool isPalindromeString(String str) {
  int left = 0;
  int right = str.length - 1;

  while (left < right) {
    // Skip non-alphanumeric characters from the left
    while (left < right && !isAlphanumeric(str[left])) {
      left++;
    }

    // Skip non-alphanumeric characters from the right
    while (left < right && !isAlphanumeric(str[right])) {
      right--;
    }

    if (str[left].toLowerCase() != str[right].toLowerCase()) {
      return false;
    }
    left++;
    right--;
  }
  return true;
}

bool isAlphanumeric(String char) {
  return RegExp(r'[a-zA-Z0-9]').hasMatch(char);
}

//=====>>>
List<int> twoSum(List<int> nums, int target) {
  final Map<int, int> numIndices = {};
  for (int i = 0; i < nums.length; i++) {
    int complement = target - nums[i];
    if (numIndices.containsKey(complement)) {
      return [numIndices[complement]!, i];
    }
    numIndices[nums[i]] = i;
  }
  return [];
}

//====>>>
int findLargest(List<int> arr) {
  if (arr.isEmpty) {
    throw ArgumentError("Array cannot be empty");
  }
  int max = arr[0];
  for (int i = 1; i < arr.length; i++) {
    if (arr[i] > max) {
      max = arr[i];
    }
  }
  return max;
}

//======>>>
int mostFrequentNumber(List<int> arr) {

  if (arr.isEmpty) {
    throw ArgumentError("Array cannot be empty");
  }

  Map<int, int> frequencyMap = {};

  // Step 1: Count frequency
  for (int num in arr) {
    frequencyMap[num] = (frequencyMap[num] ?? 0) + 1;
  }

  // Step 2: Find max frequency
  int maxCount = 0;
  int result = arr[0];

  frequencyMap.forEach((key, value) {
    if (value > maxCount) {
      maxCount = value;
      result = key;
    }
  });

  return result;
}


void main() {
  var palindromeString = isPalindromeString("A man, a plan, a canal, Panama");
  var result = pracsSecondMax([1, 7, 8, 5, 9]);
  var maxSubArray = pracsMaxSubArray([-2, 1, -3, 4, -1, 2, 1, -5, 4]);
  print("the result is ${result} ${maxSubArray} ${palindromeString}");
}
