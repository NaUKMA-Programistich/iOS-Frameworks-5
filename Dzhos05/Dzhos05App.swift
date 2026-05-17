import SwiftUI

@main
struct Dzhos05App: App {
    let todoService: any TodoService = CoreDataTodoService()

    var body: some Scene {
        WindowGroup {
            TodoTaskListScreen(todoTasks: [])
        }
    }
}
