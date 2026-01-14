//
//  UITableView+Dequeue.swift
//
//  Created by ChatGPT.
//

import UIKit

extension UITableView {
    
    func dequeue<Cell: UITableViewCell>(_ cellType: Cell.Type,
                                        for indexPath: IndexPath) -> Cell {
        let reuseId = String(describing: cellType)
        
        guard let cell = dequeueReusableCell(withIdentifier: reuseId, for: indexPath) as? Cell else {
            fatalError("Failed to dequeue cell of type \(cellType)")
        }
        
        return cell
    }
    
    func register<Cell: UITableViewCell>(_ cellType: Cell.Type) {
        let reuseId = String(describing: cellType)
        register(cellType, forCellReuseIdentifier: reuseId)
        let nib = UINib(nibName: reuseId, bundle: nil)
        register(nib, forCellReuseIdentifier: reuseId)
    }
}
