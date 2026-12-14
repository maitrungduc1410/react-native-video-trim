//
//  VideoTrimProtocol.swift
//  VideoTrim
//
//  Created by Duc Trung Mai on 9/11/25.
//

import Foundation

// Fixed Objective-C name: VideoTrim.mm declares it by this name under SwiftPM.
@objc(VideoTrimProtocol) public protocol VideoTrimProtocol {
  func emitEventToJS(eventName: String, body: [String: Any]?)
}
