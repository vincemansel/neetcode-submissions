class MedianFinder {

    var maxHeap = Heap<Int>()
    var minHeap = Heap<Int>()

    func addNum(_ num: Int) {
        if let maxNum = maxHeap.max, num <= maxNum {
            maxHeap.insert(num)
        }
        else if let minNum = minHeap.min, num >= minNum {
            minHeap.insert(num)
        }
        else {
            maxHeap.insert(num)
        }

        if maxHeap.count > minHeap.count + 1 {
            minHeap.insert(maxHeap.popMax()!)
        }
        else if minHeap.count > maxHeap.count {
            maxHeap.insert(minHeap.popMin()!)
        }
    }

    func findMedian() -> Double {
        if maxHeap.count == minHeap.count {
            return (Double(maxHeap.max!) + Double(minHeap.min!))/2.0
        }
        else {
            return Double(maxHeap.max!)
        }
    }
}
