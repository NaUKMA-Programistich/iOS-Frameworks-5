import SwiftUI

struct ActionTodoSubtaskScreen: View {
    let onSave: () -> Void
    @Binding var todoSubtask: TodoSubtask

    var body: some View {
        VStack {
            Text("Action Todo Sub")
            Toggle(isOn: $todoSubtask.isDone) {
                TextField(todoSubtask.name, text: $todoSubtask.name)
                    .textFieldStyle(.roundedBorder)
            }
            .toggleStyle(CheckboxStyle())
            Spacer()
            Button("Save", action: onSave)
        }
        .padding()
    }
}
