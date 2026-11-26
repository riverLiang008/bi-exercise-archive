#include <algorithm>
#include <charconv>
#include <cstddef>
#include <iostream>
#include <map>
#include <optional>
#include <string_view>
#include <utility>
#include <vector>

std::optional<int> fourth_most_frequent(const std::vector<int>& values) {
    std::map<int, std::size_t> counts;
    for (int value : values) {
        ++counts[value];
    }
    if (counts.size() < 4) {
        return std::nullopt;
    }

    using Entry = std::pair<int, std::size_t>;
    std::vector<Entry> ranked(counts.begin(), counts.end());
    std::sort(ranked.begin(), ranked.end(), [](const Entry& a, const Entry& b) {
        if (a.second != b.second) {
            return a.second > b.second;
        }
        return a.first < b.first;
    });
    return ranked[3].first;
}

int run_tests() {
    if (fourth_most_frequent({4, 4, 1, 2, 2, 2, 2, 3, 3, 3, 5, 5, 5, 6, 1, 5, 9}) != 1) {
        std::cerr << "FAIL: exercise example with a tie at fourth place.\n";
        return 1;
    }
    if (fourth_most_frequent({8, 8, 8, 8, 6, 6, 6, 3, 3, -4}) != -4) {
        std::cerr << "FAIL: distinct frequencies with a negative fourth value.\n";
        return 1;
    }
    std::cout << "2 tests passed.\n";
    return 0;
}

int main(int argc, char* argv[]) {
    if (argc == 1 || (argc == 2 && std::string_view(argv[1]) == "--self-test")) {
        return run_tests();
    }

    std::vector<int> values;
    for (int i = 1; i < argc; ++i) {
        std::string_view arg = argv[i];
        if (arg.size() > 1 && arg.front() == '+' && arg[1] >= '0' && arg[1] <= '9') {
            arg.remove_prefix(1);
        }
        int value = 0;
        const auto end = arg.data() + arg.size();
        const auto [parsed, error] = std::from_chars(arg.data(), end, value);
        if (error != std::errc{} || parsed != end) {
            std::cerr << "Invalid integer: " << argv[i] << '\n';
            return 1;
        }
        values.push_back(value);
    }
    const auto result = fourth_most_frequent(values);
    if (!result) {
        std::cerr << "Expected at least four distinct integers.\n";
        return 1;
    }
    std::cout << *result << '\n';
    return 0;
}
