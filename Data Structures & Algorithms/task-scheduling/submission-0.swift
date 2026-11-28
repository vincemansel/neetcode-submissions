
class Solution {
    func leastInterval(_ tasks: [Character], _ n: Int) -> Int {
        var heap = Heap<Int>()
        var taskMap = [Character:Int]()
        var deque = Deque<(Int,Int)>()
    
        for task in tasks {
            taskMap[task, default: 0] += 1
        }

        for (task, cnt) in taskMap {
            heap.insert(cnt)
        }

        var timer = 0
        while heap.count > 0 || deque.count > 0 {
            
            if let count = heap.popMax() {
                if count > 1 {
                    deque.append((count-1, timer + n))
                }
            }

            if let (_, timeStamp) = deque.first, timeStamp <= timer {
                heap.insert(deque.removeFirst().0)
            }

            timer += 1
        }

        return timer
    }
}
