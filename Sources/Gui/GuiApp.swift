import Hierarchy
import Media

public class GuiApp: System<Window> {
    public func run() {
        let window = super.addChild()

        while shouldRun {
            window.update()
        }
    }

    private var shouldRun: Bool { return childrenCount() > 0 }
    private var session: Session = Session()
}
