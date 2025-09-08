class Circle {
    private let radius: Double
    
    init(radius: Double) {
        self.radius = radius
    }
    
    public func area() -> Double {
        return .pi * radius * radius
    }
}

let circle = Circle(radius: 20)
print(circle.area())

