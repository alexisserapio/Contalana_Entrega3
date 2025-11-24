//
//  signInViewController.swift
//  Contalana_Prototipe
//
//  Created by UNAM on 20/11/25.
//

import UIKit

class signInViewController: UIViewController {
    
    let signInTitle = UILabel()
    let signInTitle2 = UILabel()
    let businessInTitle = UILabel()
    let signInSubtitle = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        // Do any additional setup after loading the view.
    }
    
    func setupUI(){
        //Background Color
        view.backgroundColor = UIColor.backgroundTint
        
        //User Defaults
        UserDefaults.standard.synchronize()
        let businessName = UserDefaults.standard.string(forKey: "businessName")
        
        //SignIn Title
        signInTitle.text = String(format: "signIn.title.one".localized, businessName!)
        signInTitle.font = UIFont.systemFont(ofSize: 30, weight: .bold)
        signInTitle.textAlignment = .left
        signInTitle.numberOfLines = 0
        signInTitle.lineBreakMode = .byWordWrapping
        
        signInTitle.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(signInTitle)
        
        //SignIn Title Constraints
        NSLayoutConstraint.activate([
            signInTitle.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: view.bounds.height * 0.1),
            signInTitle.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: view.bounds.width * 0.075),
            signInTitle.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -(view.bounds.width * 0.075))
        ])
        
        //Bussiness Name in Title
        businessInTitle.text = (businessName! + ".")
        businessInTitle.font = UIFont.systemFont(ofSize: 30, weight: .medium)
        businessInTitle.textAlignment = .left
        businessInTitle.numberOfLines = 0
        businessInTitle.lineBreakMode = .byWordWrapping
        
        businessInTitle.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(businessInTitle)
        
        //SignIn Title Constraints
        NSLayoutConstraint.activate([
            businessInTitle.topAnchor.constraint(equalTo: signInTitle.topAnchor, constant: view.bounds.height * 0.045),
            businessInTitle.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: view.bounds.width * 0.075),
            businessInTitle.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -(view.bounds.width * 0.075))
        ])
        
        //SignIn Title Two
        signInTitle2.text = "signIn.title.two".localized
        signInTitle2.font = UIFont.systemFont(ofSize: 22, weight: .light)
        signInTitle2.textAlignment = .left
        signInTitle2.numberOfLines = 0
        signInTitle2.lineBreakMode = .byWordWrapping
        
        signInTitle2.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(signInTitle2)
        
        //Form Title Constraints
        NSLayoutConstraint.activate([
            signInTitle2.topAnchor.constraint(equalTo: businessInTitle.bottomAnchor, constant: view.bounds.height * 0.025),
            signInTitle2.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: view.bounds.width * 0.075),
            signInTitle2.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -(view.bounds.width * 0.075))
        ])
        
        //Subtitle Label
        signInSubtitle.text = "signIn.subtitle".localized
        signInSubtitle.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        signInSubtitle.textAlignment = .left
        signInSubtitle.numberOfLines = 0
        signInSubtitle.lineBreakMode = .byWordWrapping
        
        signInSubtitle.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(signInSubtitle)
        
        //Form Title Constraints
        NSLayoutConstraint.activate([
            signInSubtitle.topAnchor.constraint(equalTo: signInTitle2.bottomAnchor, constant: view.bounds.height * 0.025),
            signInSubtitle.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: view.bounds.width * 0.075),
            signInSubtitle.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -(view.bounds.width * 0.075))
        ])
    }

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
