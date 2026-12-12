import Capacitor
import LocalAuthentication

@objc(PingBiometrics)
public class PingBiometrics: CAPPlugin, CAPBridgedPlugin {
    public let identifier = "PingBiometrics"
    public let jsName = "PingBiometrics"
    public let pluginMethods: [CAPPluginMethod] = [
        CAPPluginMethod(name: "unlock", returnType: CAPPluginReturnPromise)
    ]
    @objc func unlock(_ call: CAPPluginCall) {
        let context = LAContext()
        context.localizedFallbackTitle = ""
        var error: NSError?
        guard context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) else {
            call.reject("Face ID nicht verfügbar")
            return
        }
        context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: "Ping entsperren") { success, error in
            DispatchQueue.main.async {
                if success { call.resolve(["verified": true]) }
                else { call.reject(error?.localizedDescription ?? "Face ID fehlgeschlagen") }
            }
        }
    }
}
