//
//  FormViewController.swift
//  Contalana_Prototipe
//
//  Created by UNAM on 30/09/25.
//

import UIKit

class formViewController: UIViewController {
    
    let formLogo = UIImageView()
    let formTitle = UILabel()
    let formButton = UIButton()
    let textWork = UILabel()
    let roundedView = UIView()

    override func viewDidLoad() {
    
        super.viewDidLoad()
        setupUI()
        
        
    }
    
    func setupUI(){
        
        //Background Color
        view.backgroundColor = UIColor.backgroundTint
        //view.backgroundColor = UIColor.backgroundBehind
        
        //User Defaults
        UserDefaults.standard.synchronize()
        let businessName = UserDefaults.standard.string(forKey: "businessName")
        
        //Form Logo
        formLogo.image = UIImage(named: "LogoNombre")
        formLogo.contentMode = .scaleAspectFit
        
        formLogo.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(formLogo)
        
        //FormLogo Constraints
        
        NSLayoutConstraint.activate([
            formLogo.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: view.bounds.height * 0.01),
            formLogo.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.6),//.4
            formLogo.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.075),//.15
            formLogo.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
        
        let roundedRectView: UIView = {
            let view = UIView()
            view.backgroundColor = UIColor.backgroundBehind
            view.translatesAutoresizingMaskIntoConstraints = false
            return view
        }()
        
        let cornerRadius: CGFloat = 20.0
        roundedRectView.layer.cornerRadius = cornerRadius
        roundedRectView.layer.masksToBounds = true
        
        view.addSubview(roundedRectView)
        
        NSLayoutConstraint.activate([
            // Centrar horizontalmente
            roundedRectView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            // Posicionar debajo del título (usando una constante)
            roundedRectView.topAnchor.constraint(equalTo: formLogo.bottomAnchor, constant: view.bounds.height * 0.005),
            
            // Definir el tamaño
            roundedRectView.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.9),
            roundedRectView.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.785)
        ])
        
        //Form Title
        /*formTitle.text = String(format: "form.title".localized, businessName!)
        formTitle.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        formTitle.textAlignment = .center
        formTitle.numberOfLines = 0
        formTitle.lineBreakMode = .byWordWrapping
        
        formTitle.translatesAutoresizingMaskIntoConstraints = false
        //view.addSubview(formTitle)
        
        //Form Title Constraints
        NSLayoutConstraint.activate([
            formTitle.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: view.bounds.height * 0.03),
            formTitle.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: view.bounds.width * 0.075),
            formTitle.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -(view.bounds.width * 0.075))
        ])
        
        view.addSubview(textWork)*/
        
    }
    
    

}
