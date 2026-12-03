class Solution {
    func permute(_ nums: [Int]) -> [[Int]] {
        var output = [[Int]]()

        func getPermute(_ index: Int, _ slate: [Int]) {

            if index == nums.count {
                output.append(slate)
                return
            }

            var slate = slate
           
            for i in index..<nums.count {
                slate.swapAt(i,index)
                getPermute(index+1, slate)
                slate.swapAt(i,index)
            }
        }

        getPermute(0, nums)
        return output
    }
}
