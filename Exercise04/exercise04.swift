// Exercise 4 - Student Average Marks

print("Enter Student ID:")
let studentID = readLine()

if let id = studentID, !id.isEmpty {

    var total = 0.0
    var count = 0.0

    print("Enter marks one by one (type -999 to stop):")

    while true {
        if let input = readLine(), let mark = Double(input) {
            if mark == -999 {
                break
            }
            total += mark
            count += 1
        } else {
            print("Invalid input, please enter a number.")
        }
    }

    if count > 0 {
        let average = total / count
        let roundedAverage = Double(Int(average * 100 + 0.5)) / 100
        print("\nStudent ID: \(id)")
        print("Average Marks: \(roundedAverage)")
    } else {
        print("No marks entered for student \(id).")
    }

} else {
    print("Invalid Student ID.")
}
