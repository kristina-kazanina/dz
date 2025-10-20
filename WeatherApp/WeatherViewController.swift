import Foundation
import UIKit
import SDWebImage

class WeatherViewController: UIViewController {
    
    @IBOutlet private weak var weatherIcon: UIImageView!
    
    var iconUrl : String? {
        didSet {
            guard let icon = self.iconUrl else {
                return
            }
            if let imageUrl = URL(string: icon) {
                self.weatherIcon.sd_setImage(with: imageUrl)
            }
        }
    }

    var location : String? {
        didSet {
            guard let location = self.location else {
                return
            }
            self.locationLabel.text = location
        }
    }
    
    @IBOutlet private weak var locationLabel: UILabel!
    
    var temperature : Int? {
        didSet {
            guard let temperature = self.temperature else {
                return
            }
            self.temperatureLabel.text = "\(temperature)°C"
        }
    }
    
    @IBOutlet private weak var temperatureLabel: UILabel!
    
    @IBAction func didTapRefreshButton(_ sender: Any) {
        self.didRequestRefresh?()
    }
    
    var didRequestRefresh: (() -> Void)?
}

