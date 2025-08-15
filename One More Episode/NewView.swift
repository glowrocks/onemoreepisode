//
//  NewView.swift
//  One More Episode
//
//  Created by Mike Rodriquez on 8/14/25.
//

import SwiftUI

struct NewView: View {
    @State private var selectedOption: String? = "Option A"
    @State var randomNumber: Int = Int.random(in: 0...68)
    @State private var animate = false
    @State private var highlightOptions = false

    var body: some View {
        ZStack {
            // Full-screen background
            Color(red: 0.975, green: 0.92, blue: 0.83)
                .ignoresSafeArea()

            // Main content
            ScrollView {
                VStack(spacing: 8) {
                    VStack {
                        Text(" One More Episode ")
                            .font(.title)  // .bold()
                        // .font(.system(size: UIFont.preferredFont(forTextStyle: .largeTitle).pointSize * 1.2)) // 20% larger
                        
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
                            .frame(width: 250, height: 280)
                        // Animated episode info
                        VStack {
                            Text("has randomly chosen ")
                                .foregroundStyle(.black)
                            
                            Text("\(episodeNames[randomNumber])")
                                .foregroundStyle(.black)
                                .font(.headline)
                                .scaleEffect(animate ? 1.05 : 1.0)
                                .opacity(animate ? 0.7 : 1.0)
                                .animation(
                                    .easeInOut(duration: 0.2),
                                    value: animate
                                )
                                .padding(8)
                                .italic()
                            
                            Text(
                                "\(seasonEpisodePairs[randomNumber].0), \(seasonEpisodePairs[randomNumber].1)"
                            )
                            .foregroundStyle(.black)
                            
                            Link(
                                "synopsis",
                                destination: URL(
                                    string: "\(recapURLs[randomNumber])"
                                )!
                            )
                            Link(
                                "Where to watch",
                                destination: URL(
                                    string:
                                        "https://www.google.com/search?client=safari&rls=en&q=columbo+where+to+watch&ie=UTF-8&oe=UTF-8"
                                )!
                            )
                            
                            .font(.caption)
                            
                            Text("Actors: ")
                            // .multilineTextAlignment(.leading)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .foregroundStyle(.black)
                                .font(.headline)
                            
                            Text("\(episodeActors[randomNumber])\n")
                                .foregroundStyle(.black)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            
                            Text(
                                "Episode #\(randomNumber + 1) first aired on \(episodeAirDates[randomNumber])"
                            )
                            .foregroundStyle(.black)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            
                            //Divider()
                            Divider()
                                .frame(height: 7)  // Vertical line, 50 points high
                                .background(Color.brown)
                            
                            /*   Link("\(episodeNames[randomNumber])",
                             destination: URL(string: "https://en.m.wikipedia.org/wiki/List_of_Columbo_episodes/#\(randomNumber + 1)")!)
                             .foregroundStyle(.blue)
                             .scaleEffect(animate ? 1.05 : 1.0)
                             .opacity(animate ? 0.7 : 1.0)
                             .animation(.easeInOut(duration: 0.2), value: animate)*/
                            //Link("Visit Example", destination: URL(string: "https://allthepages.org")!)
                            
                            /*Link("Where to watch",
                             destination: URL(string: "https://www.google.com/search?client=safari&rls=en&q=columbo+where+to+watch&ie=UTF-8&oe=UTF-8")!)
                             .scaleEffect(animate ? 1.05 : 1.0)
                             .opacity(animate ? 0.7 : 1.0)
                             .animation(.easeInOut(duration: 0.2), value: animate)*/
                        }
                    }
                    
                    Text("Another Episode? All, Original, or Newer")
                        .foregroundStyle(.black)
                    Text("Choose below")
                        .foregroundStyle(.black)
                    
                    // Radio buttons
                    RadioButton(
                        tag: "Option A",
                        selection: $selectedOption,
                        label: "All Episodes     - 69 Shows (1968-2003)"
                    )
                    RadioButton(
                        tag: "Option B",
                        selection: $selectedOption,
                        label: "Original Series - 45 Shows (1968-1978)"
                    )
                    RadioButton(
                        tag: "Option C",
                        selection: $selectedOption,
                        label: "Later Episodes - 24 Shows(1989-2003)"
                    )
                    
                    Button("Find My Next Episode") {
                        withAnimation {
                            animate = true
                            switch selectedOption {
                            case "Option A":
                                randomNumber = Int.random(in: 0...68)
                            case "Option B":
                                randomNumber = Int.random(in: 0...44)
                            case "Option C":
                                randomNumber = Int.random(in: 45...68)
                            default:
                                randomNumber = Int.random(in: 0...68)
                            }
                        }
                        
                        // reset animation after short delay
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                            animate = false
                        }
                        
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.green)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)  // expand to full screen
            .padding()
        }
        .onAppear {
            randomNumber = Int.random(in: 0...68)
        }
    }
}
