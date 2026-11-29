class Solution {
    func leastInterval(_ tasks: [Character], _ n: Int) -> Int {
        var heap = Heap<Int>()
        var deque = Deque<[Int]>()
        var freq = [Character:Int]()

        for task in tasks {
            freq[task, default: 0] += 1
        }

        for (_, cnt) in freq {
            heap.insert(cnt)
        }

        var timer = 0
        while !heap.isEmpty || !deque.isEmpty {
            timer += 1
            if let taskCount = heap.popMax(), taskCount > 1 {
                deque.append([taskCount-1,timer+n])
            }
            if let front = deque.first, front[1] == timer {
                heap.insert(deque.removeFirst()[0])
            }
        }

        return timer
    }
}
