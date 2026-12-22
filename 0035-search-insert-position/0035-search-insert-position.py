class Solution(object):
    def searchInsert(self, nums, target):
        for i in range(0,len(nums)):
            if nums[i]==target:
                return i
            else:
                nums.append(target)
                nums=sorted(nums)
                return nums.index(target)

        