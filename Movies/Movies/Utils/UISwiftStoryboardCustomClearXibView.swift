import UIKit

class UISwiftStoryboardCustomClearXibView: UIView {

    // MARK: - Storyboard / XIB
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        commonInit()
    }

    // MARK: - Code
    override init(frame: CGRect) {
        super.init(frame: frame)
        commonInit()
    }

    // MARK: - Shared setup
    private func commonInit() {
        let contentView = loadViewFromNib()
        addSubviewWithSameSizeConstraints(contentView)

        contentView.backgroundColor = .clear
        backgroundColor = .clear
    }

    // MARK: - XIB name
    func customXibName() -> String {
        return String(describing: type(of: self))
    }

    private func loadViewFromNib() -> UIView {
        guard
            let view = Bundle.main.loadNibNamed(
                customXibName(),
                owner: self,
                options: nil
            )?.first as? UIView
        else {
            fatalError("Failed to load xib \(customXibName())")
        }
        return view
    }
}
