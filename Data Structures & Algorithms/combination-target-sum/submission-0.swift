class Solution {
    func combinationSum(_ nums: [Int], _ target: Int) -> [[Int]] {
        //var output = Set<[Int]>()		
        var output = [[Int]]()
        let nums = nums.sorted()
        
        func genCombos(_ index: Int, _ slate: [Int]) {
            
            let sum = slate.reduce(0, +)
            
            if sum == target {
                //output.insert(slate)
                output.append(slate)
                return
            }

            var slate = slate

            for j in index..<nums.count {
                if sum + nums[j] > target {
                    return
                }
                
                slate.append(nums[j])
                genCombos(j, slate)
                slate.removeLast()
            }
        }
        
        genCombos(0, [])
        return output
    }
}
