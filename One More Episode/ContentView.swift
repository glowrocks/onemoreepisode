//
//  ContentView.swift
//  One More Episode
//
//  Created by Mike Rodriquez on 8/13/25.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedOption: String? = "Option A"
    @State private var randomNumber: Int = 0  // Initialize with 0 or any default value
    @State private var showNewScreen = false
    @State private var navigationPath = NavigationPath()

    var body: some View {
        NavigationStack {  // Wrap the view hierarchy in a NavigationStack
            ZStack {
                // 1. Background Color
                Color(red: 0.975, green: 0.92, blue: 0.83)
                    .ignoresSafeArea(.all)  // Extends the background to all edges
                ScrollView {
                    VStack {  // Parent VStack to hold everything
                        
                        VStack {
                            
                            Text(" One More Episode ")
                            //.font(.largeTitle) .bold()
                                .font(
                                    .system(
                                        size: UIFont.preferredFont(
                                            forTextStyle: .largeTitle
                                        ).pointSize * 1.2
                                    )
                                ).bold()  // 20% larger
                            
                            // .background(LinearGradient(colors: [.yellow, .brown], startPoint: .bottom, endPoint: .top))
                                .background(
                                    RadialGradient(
                                        colors: [.yellow, .brown],
                                        center: .center,
                                        startRadius: 30,
                                        endRadius: 100
                                    )
                                )
                            
                            Image("rcd")
                                .resizable()
                                .frame(width: 350, height: 400)
                            
                            Text(
                                "\nDo you love Columbo but find yourself watching your favorite episodes over and over?\n\nOME will randomly select an episode for you to watch."
                            )
                            .foregroundStyle(.black)
                            
                        }
                        
                        .padding()  // Optional: Add some padding to the text VStack
                        
                        // Radio button selector below the text VStack
                        
                        //.padding() // Optional: Add some padding to the radio button VStack
                        
                        Button("Find My Next Episode") {
                            
                            // Action to perform when the button is tapped
                            showNewScreen = true
                            
                        }
                        
                        .navigationDestination(isPresented: $showNewScreen) {  // Use navigationDestination
                            NewView()  // Specify the destination view
                        }
                        
                        .buttonStyle(.borderedProminent)
                        .tint(.green)
                        
                    }
                }

            }
        }

    }

}



struct RadioButton: View {
    let tag: String
    @Binding var selection: String?
    let label: String

    var body: some View {
        Button(action: {
            self.selection = self.tag
        }) {
            HStack {
                Image(
                    systemName: selection == tag
                        ? "largecircle.fill.circle" : "circle"
                )
                Text(label)
            }
        }

    }

}

#Preview {
    ContentView()
}
