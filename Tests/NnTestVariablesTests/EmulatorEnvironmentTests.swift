import Testing
@testable import NnTestVariables

struct EmulatorEnvironmentTests {
    @Test
    func `Every emulator address is kept`() {
        let environment = [
            "FIRESTORE_EMULATOR_HOST": "127.0.0.1:20000",
            "FIREBASE_AUTH_EMULATOR_HOST": "127.0.0.1:20001",
            "FIREBASE_FUNCTIONS_EMULATOR_HOST": "127.0.0.1:20002"
        ]
        let sut = makeSUT(environment: environment)

        #expect(sut.addresses == environment)
    }

    @Test
    func `Variables that hold no emulator address are left out`() {
        let sut = makeSUT(environment: [
            "PATH": "/usr/bin",
            "FIREBASE_EMULATOR_HUB": "127.0.0.1:20003",
            "FIRESTORE_EMULATOR_HOST_NAME": "firestore"
        ])

        #expect(sut.addresses.isEmpty)
    }
}

// MARK: - SUT
private extension EmulatorEnvironmentTests {
    func makeSUT(environment: [String: String]) -> EmulatorEnvironment {
        return .init(environment: environment)
    }
}
