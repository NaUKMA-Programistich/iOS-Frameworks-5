import Foundation
import RealmSwift

final class RealmTodoTask: Object {
    @Persisted(primaryKey: true) var id: UUID
    @Persisted var name: String
    @Persisted var isDone: Bool
    @Persisted var dueDate: Date
    @Persisted var subtasks: List<RealmTodoSubtask>
}
final class RealmTodoSubtask: Object {
    @Persisted(primaryKey: true) var id: UUID
    @Persisted var name: String
    @Persisted var isDone: Bool
}
