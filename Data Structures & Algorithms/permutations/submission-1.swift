class Solution {
    func permute(_ nums: [Int]) -> [[Int]] {
        var output = [[Int]]()
        var slate = nums

        func getPermute(_ index: Int) {

            if index == nums.count {
                output.append(slate)
                return
            }
           
            for i in index..<nums.count {
                slate.swapAt(i,index)
                getPermute(index+1)
                slate.swapAt(i,index)
            }
        }

        getPermute(0)
        return output
    }
}

