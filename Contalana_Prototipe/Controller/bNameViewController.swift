//
//  bNameViewController.swift
//  Contalana_Prototipe
//
//  Created by UNAM on 23/08/25.
//

import UIKit

class bNameViewController: UIViewController, UITextFieldDelegate {
    
    let bNameTitleLabel = UILabel()
    let bNameSubLabel = UILabel()
    let bNameButton = UIButton(type: .system)
    let bNameTextField = UITextField()
    var businessName: String = ""
    var errorLabel = UILabel()
    let textFieldUnderline = CALayer()
    
    //Fechas
    private var validationTimer: Timer?
    let dateFormatter = DateFormatter()

    override func viewDidLoad() {
        
        super.viewDidLoad()
        
        setupBNameUI()
        bNameTextField.delegate = self
        // Do any additional setup after loading the view.
    }
    
    //WelcomeLabel
    func setupBNameUI(){
        
        view.backgroundColor = UIColor.backgroundTint
        
        //BussinessName Title
        bNameTitleLabel.text = "bName.title".localized
        bNameTitleLabel.font = UIFont.systemFont(ofSize: 34, weight: .bold)
        bNameTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        bNameTitleLabel.textAlignment = .center
        bNameTitleLabel.numberOfLines = 0
        bNameTitleLabel.lineBreakMode = .byWordWrapping
        view.addSubview(bNameTitleLabel)
        
        //Constraints BNameTitle
        NSLayoutConstraint.activate([
            bNameTitleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            bNameTitleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 85),
            bNameTitleLabel.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: 15),
            bNameTitleLabel.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -15),
        ])
        
        //BussinessName Subtitle
        bNameSubLabel.text = "bName.subtitle".localized
        bNameSubLabel.font = UIFont.systemFont(ofSize: 20, weight: .regular)
        bNameSubLabel.translatesAutoresizingMaskIntoConstraints = false
        bNameSubLabel.textAlignment = .center
        bNameSubLabel.numberOfLines = 0
        bNameSubLabel.lineBreakMode = .byWordWrapping
        view.addSubview(bNameSubLabel)
        
        //Constraints BusinessName Subtitle
        NSLayoutConstraint.activate([
            bNameSubLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            bNameSubLabel.topAnchor.constraint(equalTo: bNameTitleLabel.bottomAnchor, constant: 30),
            bNameSubLabel.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: 15),
            bNameSubLabel.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -15),
        ])
        
        // BName Button
        view.addSubview(bNameButton)
        bNameButton.setTitle("bName.button".localized, for: .normal)
        bNameButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        bNameButton.setTitleColor(.white, for: .normal)
        bNameButton.backgroundColor = .init(named: "CL_darkBlue")
        bNameButton.layer.cornerRadius = 18
        bNameButton.translatesAutoresizingMaskIntoConstraints = false
        bNameButton.isEnabled = false
        bNameButton.addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)

        // Constraints BName Button
        NSLayoutConstraint.activate([
            bNameButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            bNameButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -(view.bounds.height * 0.025)),
            bNameButton.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.85),
            bNameButton.heightAnchor.constraint(equalToConstant: 50)
        ])
        
        // Constraints TextField
        bNameTextField.addTarget(self, action: #selector(isTextFieldChanged), for: .editingChanged)
        textFieldUnderline.backgroundColor = UIColor.darkGray.cgColor
        textFieldUnderline.frame = CGRect(x: 0, y: 49, width: UIScreen.main.bounds.width - 60, height: 2) // 49 porque la altura es 50
        bNameTextField.layer.addSublayer(textFieldUnderline)
        bNameTextField.attributedPlaceholder = NSAttributedString(
            string: "bName.TextField.hint".localized,
            attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray]
        )
        bNameTextField.translatesAutoresizingMaskIntoConstraints = false
        bNameTextField.font = .systemFont(ofSize: 24)
        bNameTextField.textAlignment = .center
        bNameTextField.borderStyle = .none

        // Agregar a la vista
        view.addSubview(bNameTextField)

        // Constraints
        NSLayoutConstraint.activate([
            bNameTextField.topAnchor.constraint(equalTo: bNameSubLabel.bottomAnchor, constant: 30),
            bNameTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 30),
            bNameTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -30),
            bNameTextField.heightAnchor.constraint(equalToConstant: 50)
        ])
        
        //Error Label
        errorLabel.textColor = UIColor(.red)
        errorLabel.translatesAutoresizingMaskIntoConstraints = false
        errorLabel.font = UIFont.systemFont(ofSize: 14, weight: .bold)
        errorLabel.textAlignment = .center
        errorLabel.numberOfLines = 0
        errorLabel.lineBreakMode = .byWordWrapping
    
        view.addSubview(errorLabel)
        
        NSLayoutConstraint.activate([
            errorLabel.topAnchor.constraint(equalTo: bNameTextField.bottomAnchor, constant: view.bounds.height * 0.02),
            errorLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            errorLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 30),
            errorLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -30),
        ])

        //Welcome Button Action

        let tapGestureView = UITapGestureRecognizer(target: self, action:#selector(hideKeyboard))
        view.addGestureRecognizer(tapGestureView)
        
        isTextFieldChanged(bNameTextField)
    }
    
    @objc func isTextFieldChanged(_ textField: UITextField){
        let rawText = textField.text ?? ""
        
        var businessName = rawText.trimmingCharacters(in: .whitespacesAndNewlines)


        let textLength = businessName.count
        let requiredLength = 5
        let maxLength = 26
        
        let bNameRegex = #"^[A-Za-zÁÉÍÓÚáéíóúÑñ0-9 ._$&/\"'“”]+$"#
        //let bNameRegex = #"^[A-Za-zÁÉÍÓÚáéíóúÑñ0-9._$&/"'][A-Za-zÁÉÍÓÚáéíóúÑñ0-9._$&/"'\s]*[A-Za-zÁÉÍÓÚáéíóúÑñ0-9._$&/"']$"#
        let bNameTest = NSPredicate(format: "SELF MATCHES %@", bNameRegex)

        let shouldEnableButton =
            textLength >= requiredLength &&
            textLength <= maxLength &&
            bNameTest.evaluate(with: businessName)
        
        bNameButton.isEnabled = shouldEnableButton
        
        if shouldEnableButton {
            // Habilitado: Usa el color original de la app
            bNameButton.backgroundColor = .init(named: "CL_darkBlue")
        } else {
            // Deshabilitado: Usa un color gris claro para indicar que no se puede usar
            bNameButton.backgroundColor = UIColor.lightGray
            // Puedes usar otro color, por ejemplo: .systemGray5
        }
        
        errorLabel.isHidden = true
        textFieldUnderline.backgroundColor = UIColor.darkGray.cgColor
        
        validationTimer?.invalidate()
            
        // Si el texto tiene contenido, programamos el temporizador para validar si debe aparecer el error.
        if textLength > 0 {
            validationTimer = Timer.scheduledTimer(withTimeInterval: 2.0, repeats: false) { [weak self] _ in
                guard let self = self else { return }
                
                // Solo llamamos a la función que maneja la lógica de aparición del error
                self.showErrorIfNecessary(for: bNameTextField)
            }
        }
        
    }
    
    private func showErrorIfNecessary(for textField: UITextField) {
  
        let requiredLength = 5
        let maxLength = 26
        let bNameRegex = #"^[A-Za-zÁÉÍÓÚáéíóúÑñ0-9 ._$&/\"'“”]+$"#
        //let bNameRegex = "^[A-Z0-9a-z._$&/\"']{1}[A-Z0-9a-z._$&/\"' ][A-Z0-9a-z._$&/\"']{1}$"
        let bNameTest = NSPredicate(format: "SELF MATCHES %@", bNameRegex)
        
        let rawText = textField.text ?? ""
        var businessName = rawText.trimmingCharacters(in: .whitespacesAndNewlines)
        businessName = businessName
            .replacingOccurrences(of: "\u{201C}", with: "\"")
            .replacingOccurrences(of: "\u{201D}", with: "\"")
            .replacingOccurrences(of: "\u{2018}", with: "'")
            .replacingOccurrences(of: "\u{2019}", with: "'")
        
        // El error DEBE aparecer si:
        // a) La longitud es menor al requerido (textLength < requiredLength)
        // b) El campo NO asdasdaestá vacío (textLength > 0)
        let errorRequiredLength = businessName.count < requiredLength && businessName.count > 0
        let errorMaxLength = businessName.count > maxLength
        
        // Solo actualizamos el estado de la etiqueta de error
        if errorRequiredLength{
            fadeIn(label: errorLabel)
            textFieldUnderline.backgroundColor = UIColor.red.cgColor
            errorLabel.text = "bName.error.requiredLength".localized
        }
        
        if errorMaxLength{
            fadeIn(label: errorLabel)
            textFieldUnderline.backgroundColor = UIColor.red.cgColor
            errorLabel.text = "bName.error.maxLength".localized
        }
        
        if !(bNameTest.evaluate(with: businessName)){
            fadeIn(label: errorLabel)
            textFieldUnderline.backgroundColor = UIColor.red.cgColor
            errorLabel.text = "bName.error.notValid".localized
        }

    }
    
    @objc func hideKeyboard(){
        view.endEditing(true)
    }
    
    @objc func buttonTapped() {
        print("Botón bName presionado")
        
        businessName = bNameTextField.text!
        
        UserDefaults.standard.set(true, forKey: "businessExists")
        UserDefaults.standard.setValue(businessName, forKey: "businessName")
        UserDefaults.standard.set(false, forKey: "productExists")
        
        self.performSegue(withIdentifier: "bNameSegue", sender: self)
        //let nameRegisterDate = Date()
        //UserDefaults.standard.set(dateFormatter.string(from: nameRegisterDate), forKey: "bnameRegisterDate")
        
    }
    
}

// MARK: - Animations

func fadeIn(label: UILabel, duration: TimeInterval = 0.5) {
    // 1. Establece la opacidad inicial en 0.0 y asegúrate que esté en el layout
    label.alpha = 0.0
    label.isHidden = false
    
    UIView.animate(withDuration: duration, animations: {
        // 2. Animar la opacidad a 1.0 (opaco)
        label.alpha = 1.0
    })
    // No se necesita un bloque de completion aquí, ya que el label ya está visible.
}

func fadeOut(label: UILabel, duration: TimeInterval = 0.5) {
    // 1. Asegúrate de que el label esté visible para que se pueda animar su opacidad
    label.isHidden = false
    
    UIView.animate(withDuration: duration, animations: {
        // 2. Animar la opacidad a 0.0 (transparente)
        label.alpha = 0.0
    }, completion: { finished in
        // 3. Cuando termina la animación, lo ocultas completamente.
        // Esto libera espacio en el layout.
        if finished {
            label.isHidden = true
        }
    })
}

// MARK: - Extension

extension bNameViewController {
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        // 1. Oculta el teclado.
        // El método .resignFirstResponder() hace que el campo de texto renuncie
        // a ser el "primer respondedor" (el que recibe la entrada de texto),
        // lo que automáticamente cierra el teclado virtual.
        textField.resignFirstResponder()
        
        // 2. Devuelve 'true' para indicar que has manejado el evento.
        return true
    }
}


