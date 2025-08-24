let numbers = [
    [[1, 2, 3, 4]],
    [[5, 6, 7, 8]],
    [[9, 10]]
]

let result = numbers.flatMap { $0 }
    .flatMap { $0 }
    .reduce(0, +)

print("Сумма элементов типа Int: \(result)")

