open class System<T: Updateable>: Upstream {
    public init() {
        subObjects = [:]
    }

    public func nextGuid() -> Guid {
        return Guid(keys: subObjects)
    }

    public func addSubObject() -> T {
        let guid = nextGuid()
        let child = T(upstream: self, guid: guid)

        subObjects[guid] = child
        return child
    }

    public func update() {
        for subObject in getSubObjects().values {
            subObject.update()
        }
    }

    public func quit() {
        subObjects.removeAll()
    }

    public func destroy(target: Guid) {
        subObjects.removeValue(forKey: target)
    }

    public func getSubObjects() -> [Guid: T] {
        return subObjects
    }

    public func hasSubObjects() -> Bool {
        return subObjects.count > 0
    }

    public func subObjectCount() -> Int {
        return subObjects.count
    }

    private var subObjects: [Guid: T]
}
