import Foundation
import RealmSwift


class RealmTodoService: TodoService {
    static let shared = RealmTodoService()

    typealias DatabaseTodo = RealmTodoTask

    let realm: Realm

    init() {
        guard let realm = try? Realm() else { fatalError("Unresolved error when create Realm") }
        self.realm = realm
    }

    func getAll() -> [TodoTask] {
        return realm.objects(RealmTodoTask.self).map { convert(databaseTodo: $0) }
    }
    
    func delete(todo: TodoTask) {
        if let objectToDelete = realm.object(ofType: RealmTodoTask.self, forPrimaryKey: todo.id) {
            do {
                try realm.write {
                    realm.delete(objectToDelete)
                }
            } catch {
                print("#delete realm \(error)")
            }
        }
        else {
            print("Object not found or already deleted.")
        }
    }
    
    func update(todo: TodoTask) {
        do {
            try realm.write {
                realm.add(convert(todo), update: .modified)
            }
        } catch {
            print("#update realm \(error)")
        }
    }
    
    func add(todo: TodoTask) {
        do {
            try realm.write {
                realm.add(convert(todo))
            }
        } catch {
            print("#add realm \(error)")
        }
    }
    
    func convert(_ todo: TodoTask) -> RealmTodoTask {
        let realmTodoTask = RealmTodoTask()
        realmTodoTask.id = todo.id
        realmTodoTask.name = todo.name
        realmTodoTask.dueDate = todo.dueDate
        realmTodoTask.isDone = todo.isDone

        let realmTodoSubtasks = List<RealmTodoSubtask>()
        todo.subTasks.forEach {
            let realmTodoSubtask = RealmTodoSubtask()
            realmTodoSubtask.id = $0.id
            realmTodoSubtask.name = $0.name
            realmTodoSubtask.isDone = $0.isDone
            realmTodoSubtasks.append(realmTodoSubtask)
        }
        realmTodoTask.subtasks = realmTodoSubtasks
        return realmTodoTask
    }
    
    func convert(databaseTodo: RealmTodoTask) -> TodoTask {
        return TodoTask(
            id: databaseTodo.id,
            name: databaseTodo.name,
            isDone: databaseTodo.isDone,
            dueDate: databaseTodo.dueDate,
            subTasks: databaseTodo.subtasks.map {
                TodoSubtask(
                    id: $0.id,
                    name: $0.name,
                    isDone: $0.isDone
                )
            }
        )
    }
}
