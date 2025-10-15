//
//  ViewController.swift
//  CounterTwo
//
//  Created by Leta on 15.10.25.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var plusButton: UIButton!
    @IBOutlet weak var label: UILabel!
    @IBOutlet weak var zeroButton: UIButton!
    @IBOutlet weak var minusButton: UIButton!
    @IBOutlet weak var mainText: UITextView!
    var counterNumber = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        }
    
    
    
    @IBAction func minusDidTap(_ sender: Any) {
        if counterNumber > 0 {
            counterNumber -= 1
            mainText.text += "\n \(DateFormatter.localizedString(from: Date(), dateStyle: .short, timeStyle: .short)) значение изменено на -1 \n"
        } else {
            mainText.text += "\n \(DateFormatter.localizedString(from: Date(), dateStyle: .short, timeStyle: .short)) попытка уменьшить значение счетчика ниже 0 \n"
        }
        label.text = "Значение счётчика: " + String(counterNumber)
    }
    
    @IBAction func zeroDidTap(_ sender: Any) { counterNumber = 0
        label.text = "Значение счётчика: " + String(counterNumber)
        mainText.text += "\n \(DateFormatter.localizedString(from: Date(), dateStyle: .short, timeStyle: .short)) значение сброшено \n"
    }
    
    @IBAction func plusDidTap(_ sender: Any) { counterNumber += 1
        label.text = "Значение счётчика: " + String(counterNumber)
        mainText.text += "\n \(DateFormatter.localizedString(from: Date(), dateStyle: .short, timeStyle: .short)) значение изменено на +1 \n"
        
    }
}

