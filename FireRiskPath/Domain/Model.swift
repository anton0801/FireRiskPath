import Foundation

struct Risk: Identifiable, Codable {
    let id: UUID = UUID()
    var title: String
    var category: String
    var date: Date
    var riskLevel: String
    var notes: String
    var status: String // "Pending" or "Completed"
    var outcome: String? // "Success", "Neutral", "Failure"
    var learn: String?
}

let categories = ["Career", "Finance", "Social", "Health", "Personal"]
let riskLevels = ["Low", "Medium", "High"]
