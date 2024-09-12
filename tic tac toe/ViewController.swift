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
    
    var isXTurn = true
    
    var board = Array(repeating: 0, count: 9)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        resetGame()
    }

    @IBAction func buttonTapped(_ sender: UIButton) {
        if let index = buttons.firstIndex(of: sender) {
                if board[index] == 0 {
                    board[index] = isXTurn ? 1 : 2
                    sender.setTitle(isXTurn ? "❌" : "⭕️", for: .normal)
                    sender.isEnabled = false
                    isXTurn.toggle()
                    statusLabel.text = isXTurn ? "Player X Turn" : "Player O Turn"
                }
            }
    }

    @IBAction func resetGame() {
        board = Array(repeating: 0, count: 9)
        isXTurn = true
        statusLabel.text = "Player X Turn"
        
        for button in buttons {
            button.setTitle("", for: .normal)
            button.isEnabled = true
        }
    }
}
