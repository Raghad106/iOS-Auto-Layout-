//
//  ViewController.swift
//  AutolayoutTaskAndLec
//
//  Created by Raghad Mahmoud on 7/18/26.
//

import UIKit

class ViewController: UIViewController {
    
    
    @IBOutlet var personImage: UIView!
    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var phoneTextFeild: UITextField!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var graduatedSwitch: UISwitch!
    @IBOutlet weak var ageSlider: UISlider!
    @IBOutlet weak var ageValueLabel: UILabel!
    @IBOutlet weak var notesTextView: UITextView!
    @IBOutlet weak var saveButton: UIButton!
    @IBOutlet weak var deleteButton: UIButton!
    @IBOutlet weak var clearButton: UIButton!
    
    var name: String = ""
    var phoneNumber: String = ""
    var email: String = ""
    var graduated: String = "Ungraduated"
    var notes: String = ""
    var age: Int = 16
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    @IBAction func nameValueChangedAction(_ sender: UITextField) {
        name = sender.text ?? ""
    }
    @IBAction func phoneNumberValueChanged(_ sender: UITextField) {
        phoneNumber = sender.text ?? ""
    }
    @IBAction func emailValueChanged(_ sender: UITextField) {
        email = sender.text ?? ""
    }
    @IBAction func graduatedValueChanged(_ sender: UISwitch) {
        graduated =  sender.isOn ? "Graduated" : "Ungraduated"
    }
    @IBAction func ageValuceChangedAction(_ sender: UISlider) {
        age = Int(sender.value)
        ageValueLabel.text = "\(age)"
    }
    
    @IBAction func saveButtonAction(_ sender: Any) {
        name = nameTextField.text ?? ""
        phoneNumber = phoneTextFeild.text ?? ""
        email = emailTextField.text ?? ""
        graduated = graduatedSwitch.isOn ? "Graduated" : "Ungraduated"
        // Casting because it returns double
        age = Int(ageSlider.value)
        notes = notesTextView.text ?? ""
        print("Your student has been saved, Name is: \(name), Phome Number : \(phoneNumber), Email: \(email), Age: \(age), Graduated: \(graduated), Notes: \(notes)")
    }
    @IBAction func deleteButtonAction(_ sender: Any) {
        name = ""
        phoneNumber = ""
        email = ""
        notes = ""
        graduated = "Ungraduated"
        age = 16
        print("Your Person info has been reset to the default values")
        print("Your student has been deleted, Name is: \(name), Phome Number : \(phoneNumber), Email: \(email), Age: \(age), Graduated: \(graduated), Notes: \(notes)")
    }
    @IBAction func clearButtonAction(_ sender: Any) {
        name = ""
        phoneNumber = ""
        email = ""
        notes = ""
        notesTextView.text = ""
        graduated = "Ungraduated"
        graduatedSwitch.isOn = false
        age = 16
        ageSlider.value = 16
        ageValueLabel.text = "\(age)"
        print("Your Person info has been cleared")
    }
}

