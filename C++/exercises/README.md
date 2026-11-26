# Programming Exercises

1. **调试 Pearson 相关系数代码**`pearson_problem.cpp` 能编译，但运行时有单元测试断言失败。你要读代码，找出并修复 **7 个逻辑错误**。这题要求提交 `git diff` 的输出。
2. **分析现有代码的复杂度**阅读 `numeric.hpp` 里的函数实现，解释 `mad()` 的**最坏情况时间和空间复杂度**，以及 `median()` 的**平均情况时间复杂度**。这题要根据文件里的具体实现说明理由。
3. **写程序找第四常出现的整数**
   程序从命令行接收一串整数，统计每个不同整数出现了几次。按**出现次数从多到少**排序，次数相同就按**整数值从小到大**排，输出第四个。题目示例里，`2` 和 `5` 各出现 4 次，`3` 出现 3 次，`1` 和 `4` 各出现 2 次，所以排序开头是 `2, 5, 3, 1, 4`，输出 `1`。

## Debugging Problem

The code in `pearson_problem.cpp` compiles successfully with

    g++ -o pearson pearson_problem.cpp

However, the unit tests fail during runtime:

    ./pearson

    Assertion failed: (std::abs(numeric::correlation(x, n, z, n)) - (-1.0)
    < tolerance), function main, file pearson_problem.cpp, line 106.

Find and correct 7 logical errors in `pearson_problem.cpp`.

Submit the output of `git diff`.

## Code Comprehension

Review the code in `numeric.hpp` and explain your answers to the following
questions:

1. What is the worse-case time and space complexities of the following function?

   ```c++
   template <typename T> inline double mad(T* xs, size_t n)
   ```
2. What is the average-case time complexity of the following function?

   ```c++
   template <typename T> inline double median(T* xs, size_t n)
   ```

## Problem Solving

Write a program that finds the fourth most frequent value
in an integer array. In the case of ties in frequency among multiple values,
return the smallest of such values.

For example, given the values (as command-line argument inputs)

    4 4 1 2 2 2 2 3 3 3 5 5 5 6 1 5 9

the program should print

    1

array s;

map m; //init

for(int i = 0; i < n; i++) {

	if m[s[i]] exist: m[s[i]]++;

	else m[s[i]] = 1;

}

rank(m); // 排序算法

return 4th;
