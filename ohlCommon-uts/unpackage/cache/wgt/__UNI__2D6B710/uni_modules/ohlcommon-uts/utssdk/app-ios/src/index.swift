import DCloudUTSFoundation
public typealias MobSDKInit = (_ appKey: String?, _ appSecret: String?) -> Void
public typealias MobSDKsubmitPolicyGrantResult = (_ granted: Bool) -> Void
public var mobSDKInit: MobSDKInit = {
(_ key: String?, _ secret: String?) -> Void in
UniOHLCommon.registerAppKey(key, secret)
}
public var mobSDKsubmitPolicyGrantResult: MobSDKsubmitPolicyGrantResult = {
(_ granted: Bool) -> Void in
UniOHLCommon.uploadPrivacyPermissionStatus(granted)
}
public func mobSDKInitByJs(_ appKey: String?, _ appSecret: String?) -> Void {
    return mobSDKInit(appKey, appSecret)
}
public func mobSDKsubmitPolicyGrantResultByJs(_ granted: Bool) -> Void {
    return mobSDKsubmitPolicyGrantResult(granted)
}
@objc(UTSSDKModulesOhlcommonUtsIndexSwift)
@objcMembers
public class UTSSDKModulesOhlcommonUtsIndexSwift : NSObject {
    public static func s_mobSDKInitByJs(_ appKey: String?, _ appSecret: String?) -> Void {
        return mobSDKInitByJs(appKey, appSecret)
    }
    public static func s_mobSDKsubmitPolicyGrantResultByJs(_ granted: Bool) -> Void {
        return mobSDKsubmitPolicyGrantResultByJs(granted)
    }
}
