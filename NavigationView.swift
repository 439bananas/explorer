//
//  NavigationView.swift
//  Assignment
//
//  Created by Thomas Joshua Southwell [tjs15] on 08/12/2026.
//

import SwiftUI

struct NavigationView: View {
    
    var body: some View = TabView {
        Tab("Map", systemImage: "map") {
            Text("A")
        }
        Tab("Photos", systemImage: "mappin") {
            Text("B")
        }
        Tab("Locations", systemImage: "camera.fill") {
            Text("C")
        }
    }
}
