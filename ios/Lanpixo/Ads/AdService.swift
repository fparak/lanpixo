import SwiftUI

/// Temporary ad-free release. No advertising or consent SDK is linked.
/// Keep the local ledger to preserve earned credits and recover interrupted checks.
enum AdConfiguration {
    static let enabled = false
    static let testMode = false
}

@MainActor final class AdService: ObservableObject {
    @Published private(set) var credits = 0
    let canRequest = false
    let privacyRequired = false
    let busy = false
    let message = ""
    private var ledger = AdCreditLedger()
    private let defaults: UserDefaults

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        if let data = defaults.data(forKey: "adCreditLedger"),
           let saved = try? JSONDecoder().decode(AdCreditLedger.self, from: data) { ledger = saved }
        ledger.finish(completed: false)
        persist()
    }
    private func persist() {
        if let data = try? JSONEncoder().encode(ledger) { defaults.set(data, forKey: "adCreditLedger") }
        credits = ledger.balance
    }
    func reserveCredit() -> Bool { let result = ledger.reserve(); persist(); return result }
    func finishCredit(completed: Bool) { ledger.finish(completed: completed); persist() }
    func start() {}
    func updateConsent() {}
    func privacyOptions() {}
    func setNetworkBusy(_ active: Bool) {}
    func resume() {}
    func completedScan() {}
    func leaveResults() {}
    func watchReward() {}
    func showTestInterstitial() {}
}

struct AdBannerSlot: View {
    @ObservedObject var ads: AdService
    var body: some View { EmptyView() }
}
