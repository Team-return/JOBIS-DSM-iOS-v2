import UIKit
import Domain
import SnapKit
import Then
import RxGesture
import RxSwift
import DesignSystem

class TechStackView: UIStackView {
    public var techDidTap: ((CodeEntity) -> Void)?
    private let disposeBag = DisposeBag()

    init() {
        super.init(frame: .zero)
        self.axis = .vertical
        self.spacing = 0
    }

    required init(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func setTech(techList: [CodeEntity], selectedCodes: [String] = []) {
        self.subviews.forEach {
            self.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }

        techList.forEach { data in
            let techStackViewCell = TechStackViewCell()
            techStackViewCell.adapt(model: data, isChecked: selectedCodes.contains("\(data.code)"))

            techStackViewCell.techCheckBoxDidTap = {
                self.techDidTap?($0 ?? CodeEntity(code: 0, keyword: ""))
            }
            self.addArrangedSubview(techStackViewCell)
        }
    }

    func updateSelection(selectedCodes: [String]) {
        arrangedSubviews
            .compactMap { $0 as? TechStackViewCell }
            .forEach { cell in
                guard let code = cell.code else { return }
                cell.isCheck = selectedCodes.contains("\(code.code)")
            }
    }
}
