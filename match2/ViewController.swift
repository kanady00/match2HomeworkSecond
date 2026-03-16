//
//  ViewController.swift
//  match2
//
//  Created by Kanat Khairushin on 07.03.2026.
//

import UIKit

class ViewController: UIViewController {
    var images = ["1","2","3","4","5","6","7","8","1","2","3","4","5","6","7","8"]
    var state = [Int](repeating: 0, count: 16)
    var winState = [[0, 8],[1, 9],[2, 10],[3, 11],[4, 12],[5, 13],[6, 14],[7, 15]]
    var isActive = false
    var seconds = 0
    var gameTimer: Timer?
    var steps = 0
    

    @IBOutlet weak var timerLabel: UILabel!
    
    @IBOutlet weak var stepsLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        images.shuffle()
        timerLabel.text = "⏱ 0 сек"
        stepsLabel.text = "👣 0 шагов"
    }
    
    
    
    func startTimer(){
        seconds = 0
        gameTimer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: #selector(updateTimer), userInfo: nil, repeats: true)
    }
    
    
    @IBAction func game(_ sender: UIButton) {
        print(sender.tag)
        if state[sender.tag - 1] != 0 || isActive{
            return
        }
        if !state.contains(1) && !state.contains(2){
            startTimer()
        }
        
        sender.setBackgroundImage(UIImage(named: images[sender.tag - 1]), for: .normal)
        
        sender.backgroundColor = UIColor.white
        
        state[sender.tag - 1] = 1
        var count = 0
        for item in state{
            if item == 1{
                count += 1
            }
        }
        if count == 2{
            steps += 1
            stepsLabel.text = "👣 \(steps) шагов"
            isActive = true
            for winArray in winState{
                if state[winArray[0]] == state[winArray[1]] && state[winArray[1]] == 1{
                    state[winArray[0]] = 2
                    state[winArray[1]] = 2
                    isActive = false
                    checkWin()
                }
            }
            if isActive{
                Timer.scheduledTimer(timeInterval: 1, target: self, selector: #selector(clear), userInfo: nil, repeats: false)
            }
            
        }
    }
    @objc func clear(){
        for i in 0...15{
            if state[i] == 1{
                state[i] = 0
                let button = view.viewWithTag(i + 1) as! UIButton
                button.setBackgroundImage(nil, for: .normal)
                button.backgroundColor = UIColor.systemMint
            }
        }
        isActive = false
    }
    func showAlert(title: String) {
        let alert = UIAlertController(
            title: title,
            message: "Шагов: \(steps) | Время: \(seconds) сек",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "Новая игра", style: .default, handler: { _ in
            self.resetGame()
        }))
        present(alert, animated: true)
    }
    @objc func updateTimer(){
        seconds += 1
        timerLabel.text = "⏱ \(seconds) сек"
        
    }
    func checkWin(){
        if state.contains(0) || state.contains(1){
            return
        }
        gameTimer?.invalidate()
        gameTimer = nil
        
        showAlert(title: "Победа за \(seconds) сек! 🎉")
    }
    
    func resetGame(){
        images.shuffle()
        gameTimer?.invalidate()
        gameTimer = nil
        seconds = 0
        steps = 0
        timerLabel.text = "⏱ 0 сек"
        stepsLabel.text = "👣 0 шагов"
        
        for i in 0...15 {
                state[i] = 0
                let button = view.viewWithTag(i + 1) as! UIButton
                button.setBackgroundImage(nil, for: .normal)
                button.backgroundColor = UIColor.systemMint
            }
            isActive = false
    }
    
}

