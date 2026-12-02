class Solution {
    func subsets(_ nums: [Int]) -> [[Int]] {
        var output = [[Int]]()
        var n = nums.count

        func genSub(_ i: Int, _ slate: [Int]) {
            if i == n {
                output.append(slate)
                return
            }

            var slate = slate
            genSub(i+1, slate)
            slate.append(nums[i])
            genSub(i+1, slate)
        }

        genSub(0, [])
        return output
    }
}
