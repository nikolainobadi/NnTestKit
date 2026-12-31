/// The Firebase emulator addresses in a process's environment, such as `FIRESTORE_EMULATOR_HOST`.
package struct EmulatorEnvironment {
    private let environment: [String: String]

    package init(environment: [String: String]) {
        self.environment = environment
    }
}

// MARK: - Addresses
package extension EmulatorEnvironment {
    /// Every variable that holds an emulator's address, with its name and value unchanged.
    var addresses: [String: String] {
        return environment.filter { $0.key.hasSuffix("_EMULATOR_HOST") }
    }
}
