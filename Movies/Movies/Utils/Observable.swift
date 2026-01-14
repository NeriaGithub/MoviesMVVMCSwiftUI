import Foundation

final class Observable<T> {

    typealias Listener = (T) -> Void

    private var listener: Listener?

    var value: T {
        didSet {
            listener?(value)
        }
    }

    init(_ value: T) {
        self.value = value
    }

    deinit {
        listener = nil
    }

    func bind(_ listener: Listener?) {
        self.listener = listener
    }

    func bindAndFire(_ listener: Listener?) {
        bind(listener)
        listener?(value)
    }
}
