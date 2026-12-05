public protocol Upstream {
    func quit()
    func remove(target: Guid)
}
