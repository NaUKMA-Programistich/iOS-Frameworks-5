import SwiftUI

struct TodoTaskListScreen: View {
//    private let database = RealmTodoService.shared
    private let database = CoreDataTodoService.shared
    @State var todoTasks: [TodoTask]

    @State private var showingSheet = false
    @State private var isLoading = true
    @State private var newTodoTask: TodoTask = TodoTask()

    var body: some View {
        if isLoading {
            ProgressView()
                .onAppear {
                    print("#onAppear")
                    self.todoTasks = database.getAll()
                    isLoading = false
                }
        }
        else {
            NavigationView {
                List {
                    ForEach($todoTasks) { $todoTask in
                        NavigationLink {
                            TodoTaskScreen(todoTask: $todoTask)
                        } label: {
                            TodoTaskView(todoTask: $todoTask)
                        }
                    }
                    .onDelete(perform: deleteTodoTask)
                }
                .toolbar {
                    ToolbarItem {
                        Button(action: { showingSheet = true }) {
                            Label("Add Todo Task", systemImage: "plus")
                        }
                    }
                }
            }
            .sheet(isPresented: $showingSheet) {
                ActionTodoTaskScreen(
                    onSave: {
                        addTodoTask(todoTask: newTodoTask)
                        newTodoTask = TodoTask()
                    },
                    todoTask: $newTodoTask
                )
            }
            .onChange(of: todoTasks) { todos in
                print("test")
                todos.forEach(updateTodoTask)
            }
        }
    }

    private func deleteTodoTask(offsets: IndexSet) {
        offsets.forEach { index in
            let todo = todoTasks[index]
            database.delete(todo: todo)
            todoTasks.remove(at: index)
        }
    }

    private func addTodoTask(todoTask: TodoTask) {
        showingSheet = false
        database.add(todo: todoTask)
        todoTasks.append(todoTask)
    }

    private func updateTodoTask(todoTask: TodoTask) {
        database.update(todo: todoTask)
        self.todoTasks = database.getAll()
    }
}

private struct TodoTaskView: View {
    @Binding var todoTask: TodoTask

    var body: some View {
        Toggle(isOn: $todoTask.isDone) {
            Text(todoTask.name)
        }
        .toggleStyle(CheckboxStyle())
    }
}
