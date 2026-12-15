class Solution:
    def isPalindrome(self, x: int) -> bool:
        if x<0:
            return False
        
        else:
            s=str(x)
            y="".join(reversed(str(s))) 
            if s==y:
              return True
            else:
              return False