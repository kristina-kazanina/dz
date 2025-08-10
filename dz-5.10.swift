let count: UInt = 12345678

let remainder100 = count % 100

let remainder10 = count % 10

var apples = ""

if remainder100 >= 11 && remainder100 <= 14 {
    apples = "яблок"
} else if remainder10 == 1 {
    apples = "яблоко"
} else if remainder10 >= 2 && remainder10 <= 4 {
    apples = "яблока"
} else {
    apples = "яблок"
}

let result = "В корзине \(count) \(apples)"
print(result)
