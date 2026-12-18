import Hierarchy
import Media

public class GuiApp {
    private var system = System<Window>()

    public init() {
        Session.startup()
    }

    public func addWindow() -> Window {
        return system.addSubObject()
    }

    public func run() {
        while system.hasSubObjects() {
            system.update()
        }
    }

    deinit {
        Session.quit()
    }
}
