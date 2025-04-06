module ApplicationHelper
    def is_isogram?(str)
      chars = str.downcase.chars
      seen = {}
  
      chars.each do |char|
        return false if seen[char]
        seen[char] = true
      end
  
      true
    end
  end
  