//
//  ContentView.swift
//  MyFirstApp
//
//  Created by PRANAV KOHLI on 05/01/26.
//

import SwiftUI

struct ContentView: View {
    
    //state for the input box
    @State var newGuest:String = ""
    
    //state for array of guests
    @State var guests:[String] = ["Pranav","John","Alice"]
    
    
    var body:some View{
        
            //The Container for bottom tabs
        TabView{
            //Screen 1:Home
            Text("This is the home page")
                .font(.largeTitle)
                .tabItem{
                    //this creates the icon and Text at bottom
                    Image(systemName: "house")
                    Text("Home")
                }
            
            //Screen 2:Settings
            Text("This is the settings page")
                .font(.largeTitle)
                .tabItem{
                    Image(systemName: "gear")
                    Text("Settings")
                }
            
            //Screen 3:Profile
            Text("My Profile")
                .font(.largeTitle)
                .tabItem{
                    Image(systemName: "person.circle")
                    Text("Profile")
                }
        }
    }
}




struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
