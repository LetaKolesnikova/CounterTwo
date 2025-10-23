//
//  ViewController.swift
//  CounterTwo
//
//  Created by Leta on 15.10.25.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak private var plusButton: UIButton!
    @IBOutlet weak private var titleLabel: UILabel!
    @IBOutlet weak private var zeroButton: UIButton!
    @IBOutlet weak private var minusButton: UIButton!
    @IBOutlet weak private var mainText: UITextView!
    private var counterNumber = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    
    
    @IBAction private func minusDidTap(_ sender: Any) {
        if counterNumber > 0 {
            counterNumber -= 1
            mainText.text += "\n \(DateFormatter.localizedString(from: Date(), dateStyle: .short, timeStyle: .short)) значение изменено на -1 \n"
        } else {
            mainText.text += "\n \(DateFormatter.localizedString(from: Date(), dateStyle: .short, timeStyle: .short)) попытка уменьшить значение счетчика ниже 0 \n"
        }
        titleLabel.text = "Значение счётчика: " + String(counterNumber)
    }
    
    @IBAction private func zeroDidTap(_ sender: Any) {
        counterNumber = 0
        titleLabel.text = "Значение счётчика: " + String(counterNumber)
        mainText.text += "\n \(DateFormatter.localizedString(from: Date(), dateStyle: .short, timeStyle: .short)) значение сброшено \n"
    }
    
    @IBAction private func plusDidTap(_ sender: Any) { counterNumber += 1
        titleLabel.text = "Значение счётчика: " + String(counterNumber)
        mainText.text += "\n \(DateFormatter.localizedString(from: Date(), dateStyle: .short, timeStyle: .short)) значение изменено на +1 \n"
        
    }
}

