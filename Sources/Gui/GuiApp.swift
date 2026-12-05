import Hierarchy
import Media

public class GuiApp: System<Window> {
    public func run() {
        while hasSubObjects() {
            for suibObject in getSubObjects().values {
                suibObject.update()
            }
        }
    }

    private var session: Session = Session()
}
