open class SubSystem<T: ObjectChannel>: Managed, Managing {
    public var parentSystem: System<SubSystem>
    public var childSystem: System<T>
    public var guid: Guid

    public required init(parentSystem: System<SubSystem>, guid: Guid) {
        self.parentSystem = parentSystem
        self.guid = guid
    }

    public func update() {

    }

    public func quit() {

    }
}
