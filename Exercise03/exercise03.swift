// Exercise 3 - Optionals

var firstName: String? = "Mithila"
var lastName: String? = "Madhara"

// Force unwrap
print("Full name: \(firstName!) \(lastName!)")

// Optional binding
var first: String? = "Mithila"
var last: String? = nil

if let f = first {
    print("First name is \(f)")
} else {
    print("First name was nil")
}

if let l = last {
    print("Last name is \(l)")
} else {
    print("Last name was nil")
}

