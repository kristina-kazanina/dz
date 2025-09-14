
enum PersonError : Error {
    case ageOfTheMinor
    
}

func verifyAge (_ age: UInt) throws -> Bool {
    let ageOfMajority = 18
    if age < ageOfMajority {
        throw PersonError.ageOfTheMinor
    }
    return true
}

print(try verifyAge(20))
