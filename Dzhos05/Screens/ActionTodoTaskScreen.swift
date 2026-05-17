import SwiftUI


struct ActionTodoTaskScreen: View {
    let onSave: () -> Void
    @Binding var todoTask: TodoTask
    @State var newSubTask: TodoSubtask = TodoSubtask()

    var body: some View {
        VStack {
            Text("Action Todo")
            Toggle(isOn: $todoTask.isDone) {
                TextField(todoTask.name, text: $todoTask.name)
                    .textFieldStyle(.roundedBorder)
            }
            .toggleStyle(CheckboxStyle())
            DatePicker(selection: $todoTask.dueDate, in: ...Date.now, displayedComponents: .date) {
                Text("Select a date")
            }
            ForEach($todoTask.subTasks) { $subTask in
                Toggle(isOn: $subTask.isDone) {
                    TextField(subTask.name, text: $subTask.name)
                        .textFieldStyle(.roundedBorder)
                }
                .toggleStyle(CheckboxStyle())
            }
            .onDelete { indexSet in
                indexSet.forEach {
                    todoTask.subTasks.remove(at: $0)
                }
            }
            Toggle(isOn: $newSubTask.isDone) {
                TextField(newSubTask.name, text: $newSubTask.name)
                    .textFieldStyle(.roundedBorder)
            }
            .toggleStyle(CheckboxStyle())
            Button("Add Item") {
                todoTask.subTasks.append(newSubTask)
                newSubTask = TodoSubtask()
            }
            Spacer()
            Button("Save", action: onSave)
        }
        .padding()
    }
}

private func noop() {}

#Preview {
    ActionTodoTaskScreen(
        onSave: noop,
        todoTask: .constant(TodoTask.getRandomTask())
    )
}
