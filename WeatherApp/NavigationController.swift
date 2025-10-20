import Foundation
import UIKit
import SwiftLocation
import CoreLocation

class NavigationController: UINavigationController {
    
    var appState: AppState? {
        didSet {
            guard let appState = self.appState else {
                return
            }
            
            switch appState {
                
            case .retrievingLocation:
                self.showProcessScreen(withMessage: "Определяем ваше местоположение...")
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    Task {
                        let userLocation = await self.retrieveLocation()
                        print(userLocation ?? "Not found")
                        
                        DispatchQueue.main.async {
                            if let userLocation = userLocation {
                                self.appState = .retrievingWeather(location: userLocation)
                            } else {
                                self.appState = .failedToRetrieveLocation
                                }
                            }
                        }
                }
                
            case .failedToRetrieveLocation:
                self.showError(withMessage: "Не удалось определить ваше местоположение", actionButtonTitle: "Открыть настройки") {
                    UIApplication.shared.open(URL(string: UIApplication.openSettingsURLString)!)
                }
                
            case .retrievingWeather(let location):
                self.showProcessScreen(withMessage: "Уточняем погоду для вашей локации...")
                
                Task {
                    let weather = await ApiClient().fetchWeather(for: location)
                    
                    DispatchQueue.main.async {
                        if let weather = weather {
                            self.appState = .weather(
                                city: weather.location.name,
                                temperature: Int(weather.current.temp_c),
                                icon: weather.current.condition.icon
                            )
                        } else {
                            self.appState = .failedToRetrieveWeather
                        }
                    }
                }
                
            case .failedToRetrieveWeather:
                self.showError(withMessage: "Не удалось связаться с сервером", actionButtonTitle: "Попробовать ещё раз") {
                    self.appState = .retrievingLocation
                }
                
            case .weather(let city, let temperature, let icon):
                self.showWeather(withTemperature: temperature, forLocation: city, withIcon: icon) {
                    self.appState = .retrievingLocation
                }
            }
        }
    }
    
    let locationManager = CLLocationManager()
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.appState = .retrievingLocation
    }
    
    func showWeather(
        withTemperature temperature: Int,
        forLocation location: String,
        withIcon icon: String,
        onRequestRefresh: @escaping () -> Void
    ) {
        guard let vc = self.storyboard?.instantiateViewController(withIdentifier: "WeatherViewController") as? WeatherViewController else {
            return
        }
        let _ = vc.view
        
        vc.iconUrl = "https:\(icon)"
        vc.location = location
        vc.temperature = temperature
        vc.didRequestRefresh = onRequestRefresh
        
        self.viewControllers = [vc]
    }
    
    func showProcessScreen(withMessage message: String) {
        guard let vc = self.storyboard?.instantiateViewController(withIdentifier: "ProcessViewController") as? ProcessViewController else {
            return
        }
        let _ = vc.view
        vc.message = message
        self.viewControllers = [vc]
    }
    
    func showError(withMessage message: String, actionButtonTitle: String, onTappedActionButton: @escaping () -> Void) {
        guard let vc = self.storyboard?.instantiateViewController(withIdentifier: "ErrorViewController") as? ErrorViewController else {
            return
        }
        let _ = vc.view
        vc.message = message
        vc.actionButtonTitle = actionButtonTitle
        vc.didRequestOpenSettings = onTappedActionButton
        self.viewControllers = [vc]
    }
    

    private func retrieveLocation() async -> CLLocationCoordinate2D? {
        do {
            // запрашиваем разрешение на получение локации
            locationManager.requestWhenInUseAuthorization()
            
            // получаем текущий статус разрешения
            var currentStatus: CLAuthorizationStatus = locationManager.authorizationStatus
            
            print(currentStatus)
            
            // ждем пока статус определится
            while currentStatus == .notDetermined {
                try await Task.sleep(for: .seconds(1))
                currentStatus = locationManager.authorizationStatus
                print(currentStatus)
            }
        
            // пытаемся получить локацию
            guard let location = locationManager.location else {
                print("Oops!")
                return nil
            }
            
            // получаем из локации координаты
            return location.coordinate
        } catch {
            return nil
        }
    }
    
}
