//
//  ContentView.swift
//  Bimding Exp
//
//  Created by andy Hazlett on 2/6/26.
//

import SwiftUI

struct Task: Identifiable,Hashable {
    let id = UUID()
    let name: String
}

struct ParentView: View {
    @State private var headerTitle: String = "My Dashboard"
    // 1. The Source of Truth
    @State private var isLightOn: Bool = false
    @State private var volume: Double = 50
    @State private var  tasks = [
        Task(name: "Buy groceries"),
        Task(name: "Walk the dog"),
        Task(name: "Finish SwiftUI project")
    ]
    // 1. New state to track which row is selected
    @State private var selectedTaskId: UUID?
    // 1. Add a State for the color
    @State private var selectedColor: Color = .blue
    
    var body: some View {
        VStack(spacing: 20) {
            // The title now reacts to the TextField
                Text(headerTitle)
                    .font(.largeTitle)
                    .fontWeight(.black)
                    .foregroundColor(selectedColor)
                        
            // 2. Pass the binding to the TextField view
            TitleEditView(title: $headerTitle)
                        
            Divider()
            Text(isLightOn ? "The Light is ON" : "The Light is OFF")
                .font(.largeTitle)
            
            // 2. Pass the state to the child using the '$' prefix
            LightSwitchView(isOn: $isLightOn)
            Divider()
            // 2. Pass the color binding to the new view
            ColorChoiceView(chosenColor: $selectedColor)
                .background(RoundedRectangle(cornerRadius: 10).stroke(selectedColor, lineWidth: 1))
            Divider()
            Text("Volume")
            VolumeSlider(value: $volume)
            Text("main Volume: \(Int(volume))")
            Divider()
            // Show the name of the selected task if one exists
            if let selectedId = selectedTaskId,
                let task = tasks.first(where: { $0.id == selectedId }) {
                    Text("Selected: \(task.name)")
                                .fontWeight(.bold)
                                .foregroundColor(.blue)
                        }
            // 2. Pass the selection binding down
            ListView(tasks: $tasks, selection: $selectedTaskId)
        }
        .padding()
    }
}

struct LightSwitchView: View {
    // 3. The Binding (no initial value here!)
    @Binding var isOn: Bool

    var body: some View {
        // Changing 'isOn' here automatically updates 'isLightOn' in the Parent
        Toggle("Switch", isOn: $isOn)
            .padding()
            .background(Color.secondary.opacity(0.1))
            .cornerRadius(10)
    }
}

struct VolumeSlider: View {
    // 3. The link back to the parent's state
    @Binding var value: Double
    
    var body: some View {
        HStack {
            Image(systemName: "speaker.fill")
            
            // The Slider takes a binding directly
            Slider(value: $value, in: 0...100)
                .accentColor(.blue)
            
            Image(systemName: "speaker.wave.3.fill")
        }
        .padding()
        .background(Capsule().fill(Color.blue.opacity(0.1)))
    }
}

struct ListView: View {
    @Binding var tasks: [Task]
    // 3. New binding for selection
    @Binding var selection: UUID?

    var body: some View {
        // We use the selection initializer here
        List(tasks, selection: $selection) { task in
            HStack {
                Image(systemName: "checkmark.circle")
                Text(task.name)
            }
            // Ensure the tag matches the type of 'selection' (UUID)
            .tag(task.id)
        }
        .listStyle(.plain)
        // Note: Selection often requires an EditButton on iOS to be visible,
        // but you can also trigger it by clicking in certain styles.
    }
}
// 3. Create the Color Picker View
struct ColorChoiceView: View {
    @Binding var chosenColor: Color
    
    var body: some View {
        HStack {
            Image(systemName: "paintpalette.fill")
                .foregroundColor(chosenColor)
            
            // The built-in SwiftUI ColorPicker
            ColorPicker("Theme Color", selection: $chosenColor)
        }
        .padding()
       // .background(RoundedRectangle(cornerRadius: 10).stroke(chosenColor, lineWidth: 1))
    }
}

// 3. The TextField Subview
struct TitleEditView: View {
    @Binding var title: String
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Edit Header")
                .font(.caption)
                .foregroundColor(.secondary)
            
            TextField("Enter title...", text: $title)
                .textFieldStyle(.roundedBorder)
                .submitLabel(.done) // Changes the keyboard 'return' button to 'Done'
        }
        .padding(.horizontal)
    }
}

#Preview {
    ParentView()
}
