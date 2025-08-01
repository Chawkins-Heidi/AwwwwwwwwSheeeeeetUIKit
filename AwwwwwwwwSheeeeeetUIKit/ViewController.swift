//
//  ViewController.swift
//  AwwwwwwwwSheeeeeetUIKit
//
//  Created by Chris Hawkins on 01/08/2025.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func selectedSheetB(_ sender: Any) {
        showSheet(id: "SheetB")
    }
    
    @IBAction func selectedSheetA(_ sender: Any) {
        showSheet(id: "SheetA")
    }
    
    func showSheet(id: String) {
        let storyboard = UIStoryboard.init(name: "Main", bundle: nil)
        let sheet = storyboard.instantiateViewController(identifier: id)
        sheet.sheetPresentationController?.detents = [
            .custom { _ in 400 },
            .large()
            
        ]
        self.present(sheet, animated: true)
    }
    
    @IBAction func selectedShowAlertNow(_ sender: Any) {
        self.present(UIAlertController.dummy, animated: true)
    }
    
    @IBAction func selectedShowAlertInFiveSeconds(_ sender: Any) {
        Task { @MainActor in
            try? await Task.sleep(for: .seconds(5))
            self.present(UIAlertController.dummy, animated: true)
        }
    }
}


class SheetViewController: UIViewController {
    var rootSheet: ViewController?
    
    @IBAction func selectedShowAlert(_ sender: Any) {
        self.present(UIAlertController.dummy, animated: true)
    }
    
    @IBAction func showAlertInRoot(_ sender: Any) {
        rootSheet?.present(UIAlertController.dummy, animated: true)
    }
}


extension UIAlertController {
    static var dummy: UIAlertController {
        let alert = UIAlertController(title: "Alert - Root", message: nil, preferredStyle: .alert)
        alert.addAction(.init(title: "okay lol", style: .cancel))
        return alert
    }
}
