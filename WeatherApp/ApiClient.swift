import Foundation
import CoreLocation
import Alamofire

class ApiClient {
    
    private static let API_KEY = "b255c59cb1124faaa69172246252909"
    
    func fetchWeather(for location: CLLocationCoordinate2D) async -> WeatherResponse? {
        let urlString = "https://api.weatherapi.com/v1/current.json?key=\(ApiClient.API_KEY)&q=\(location.latitude),\(location.longitude)"
        
        do {
            let data = try await AF.request(urlString).serializingData().value
            let decoder = JSONDecoder()
            return try decoder.decode(WeatherResponse.self, from: data)
        } catch {
            return nil
        }
    }
}


