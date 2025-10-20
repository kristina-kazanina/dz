import Foundation

struct LocationModel: Codable {
    let name: String
}

struct CurrentModel: Codable {
    var temp_c: Double
    var condition: ConditionModel
}

struct ConditionModel: Codable {
    var icon: String
}

struct WeatherResponse: Codable {
    var location: LocationModel
    var current: CurrentModel
}
