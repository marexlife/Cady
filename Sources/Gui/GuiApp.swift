import Hierarchy
import Media

public class GuiApp {
    private var window = Window()

    public init() {
        Session.startup()
    }

    public func run() {
        while shouldRun() {
            window.update()
        }
    }

    deinit {
        Session.quit()
    }
}
