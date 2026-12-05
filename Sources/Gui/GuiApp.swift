import Hierarchy
import Media

public class GuiApp: System<Window> {
    public func run() {
        let subObject = makeSubObject()

        while hasSubObjects() {
            subObject.update()
        }
    }

    private var session: Session = Session()
}
