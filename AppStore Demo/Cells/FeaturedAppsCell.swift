//
//  FeaturedAppsCell.swift
//  AppStore Demo
//
//  Created by Kerolos on 03/10/2025.
//

import UIKit
import NukeUI
import Nuke

class FeaturedAppsCell: UICollectionViewCell {
    static let iddentifier = "FeaturedAppsCell"
    
    
    private lazy var titleLabel : UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 15)
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var appnameLabel : UILabel = {
       let label = UILabel()
        label.font = .systemFont(ofSize: 13)
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let appIconImgView: LazyImageView = {
        let view = LazyImageView()
        view.imageView.layer.cornerRadius = 12
        view.imageView.clipsToBounds = true
        view.imageView.contentMode = .scaleAspectFill
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private lazy var vStack : UIStackView = {
       let vstack = UIStackView()
        vstack.spacing = 5
        vstack.axis = .vertical
        vstack.alignment = .fill
        vstack.translatesAutoresizingMaskIntoConstraints = false
        return vstack
    }()
    
    
    private lazy var containerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        configureCell()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configureCell() {
        contentView.addSubview(containerView)
        containerView.addSubview(vStack)
        
        [titleLabel, appnameLabel, appIconImgView].forEach {
            vStack.addArrangedSubview($0)
        }
        
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            
            vStack.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 8),
            vStack.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -8),
            vStack.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant:  8),
            vStack.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -8)
        ])
    }
    
    private func bindCell(_ item : FeaturedApp){
        titleLabel.text = item.title
        appnameLabel.text = item.appName
        appIconImgView.url = item.iconURL


    }
}
