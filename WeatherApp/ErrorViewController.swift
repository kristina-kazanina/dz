import UIKit
import Foundation

class ErrorViewController: UIViewController {


    @IBOutlet private weak var messageLabel: UILabel!
    
    var message: String? {
        didSet {
            guard let message = self.message else {
                return
            }
            self.messageLabel.text = message
        }
    }
    
    
    @IBOutlet weak var actionButton: UIButton!
    var actionButtonTitle: String? {
        didSet {
            self.actionButton.setTitle(self.actionButtonTitle, for: [])
        }
    }
    
    @IBAction private func didTapOpenSettingsButton(_ sender: Any) {
        self.didRequestOpenSettings?()
    }
    
    var didRequestOpenSettings: (() -> Void)?
}


