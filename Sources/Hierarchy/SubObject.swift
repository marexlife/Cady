open class SubObject: Updateable, Upstream {
    let upstream: Upstream
    let guid: Guid

    public required init(upstream: Upstream, guid: Guid) {
        self.upstream = upstream
        self.guid = guid
    }

    open func update() {}

    public func quit() {
        upstream.quit()
    }

    public func destroy(target: Guid) {
        upstream.destroy(target: target)
    }
}
