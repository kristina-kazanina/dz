func getTextSize(_ text: String, complition: (_ length: Int) -> Void) {
    complition(text.count)
}

getTextSize("Hello, World!") { length in
    print(length)
}
