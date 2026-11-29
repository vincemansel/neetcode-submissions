struct Tweet: Comparable {
    let tweetId: Int
    let count: Int

    static func < (lhs: Tweet, rhs: Tweet) -> Bool {
        lhs.count < rhs.count 
    }
}

class Twitter {

    var users = [Int: [(Int,Int)]]() // userId, [tweedId]
    var follows = [Int: Set<Int>]() // userId, [userId]
    var count = 0

    func postTweet(_ userId: Int, _ tweetId: Int) {
        count -= 1
        users[userId, default: []].append((tweetId, count))
    }

    func getNewsFeed(_ userId: Int) -> [Int] {
        var heap = Heap<Tweet>()

        for tweet in users[userId, default: []] {
            heap.insert(Tweet(tweetId: tweet.0, count: tweet.1))
        }
 
        let followees = Array(follows[userId, default: Set<Int>()])

        for user in followees {
            for tweet in users[user, default: []] {
                heap.insert(Tweet(tweetId: tweet.0, count: tweet.1))
            }
        }

        var output = [Int]()
        while let tweet = heap.popMin() {
            output.append(tweet.tweetId)
            if output.count == 10 {
                break
            }
        }

        return output
    }

    func follow(_ followerId: Int, _ followeeId: Int) {
        follows[followerId, default: Set<Int>()].insert(followeeId)
    }

    func unfollow(_ followerId: Int, _ followeeId: Int) {
        follows[followerId, default: Set<Int>()].remove(followeeId)
    }
}
