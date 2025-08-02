let count: UInt = 12345678

let remainder100 = count % 100

let remainder10 = count % 10

let apples = remainder100 >= 11 && remainder100 <= 14 ? "яблок" : remainder10 == 1 ? "яблоко" : remainder10 >= 2 && remainder10 <= 4 ? "яблока" : "яблок"

let result = "В корзине \(count) \(apples)"
print(result)
