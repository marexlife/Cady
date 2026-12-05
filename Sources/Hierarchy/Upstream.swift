public protocol Upstream {
    func quit()
    func destroy(target: Guid)
}
