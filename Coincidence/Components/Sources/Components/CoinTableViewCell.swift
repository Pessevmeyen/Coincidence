//
//  CoinTableViewCell.swift
//  
//
//  Created by Furkan MobBook on 7.05.2024.
//

import UIKit
import Extensions

public class CoinTableViewCell: UITableViewCell {
    var view: UIView?

    override public init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        backgroundColor = .clear
        selectionStyle = .none
    }

    @available(*, unavailable) required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override public func prepareForReuse() {
        super.prepareForReuse()
        view?.removeFromSuperview()
    }

    public func configure(viewModel: CoinViewModel) {
        view = CoinCellView(viewModel: viewModel).containedInView()
        contentView.addSubview(view!)
        view?.fillSuperView(inset: .init(top: 8, left: 27, bottom: 10, right: 21))
    }
}
