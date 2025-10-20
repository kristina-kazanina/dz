import Foundation
import CoreLocation

enum AppState {
    case retrievingLocation
    case failedToRetrieveLocation
    case retrievingWeather(location: CLLocationCoordinate2D)
    case failedToRetrieveWeather
    case weather(city: String, temperature: Int, icon: String)
    
}

