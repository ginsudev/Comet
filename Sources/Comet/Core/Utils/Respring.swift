//
//  Respring.swift
//  Comet
//
//  Created by Noah Little on 23/4/2023.
//

import Foundation
@_implementationOnly import CometC

public struct Respring {
    public static func execute() {
        let action = CMCSBSRelaunchAction(
            reason: "RestartRenderServer",
            options: .fadeToBlackTransition,
            targetURL: nil
        )
        
        CMCFBSSystemService.shared().send([action], withResult: nil)
    }
}
