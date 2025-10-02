//
//  HomeViewController.swift
//  AppStore Demo
//
//  Created by Kerolos on 02/10/2025.
//

import UIKit

class HomeViewController: UIViewController {
    var collectionView : UICollectionView! = nil
    
    override func viewDidLoad() {
        super.viewDidLoad()
        print ("hi")
        self.title = "App Store"
        view.backgroundColor = .white
        // Do any additional setup after loading the view.
        setupCollectionView()
    }
    
   func setupCollectionView() {
       let layout = UICollectionViewCompositionalLayout{ sectionIndex , env in
           var columns: Int
              
              if env.container.effectiveContentSize.width > env.container.effectiveContentSize.height {
                  // Landscape
                  columns = 4
              } else {
                  // Portrait
                  columns = 2
              }
              
           
           let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .fractionalHeight(1.0))
           
           let item = NSCollectionLayoutItem(layoutSize: itemSize)
           item.contentInsets = NSDirectionalEdgeInsets(top: 4, leading: 4, bottom: 4, trailing: 4)


           let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .absolute(120))
           let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize,
                                                          subitem: item,
                                                          count: columns)

           let section = NSCollectionLayoutSection(group: group)
             return section
           
       }
       
       // 2. Create collection view
              collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
              collectionView.translatesAutoresizingMaskIntoConstraints = false
              collectionView.backgroundColor = .systemBackground
              collectionView.dataSource = self
              collectionView.delegate = self
              collectionView.register(UICollectionViewCell.self, forCellWithReuseIdentifier: "cell")
              
              // 3. Add to view
              view.addSubview(collectionView)
              
              NSLayoutConstraint.activate([
                  collectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
                  collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
                  collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
                  collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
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

extension HomeViewController : UICollectionViewDelegate , UICollectionViewDataSource {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
           return 1
       }
       
       func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
           return 30 // 30 items
       }
       
       func collectionView(_ collectionView: UICollectionView,
                           cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
           let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath)
           cell.backgroundColor = .systemBlue
           return cell
       }
}
