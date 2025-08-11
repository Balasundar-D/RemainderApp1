//
//  TextFieldContentView.swift
//  RemainderApp1
//
//  Created by Balasundar D on 02/07/25.
//
import UIKit


class TextFieldContentView: UIView,UIContentView{
    
    struct Configuration: UIContentConfiguration {
            var text: String? = ""
            var onChange: (String) -> Void = { _ in }
            func makeContentView() -> UIView & UIContentView {
                
                return TextFieldContentView(self)
            }
        }
    
    let textField = UITextField()

    var configuration: UIContentConfiguration {
        
            didSet {
                print("changed")
                return configure(configuration: configuration)
            }
        
        }

    override var intrinsicContentSize: CGSize {
      
        return CGSize(width: 0, height: 55)
        
    }


    init(_ configuration: UIContentConfiguration) {
      
           self.configuration = configuration
           super.init(frame: .zero)
           addPinnedSubview(textField, insets: UIEdgeInsets(top: 0, left: 100, bottom: 0, right: 100))
//          addPinnedSubview(imageField, insets: UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 200))
//          addPinnedSubview(buttonField, insets: UIEdgeInsets(top: 0, left: 8, bottom: 0, right: 8))
           textField.addTarget(self, action: #selector(didChange(_:)), for: .editingChanged)
           textField.clearButtonMode = .whileEditing
           
       }


    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(configuration: UIContentConfiguration) {
       
            guard let configuration = configuration as? Configuration else { return }
            textField.text = configuration.text
//           imageField.image = UIImage(named: "sampleimage")
//        imageField.frame = .init(x: 10, y: 10, width: 10, height: 10)
//        imageField.clipsToBounds = true
//        imageField.layer.cornerRadius = 10
//        
//        
//        buttonField.isEnabled = true
        }
    @objc private func didChange(_ sender: UITextField) {
            guard let configuration = configuration as? TextFieldContentView.Configuration else { return }
            configuration.onChange(textField.text ?? "")
        }
    
}
extension UICollectionViewListCell {
    func textFieldConfiguration() -> TextFieldContentView.Configuration {
        
        return TextFieldContentView.Configuration()
    }
}
