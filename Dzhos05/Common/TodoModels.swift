import Foundation

struct TodoTask: Identifiable, Equatable {
    static func == (lhs: TodoTask, rhs: TodoTask) -> Bool {
        return lhs.id == rhs.id
        && lhs.isDone == rhs.isDone
        && lhs.subTasks == rhs.subTasks
        && lhs.name == rhs.name
        && lhs.dueDate == rhs.dueDate

    }

    let id: UUID
    var name: String
    var isDone: Bool
    var dueDate: Date
    var subTasks: [TodoSubtask]

    static func getRandomTask() -> TodoTask {
        TodoTask(id: UUID(), name: UUID().uuidString, isDone: Bool.random(), dueDate: Date(), subTasks: [])
    }

    init(id: UUID, name: String, isDone: Bool, dueDate: Date, subTasks: Array<TodoSubtask>) {
        self.id = id
        self.name = name
        self.isDone = isDone
        self.dueDate = dueDate
        self.subTasks = subTasks
    }

    init() {
        self.id = UUID()
        self.name = ""
        self.dueDate = Date()
        self.isDone = false
        self.subTasks = []
    }
}

struct TodoSubtask: Identifiable, Equatable {
    let id: UUID
    var name: String
    var isDone: Bool

    init(id: UUID, name: String, isDone: Bool) {
        self.id = id
        self.name = name
        self.isDone = isDone
    }

    init() {
        self.id = UUID()
        self.name = ""
        self.isDone = false
    }
}
