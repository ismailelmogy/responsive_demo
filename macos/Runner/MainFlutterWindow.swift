import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()
    let windowFrame = self.frame
    self.contentViewController = flutterViewController
    self.setFrame(windowFrame, display: true)

    // Narrower than the 375pt design frame there is no layout left to adapt —
    // the tab row and the 4-item NavigationBar simply run out of room. Put a
    // floor under the window instead of letting the user drag into overflow.
    self.contentMinSize = NSSize(width: 400, height: 600)

    RegisterGeneratedPlugins(registry: flutterViewController)

    super.awakeFromNib()
  }
}
