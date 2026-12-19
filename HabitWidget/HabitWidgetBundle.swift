//
//  HabitWidgetBundle.swift
//  HabitWidget
//
//  Created by Lika Demetrashvili on 12/16/26.
//

import WidgetKit
import SwiftUI

@main
struct HabitWidgetBundle: WidgetBundle {
    var body: some Widget {
        HabitWidget()
        HabitWidgetControl()
    }
}
