class Solution {
    func findKthLargest(_ nums: [Int], _ k: Int) -> Int {
        var heap = Heap<Int>()

        for num in nums {
            heap.insert(num)

            if heap.count > k {
                heap.popMin()
            }
        }

        return heap.popMin() ?? -1001
    }
}
