import SwiftUI

struct ContentView: View {
    
    // 1. STATE: Holds your data
    @State var tasks: [String] = ["Buy Groceries", "Learn Swift", "Workout"]
    @State var newTask: String = ""
    
    var body: some View {
        
        // 2. TAB VIEW: Creates the bottom bar
        TabView {
            
            // --- TAB 1: TASK LIST ---
            NavigationView {
                VStack {
                    // INPUT SECTION
                    HStack {
                        TextField("Enter a new task...", text: $newTask)
                            .textFieldStyle(.roundedBorder)
                        
                        Button("Add") {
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
                    
                    // LIST SECTION
                    List(tasks, id: \.self) { task in
                        HStack {
                            // The Link (Left side)
                            NavigationLink(destination: Text("Details for: \(task)")) {
                                Text(task)
                                    .font(.headline)
                            }
                            
                            Spacer()
                            
                            // The Delete Button (Right side)
                            Button(action: {
                                tasks.removeAll { $0 == task }
                            }) {
                                Image(systemName: "trash")
                                    .foregroundColor(.red)
                            }
                            .buttonStyle(BorderlessButtonStyle()) // <--- THE FIX
                            // This tells SwiftUI: "This button is separate from the row click"
                        }
                    }
                }
                .navigationTitle("My 2026 tasks")
            }
            .tabItem {
                Image(systemName: "list.bullet")
                Text("Tasks")
            }
            
            // --- TAB 2: PROFILE ---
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
