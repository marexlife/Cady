open class System<T: Managed>: Upstream {
    public init() {
        children = [:]
    }

    public func nextGuid() -> Guid {
        return Guid(keys: children)
    }

    public func makeSubObject() -> T {
        let guid = nextGuid()
        let child = T(upstream: self, guid: guid)

        children[guid] = child
        return child
    }

    public func quit() {
        children.removeAll()
    }

    public func destroy(target: Guid) {
        children.removeValue(forKey: target)
    }

    public func subObjects() -> [Guid: T] {
        return children
    }

    public func hasSubObjects() -> Bool {
        return children.count > 0
    }

    public func subObjectCount() -> Int {
        return children.count
    }

    private var children: [Guid: T]
}
