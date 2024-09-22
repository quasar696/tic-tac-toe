//
//  ViewController.swift
//  tic tac toe
//
//  Created by Abilchanov Aibar on 12.09.2024.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var statusLabel: UILabel!
    @IBOutlet var buttons: [UIButton]!
        
        override func viewDidLoad() {
            super.viewDidLoad()
            resetGame()
        }
        
        let game = TicTacToe()

        @IBAction func buttonTapped(_ sender: UIButton) {
            guard let index = buttons.firstIndex(of: sender) else {return}
            game.setXO(index: index)
            updateView()
            
        }
        
        func updateView() {
            for i in buttons.indices {
                let xo = game.arrayXO[i]
                let button = buttons[i]
                if xo.isOpen {
                    button.setTitle(xo.write, for: .normal)
                    button.isEnabled = false
                }
            }
            
            if let win = game.win() {
                statusLabel.text = "Winner \(win)"
                for i in buttons {
                    i.isEnabled = false
                }
            }
        }

        @IBAction func resetGame() {
            statusLabel.text = ""
            game.arrayXO = Array(repeating: XO(), count: 9)
            game.counter = 0
            
            for button in buttons {
                button.setTitle("", for: .normal)
                button.isEnabled = true
            }
        }
}
