import Foundation
import CoreData

class CoreDataTodoService: TodoService {
    static let shared = CoreDataTodoService()

    typealias DatabaseTodo = CDTodoTask

    private let container: NSPersistentContainer
    private let context: NSManagedObjectContext

    init() {
        container = NSPersistentContainer(name: "CoreDataModel")
        container.loadPersistentStores(completionHandler: { (storeDescription, error) in
            if let error = error as NSError? {
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        })
        self.context = container.viewContext
    }

    private func saveContext () {
        guard self.context.hasChanges else { return }
        do {
            try self.context.save()
        } catch {
            print("#saveContext cd \(error)")
        }
    }

    private func write(_ internalAction: (NSManagedObjectContext) -> Void = { _ in }) {
        internalAction(self.context)
        self.saveContext()
    }


    func getAll() -> [TodoTask] {
        guard let databaseTodos = try? self.context.fetch(CDTodoTask.fetchRequest()) as? [CDTodoTask] else {
            return []
        }
        return databaseTodos.map(convert)
    }

    func delete(todo: TodoTask) {
        write { context in
            let fetch: NSFetchRequest<CDTodoTask> = CDTodoTask.fetchRequest()
            fetch.predicate = NSPredicate(format: "id = %@", todo.id as CVarArg)
            guard let results = try? context.fetch(fetch) else {
                return
            }
            for object in results {
                context.delete(object)
            }
        }
    }

    func update(todo: TodoTask) {
        write { context in
            let fetch: NSFetchRequest<CDTodoTask> = CDTodoTask.fetchRequest()
            fetch.predicate = NSPredicate(format: "id = %@", todo.id as CVarArg)
            let results = try? context.fetch(fetch)
        }
    }

    func add(todo: TodoTask) {
        write { _ in
            let _ = convert(todo)
        }
    }

    func convert(_ todo: TodoTask) -> CDTodoTask {
        let dbTodo = CDTodoTask(usedContext: self.context)
        dbTodo.id = todo.id
        dbTodo.dueDate = todo.dueDate
        dbTodo.name = todo.name
        dbTodo.isDone = todo.isDone

        let subTasks = NSSet()
        todo.subTasks.forEach {
            let dbTodoSub = CDTodoSubtasks(usedContext: self.context)
            dbTodoSub.id = $0.id
            dbTodoSub.name = $0.name
            dbTodoSub.isDone = $0.isDone
            subTasks.adding(dbTodoSub)
        }
        dbTodo.subtasks = subTasks
        return dbTodo
    }

    func convert(databaseTodo: CDTodoTask) -> TodoTask {
        return TodoTask(
            id: databaseTodo.id ?? UUID(),
            name: databaseTodo.name ?? UUID().uuidString,
            isDone: databaseTodo.isDone,
            dueDate: databaseTodo.dueDate ?? Date(),
            subTasks: databaseTodo.subtasks?.compactMap {
                guard let subTask = $0 as? CDTodoSubtasks else { return nil }
                return TodoSubtask(
                    id: subTask.id ?? UUID(),
                    name: subTask.name ?? UUID().uuidString,
                    isDone: subTask.isDone
                )
            } ?? []
        )
    }
}

public extension NSManagedObject {

    convenience init(usedContext: NSManagedObjectContext) {
        let name = String(describing: type(of: self))
        let entity = NSEntityDescription.entity(forEntityName: name, in: usedContext)!
        self.init(entity: entity, insertInto: usedContext)
    }

}
