//
//  JSONHandling.swift
//  Assignment
//
//  Created by Thomas Joshua Southwell [tjs15] on 08/12/2026.
//

import Combine

import SwiftUI

struct JSONHandling {
    var noOptionsExist: Binding<Bool>
    var writeError: Binding<Bool>
    let configOptionsPath = URL.applicationSupportDirectory.appending(path: "config.json")

    init(noOptionsExist: Binding<Bool>, writeError: Binding<Bool>) {
        self.noOptionsExist = noOptionsExist
        self.writeError = writeError

        checkOptionsExist(noOptionsExist, writeError)
    }

    // Create a new file with JSON contents
    func createJSON() {
        do {
            let emptyJSON = Data("{}".utf8)
            try FileManager.default.createDirectory(
                at: URL.applicationSupportDirectory, withIntermediateDirectories: true)
            try emptyJSON.write(to: configOptionsPath)
        } catch {
            writeError.wrappedValue = true
        }
    }

    /*
     file:///Users/tjs15/Library/Developer/CoreSimulator/Devices/6E635941-0804-47FA-8CCB-E7E8896291A1/data/Containers/Data/Application/3EFF3A41-64A0-4C8B-83EE-4E91A4E67000/Library/Application%20Support/config.json
     /Users/tjs15/Library/Developer/CoreSimulator/Devices/6E635941-0804-47FA-8CCB-E7E8896291A1/data/Containers/Data/Application/3EFF3A41-64A0-4C8B-83EE-4E91A4E67000/Library/Application%20Support/config.json
     */

    // Create or load an inital JSON
    func checkOptionsExist(_ noOptionsExist: Binding<Bool>, _ writeError: Binding<Bool>) {
        //print(FileManager.default.fileExists(atPath: configOptionsPath.path(percentEncoded: false)))
        do {
            if !FileManager.default.fileExists(
                atPath: configOptionsPath.path(percentEncoded: false))
            {  // No file? Create an empty one!
                createJSON()
            } else {  // Ensure file exists with correct options
                let jsonDecoder = JSONDecoder()
                let jsonContents = try Data(contentsOf: configOptionsPath)
                let dec = try jsonDecoder.decode(ConfigOptions.self, from: jsonContents)

                noOptionsExist.wrappedValue = dec.name.isEmpty
            }
        } catch DecodingError.dataCorrupted(_) {  // If JSON no conform to class, recreate it....
            createJSON()
        } catch {
            writeError.wrappedValue = true
            print(writeError)
        }
    }

    // Populate JSON with properties
    func set(options: ConfigOptions) {
        do {
            let jsonEncoder = JSONEncoder()
            let jsonOptions = try jsonEncoder.encode(options)

            try jsonOptions.write(to: configOptionsPath)

            //noOptionsExist.wrappedValue = false
        } catch {
            writeError.wrappedValue = true
            print(error)
        }
    }
}
