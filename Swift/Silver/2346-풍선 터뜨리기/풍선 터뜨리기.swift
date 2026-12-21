let maxLength = 1000
let count = Int(readLine()!)!

struct Deque {
    var elements: [(index: Int, val: Int)]
    var maxLength: Int

    init(maxLength: Int) {
        self.maxLength = maxLength
        self.elements = []
    }

    var length: Int {
        elements.count
    }
    
    mutating func pushLeft(_ value: (index: Int, val: Int)) {
        elements.insert(value, at: 0)
    }

    mutating func pushRight(_ value: (index: Int, val: Int)) {
        elements.append(value)
    }

    func peekLeft() -> (index: Int, val: Int) {
        elements[0]
    }

    mutating func popLeft() {
        elements.remove(at: 0)
    }

    mutating func popRight() {
        elements.removeLast()
    }

    func isEmpty() -> Bool {
        length == 0
    }

    // 단방향으로만 회전시킨다 - 비효율적인가?
    mutating func rotate(_ count: Int) {
        if length == 0 { return }

        let step = count > 0 ? count - 1 : count
        var n = ((step % length) + length) % length // n >= 0 보장

        while n > 0 {
            let left = peekLeft()
            popLeft()
            pushRight(left)
            n -= 1
        }
    }
}

var dq = Deque(maxLength: count)
var input = readLine()!.split(separator: " ").map{ Int($0)! }

for i in (0..<count) {
    let balloon = (index: i, val: input[i])
    dq.pushRight(balloon)
}

var result: [String] = []

while !dq.isEmpty() {
    let left = dq.peekLeft()
    result.append(String(left.index + 1))

    dq.popLeft()
    dq.rotate(left.val) // count will never be 0
}

print(result.joined(separator: " "))