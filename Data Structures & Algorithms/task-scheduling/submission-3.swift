class Solution {
    func leastInterval(_ tasks: [Character], _ n: Int) -> Int {
        var freq = [Character: Int]()
        for task in tasks {
            freq[task, default: 0] += 1
        }

        var heap: Heap<Int> = Heap(Array(freq.values))
        var deque = Deque<[Int]>() // task, cycle
        var timer = 0

        while !heap.isEmpty || !deque.isEmpty {
            timer += 1

            if heap.isEmpty {
                timer = deque.first![1]
            }
            else {
                if let taskCount = heap.popMax(), taskCount > 1 {
                    deque.append([taskCount-1, timer+n])
                }
            }

            if let front = deque.first, front[1] == timer {
                heap.insert(deque.removeFirst()[0])
            }
        }

        return timer
    }
}
