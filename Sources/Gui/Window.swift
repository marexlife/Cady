import Hierarchy
import Media

public class Window: SubObject, Updateable {
    public required init(upstream: Upstream, guid: Guid) {
        frame = Frame("Window")
        renderer = Renderer(&frame)

        super.init(upstream: upstream, guid: guid)
    }

    public func update() {
        if currentMessage() == EventKind.Quit {
            quit()
        }
    }

    private var frame: Frame
    private var renderer: Renderer
}
