import Foundation

// --- 1. 'if' Demo ---
// Demonstrates 'if', 'else if', and 'else' for branching logic.
func demoIf() {
    print("--- 1. 'if' Demo ---")
    let temperature = 25 // Celsius
    
    if temperature > 30 {
        print("It's a hot day!")
    } else if temperature >= 20 {
        print("It's a pleasant day.")
    } else {
        print("It's a bit cold.")
    }
}

// --- 2. 'switch' and 'ranges' Demo ---
// Demonstrates a 'switch' statement and 'ranges' (... for closed, ..< for half-open).
func demoSwitchAndRanges() {
    print("\n--- 2. 'switch' and 'ranges' Demo ---")
    let score = 88
    let grade: String
    
    switch score {
    case 90...100: // Closed range: 90, 91, ..., 100
        grade = "A"
    case 80..<90:  // Half-open range: 80, 81, ..., 89
        grade = "B"
    case 70..<80:
        grade = "C"
    case 60..<80:
        grade = "D"
    default:
        grade = "F"
    }
    
    print("A score of \(score) earns a grade of: \(grade)")
}

// --- 3. 'while' Loop Demo ---
// Demonstrates a 'while' loop, which checks the condition *before*
// each iteration. It might not run at all.
func demoWhile() {
    print("\n--- 3. 'while' Loop Demo ---")
    var countdown = 3
    
    print("Countdown starting:")
    while countdown > 0 {
        print(countdown)
        countdown -= 1 // or countdown = countdown - 1
    }
    print("Lift off!")
}

// --- 4. 'repeat-while' Loop Demo ---
// Demonstrates a 'repeat-while' loop, which runs the code block
// *once*, and *then* checks the condition.
func demoRepeatWhile() {
    print("\n--- 4. 'repeat-while' Loop Demo ---")
    var diceRoll: Int
    
    print("Rolling the dice until we get a 6...")
    repeat {
        // Int.random(in:) is a great way to get a random number
        diceRoll = Int.random(in: 1...6)
        print("You rolled a \(diceRoll)")
    } while diceRoll != 6
    
    print("Success! You rolled a 6.")
}

// --- 5. 'Array' Demo ---
// Demonstrates an 'Array': an ordered collection of items.
func demoArray() {
    print("\n--- 5. 'Array' Demo ---")
    // An array of strings.
    var shoppingList: [String] = ["Eggs", "Milk"]
    
    // Adding an item
    shoppingList.append("Bread")
    print("Full list: \(shoppingList)")
    
    // Accessing by index
    print("The first item is: \(shoppingList[0])")
    
    // Looping through an array
    print("Shopping List:")
    for item in shoppingList {
        print("- \(item)")
    }
}

// --- 6. 'Dictionary' Demo ---
// Demonstrates a 'Dictionary': an unordered collection of key-value pairs.
func demoDictionary() {
    print("\n--- 6. 'Dictionary' Demo ---")
    // A dictionary mapping a 'String' (student ID) to an 'Int' (mark).
    var examScores: [String: Int] = [
        "IT123": 85,
        "IT456": 92
    ]
    
    // Adding or updating a value
    examScores["IT789"] = 78 // Adds a new entry
    examScores["IT123"] = 88 // Updates the existing entry
    
    print("All scores: \(examScores)")
    
    // Accessing a value by key (this returns an Optional!)
    // We'll use 'if let' (see demo 8) to safely unwrap it.
    if let bobsScore = examScores["IT456"] {
        print("IT456's score is \(bobsScore)")
    } else {
        print("IT456 not found.")
    }
}

// --- 7. 'Set' Demo ---
// Demonstrates a 'Set': an unordered collection of *unique* items.
func demoSet() {
    print("\n--- 7. 'Set' Demo ---")
    var attendedStudents: Set<String> = ["Alice", "Bob", "Charlie"]
    
    print("Initial set: \(attendedStudents)")
    
    // 'insert' automatically handles duplicates.
    attendedStudents.insert("Alice") // This will be ignored
    attendedStudents.insert("David") // This will be added
    
    print("Final set: \(attendedStudents)") // Note: Order is not guaranteed!
    
    // Check for membership
    if attendedStudents.contains("Bob") {
        print("Bob was present.")
    }
}

// --- 8. 'Optionals' Demo ---
// Demonstrates 'Optionals', which handle the presence or absence of a
// value (a value or 'nil').
func demoOptionals() {
    print("\n--- 8. 'Optionals' Demo ---")
    
    // The 'Int(String)' function returns an 'Int?', an "Optional Int".
    // It's 'nil' if the string can't be converted.
    let possibleNumberString = "123"
    let impossibleNumberString = "abc"

    // Method 1: 'if let' (Safe Unwrapping)
    // This is the most common way to handle an optional.
    print("Testing 'if let' with '\(possibleNumberString)':")
    if let number = Int(possibleNumberString) {
        // This block only runs if 'Int(possibleNumberString)' was NOT nil.
        // 'number' is a regular 'Int' (unwrapped).
        print("  Success! The number is \(number).")
    } else {
        // This block runs if the value was 'nil'.
        print("  Failed to convert.")
    }
    
    print("Testing 'if let' with '\(impossibleNumberString)':")
    if let number = Int(impossibleNumberString) {
        print("  Success! The number is \(number).")
    } else {
        print("  Failed to convert. '\(impossibleNumberString)' is not a number.")
    }
    
    // Method 2: 'guard let' (Early Exit)
    // 'guard' is best used at the start of a function to "guard" it.
    print("Testing 'guard let' with a helper function:")
    printNumber(from: "456")
    printNumber(from: "xyz")
}

// Helper function for the 'guard let' demo.
func printNumber(from text: String) {
    // 'guard' checks the condition. If it fails (is nil),
    // it *must* exit the current scope (the 'return').
    guard let number = Int(text) else {
        print("  '\(text)' is not a valid number. Exiting function.")
        return
    }
    
    // If the 'guard' passes, 'number' is unwrapped and
    // available for the rest of the function.
    print("  '\(text)' was converted to \(number).")
}


// --- Run all the demo functions ---
demoIf()
demoSwitchAndRanges()
demoWhile()
demoRepeatWhile()
demoArray()
demoDictionary()
demoSet()
demoOptionals()
