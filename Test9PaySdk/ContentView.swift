//
//  ContentView.swift
//  Test9PaySdk
//
//  Created by QuyếT on 11/8/25.
//

import SwiftUI
import NPayFramework

struct ContentView: View, LibListener {
    @State private var nLib: NPayManager?
    @State private var name: String?
    
    func getInfoSuccess(user: String) {
        print(user)
        if let data = user.data(using: .utf8) {
            do {
                if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any] {
                    print("Parsed JSON:", json)

                    // ví dụ lấy name
                    if let name = json["name"] as? String {
                        self.name = name
                    }
                }
            } catch {
                print("JSON parse error:", error)
            }
        }
        nLib?.getListPaymentMethod { result in
            print(result)
        }
    }
    
    func onLogoutSuccessful() {
        
    }
    
    func onError(errorCode: Int, message: String) {
        print("onError: \(errorCode)")
        print("onError: \(message)")
    }
    
    func onCloseSDK() {
        
    }
    
    func sdkDidComplete(action: String, status: Bool?, param: [String : Any]?) {
        
    }
    
    func backToAppFrom(action: String) {
        
    }
    
    func initSDK() {
        let configs = SDKConfigs(
            merchantCode: "",
            secretKey: "",
            uid: nil,
            brandColor: "#FF0000",
            env: .PRODUCTION,
            phoneNumber: ""
        )
        
        let vc = topViewController() ?? UIViewController()
        
        nLib = NPayManager(vController: vc, sdkCfgs: configs)
        nLib?.delegate = self
        nLib?.getUserInfo()
    }
    
    var body: some View {
        VStack {
            if let name {
                Text(name)
            } else {
                Text("Loading...")
            }
            Button("Open SDK") {
                nLib?.openSDKWithAction(action: .LOGIN, vController: topViewController() ?? UIViewController())
            }
        }
        .padding()
        .onAppear {
            initSDK()
        }
    }
}


@available(iOS 13.0, *)
func topViewController(controller: UIViewController? = nil) -> UIViewController? {
    let controller = controller ?? UIApplication.shared
        .connectedScenes
        .compactMap { $0 as? UIWindowScene }
        .flatMap { $0.windows }
        .first { $0.isKeyWindow }?
        .rootViewController

    if let navigationController = controller as? UINavigationController {
        return topViewController(controller: navigationController.visibleViewController)
    }
    if let tabController = controller as? UITabBarController {
        if let selected = tabController.selectedViewController {
            return topViewController(controller: selected)
        }
    }
    if let presented = controller?.presentedViewController {
        return topViewController(controller: presented)
    }
    return controller
}


#Preview {
    ContentView()
}
