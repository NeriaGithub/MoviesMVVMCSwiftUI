//
//  UICollectionView+Dequeue.swift
//
//  Generic, type-safe dequeue & register helpers
//

import UIKit

extension UICollectionView {

    func dequeue<Cell: UICollectionViewCell>(
        _ cellType: Cell.Type,
        for indexPath: IndexPath
    ) -> Cell {

        let reuseId = String(describing: cellType)

        guard let cell = dequeueReusableCell(
            withReuseIdentifier: reuseId,
            for: indexPath
        ) as? Cell else {
            fatalError("Failed to dequeue cell of type \(cellType)")
        }

        return cell
    }

    func register<Cell: UICollectionViewCell>(_ cellType: Cell.Type) {
        let reuseId = String(describing: cellType)
        register(cellType, forCellWithReuseIdentifier: reuseId)
    }
}
