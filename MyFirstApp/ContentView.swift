import SwiftUI

struct ContentView: View {
    
    // CONCEPT: State (The data source)
    @State var tasks: [String] = ["Buy Groceries", "Learn Swift", "Workout"]
    @State var newTask: String = ""
    
    var body: some View {
        
        // CONCEPT: TabView (Bottom Navigation Bar)
        TabView {
            
            // TAB 1: The Task List
            NavigationView {
                VStack {
                    // 1. Input Section
                    HStack {
                        // CONCEPT: Binding ($) to write to the variable
                        TextField("Enter a new task...", text: $newTask)
                            .textFieldStyle(.roundedBorder)
                        
                        Button("Add") {
                            // CONCEPT: Logic (If not empty, append to array)
                            if !newTask.isEmpty {
                                tasks.append(newTask)
                                newTask = "" // Clear input
                            }
                        }
                        .padding(.horizontal)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                    }
                    .padding()
                    
                    // 2. List Section
                    List(tasks, id: \.self) { task in
                        HStack {
                            // CONCEPT: NavigationLink (Click to go to next screen)
                            NavigationLink(destination: Text("Details for: \(task)")) {
                                Text(task)
                                    .font(.headline)
                            }
                            
                            Spacer()
                            
                            // CONCEPT: Delete Logic (The "React Way")
                            Button(action: {
                                tasks.removeAll { $0 == task }
                            }) {
                                Image(systemName: "trash")
                                    .foregroundColor(.red)
                            }
                        }
                    }
                }
                .navigationTitle("My To-Do List")
            }
            .tabItem {
                // The icon for the bottom bar
                Image(systemName: "list.bullet")
                Text("Tasks")
            }
            
            // TAB 2: A simple Profile Screen
            NavigationView {
                VStack {
                    Image(systemName: "person.circle.fill")
                        .resizable()
                        .frame(width: 100, height: 100)
                        .foregroundColor(.blue)
                        .padding()
                    
                    Text("Pranav Kohli")
                        .font(.title)
                    Text("iOS Developer")
                        .foregroundColor(.gray)
                }
                .navigationTitle("Profile")
            }
            .tabItem {
                Image(systemName: "person.fill")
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
