open class SubObject: Managed {
    let upstream: Upstream
    let guid: Guid

    public required init(upstream: Upstream, guid: Guid) {
        self.upstream = upstream
        self.guid = guid
    }

    public func quit() {
        upstream.quit()
    }

    public func destroy() {
        upstream.destroy(target: guid)
    }
}
