import Hierarchy
import Media

public class Window: Realtime {
    public required init(upstream: Upstream, guid: Guid) {
        frame = Frame("Window")
        renderer = Renderer(&frame)
    }

    public func update() {

    }

    private var frame: Frame
    private var renderer: Renderer
}
