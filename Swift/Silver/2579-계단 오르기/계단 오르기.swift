let stairCount = Int(readLine()!)!

var step: [Int] = []
var dp: [[Int]] = Array(repeating: Array(repeating: 0, count: 2), count: stairCount)

for _ in (0..<stairCount) {
    step.append(Int(readLine()!)!)
}

let last = stairCount - 1
var maxScore = step[last]

// init
dp[0][0] = step[last] // last index
dp[0][1] = step[last] // last index

if (stairCount > 1) {
    dp[1][0] = step[last - 1] + dp[0][0] 
    dp[1][1] = 0

    maxScore = max(dp[1][0], dp[1][1])
}

if (stairCount > 2) {
    for i in (2..<stairCount) {
        let idx = stairCount - i - 1

        dp[i][0] = step[idx] + dp[i - 1][1]
        dp[i][1] = step[idx] + max(dp[i - 2][0], dp[i - 2][1])
    }
}

var answer = max(dp[last][0], dp[last][1])
if stairCount > 1 {
    answer = max(answer, dp[last - 1][0], dp[last - 1][1])
}
print(answer)