import Hierarchy
import Media

public class Window: SubObject {
    private var system = System<Window>()
    private var frame = Frame()

    public func addSubWindow() -> Window {
        return system.addSubObject()
    }

    public override func update() {
        system.update()

        if isExitRequested() {
            quit()
        }
    }
}
