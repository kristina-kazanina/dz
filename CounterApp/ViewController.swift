//
//  ViewController.swift
//  CounterApp
//
//  Created by Кристина Казанина on 24.09.2025.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.view.backgroundColor = .white
        
        self.counterView.text = String(self.counter)
        self.counterView.textColor = .systemBlue
        self.counterView.font = .systemFont(
            ofSize: 72,
            weight: .bold
        )
        
        self.increaseButtonView.tintColor = .systemGreen
        self.increaseButtonView.titleLabel?.font = .systemFont(
            ofSize: 32,
            weight: .bold
        )
        
        self.decreaseButtonView.tintColor = .systemRed
        self.decreaseButtonView.titleLabel?.font = .systemFont(
            ofSize: 32,
            weight: .bold
        )
    }

    var counter: Int = 0
    
    @IBOutlet weak var counterView: UILabel!
    
    @IBOutlet weak var increaseButtonView: UIButton!
    
    @IBOutlet weak var decreaseButtonView: UIButton!
    
    @IBAction func increaseButton(_ sender: Any) {
        self.counter += 1
        self.counterView.text = String(self.counter)
        self.counterView.textColor = self.getColor(self.counter)
    }
    
    @IBAction func decreaseButton(_ sender: Any) {
        self.counter -= 1
        self.counterView.text = String(self.counter)
        self.counterView.textColor = self.getColor(self.counter)
    }
    
    private func getColor(_ counter: Int) -> UIColor {
        if counter < 0 {
            return .red
        }
        return .systemBlue
    }
}

