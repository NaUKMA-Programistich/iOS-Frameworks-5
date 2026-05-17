import SwiftUI

struct TodoTaskScreen: View {
    @Binding var todoTask: TodoTask

    @State private var showingSheet = false
    @State private var newTodoSubtask: TodoSubtask = TodoSubtask()

    var body: some View {
        VStack {
            Toggle(isOn: $todoTask.isDone) {
                TextField(todoTask.name, text: $todoTask.name)
                    .textFieldStyle(.roundedBorder)
            }
            .toggleStyle(CheckboxStyle())
            DatePicker(selection: $todoTask.dueDate, in: ...Date.now, displayedComponents: .date) {
                Text("Select a date")
            }
        }
        .padding()
        List {
            ForEach($todoTask.subTasks) { $todoSubTask in
                TodoSubTaskView(todoSubTask: $todoSubTask)
            }
            .onDelete(perform: deleteTodo)
        }
        .toolbar {
            ToolbarItem {
                Button(action: {
                    showingSheet = true
                }) {
                    Label("Add Todo SubTask", systemImage: "plus")
                }
            }
        }
        .sheet(isPresented: $showingSheet) {
            ActionTodoSubtaskScreen(
                onSave: {
                    addSubTodo(subtask: newTodoSubtask)
                    newTodoSubtask = TodoSubtask()
                },
                todoSubtask: $newTodoSubtask
            )
        }
    }

    private func deleteTodo(offsets: IndexSet) {
        offsets.forEach { index in
            todoTask.subTasks.remove(at: index)
        }
    }

    private func addSubTodo(subtask: TodoSubtask) {
        showingSheet = false
        todoTask.subTasks.append(subtask)
    }
}


private struct TodoSubTaskView: View {
    @Binding var todoSubTask: TodoSubtask

    var body: some View {
        Toggle(isOn: $todoSubTask.isDone) {
            TextField(todoSubTask.name, text: $todoSubTask.name)
                .textFieldStyle(.roundedBorder)
        }
        .toggleStyle(CheckboxStyle())
    }
}
