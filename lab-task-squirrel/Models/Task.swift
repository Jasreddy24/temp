//
//  Task.swift
//  lab-task-squirrel
//
//  Created by Charlie Hieger on 11/15/22.
//

import UIKit
import CoreLocation

class Task {
    let title: String
    let description: String
    var image: UIImage?
    var imageLocation: CLLocation?
    var isComplete: Bool {
        image != nil
    }

    init(title: String, description: String) {
        self.title = title
        self.description = description
    }

    func set(_ image: UIImage, with location: CLLocation) {
        self.image = image
        self.imageLocation = location
    }
}

extension Task {
    static var mockedTasks: [Task] {
        return [
            Task(title: "Buy Groceries from walmart",
                 description: "Purchase milk, curd, and fruits from Walmart. Don't forget to check for any ongoing discounts or offers on dairy products and fresh fruits"),
            Task(title: "Pickup order at Starbucks",
                 description: "Pick up your order from Starbucks at 5:00 PM. Be on time!"),
            Task(title: "Prepare Pre-Workout Meal",
                 description: "Prepare a nutritious pre-workout meal for the evening gym session."),
            Task(title: "Pay Electricity Bill", description: "Pay the electricity bill using your Bank of America credit card. Verify the amount and due date to avoid any late fees")]
    }
}
