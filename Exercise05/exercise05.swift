// Exercise 5 - Weighted GPA Calculator

// Each student will have 4 GPAs for 4 years
// Weighting: Year1 = 0%, Year2 = 20%, Year3 = 30%, Year4 = 50%

struct Student {
    var name: String
    var gpas: [Double]
}

// Function to calculate weighted GPA
func calculateWGPA(for gpas: [Double]) -> Double {
    if gpas.count != 4 { return 0.0 }
    let wgpa = (gpas[0] * 0.0) + (gpas[1] * 0.2) + (gpas[2] * 0.3) + (gpas[3] * 0.5)
    return Double(round(100 * wgpa) / 100)
}

// Function to determine class based on SLIIT's rules
func determineClass(for wgpa: Double) -> String {
    switch wgpa {
    case 3.70...4.00: return "First Class"
    case 3.30..<3.70: return "Second Upper"
    case 3.00..<3.30: return "Second Lower"
    case 2.00..<3.00: return "Pass"
    default: return "Fail"
    }
}

// Input multiple students
var students: [Student] = []

print("Enter number of students:")
if let input = readLine(), let numberOfStudents = Int(input) {
    for i in 1...numberOfStudents {
        print("\nEnter name of student \(i):")
        let name = readLine() ?? "Unknown"

        var gpas: [Double] = []
        for year in 1...4 {
            print("Enter GPA for Year \(year):")
            if let gpaInput = readLine(), let gpa = Double(gpaInput) {
                gpas.append(gpa)
            } else {
                print("Invalid input, defaulting to 0.0")
                gpas.append(0.0)
            }
        }

        let student = Student(name: name, gpas: gpas)
        students.append(student)
    }

    print("\n--- Results ---")
    for student in students {
        let wgpa = calculateWGPA(for: student.gpas)
        let classification = determineClass(for: wgpa)
        print("\nStudent: \(student.name)")
        print("WGPA: \(wgpa)")
        print("Class: \(classification)")
    }

} else {
    print("Invalid number of students.")
}

