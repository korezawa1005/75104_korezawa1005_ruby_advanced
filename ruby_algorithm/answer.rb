def algorithm_01(number)
  response = []
  number.times do |i|
    num = i + 1
    response << if num % 15 == 0
                  "らんてくん"
                elsif num % 5 == 0
                  "くん"
                elsif num % 3 == 0
                  "らんて"
                else
                  num
                end
  end
  p response
end

def algorithm_02(word)
  reversed = ""
  i = word.length - 1
  while i >= 0 
    reversed << word[i]
    i -= 1
  end
  p reversed
end

def algorithm_03(word)
  i = 0
  even = ""
  odd = ""
  while i < word.length
    if (i+1).even?
      even << word[i]
    else 
      odd << word[i]
    end
    i += 1 
  end
  odd + even 
end

def algorithm_04(text)
  str = text.split
  lengths = []
  str.each do |word|
    word = word.gsub(/[,.]/, "")
    lengths << word.length
  end
  p lengths
end

algorithm_01(15)
algorithm_02("みかん")
algorithm_03("あらるんごてりくずんむ")
algorithm_04("Things may come to those who wait, but only the things left by those who hustle.")