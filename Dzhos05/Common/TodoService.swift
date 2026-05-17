import Foundation

protocol TodoService {
    associatedtype DatabaseTodo

    func getAll() -> [TodoTask]

    func delete(todo: TodoTask)

    func update(todo: TodoTask)

    func add(todo: TodoTask)

    func convert(_ todo: TodoTask)-> DatabaseTodo

    func convert(databaseTodo: DatabaseTodo)-> TodoTask
}
