import Foundation
import HealthKit
import Combine

/// Manages all HealthKit interactions — step reading, permissions, background delivery
final class HealthKitManager: ObservableObject {
    static let shared = HealthKitManager()
    
    private let healthStore = HKHealthStore()
    private let stepType = HKQuantityType.quantityType(forIdentifier: .stepCount)!
    
    @Published var isAuthorized: Bool = false
    @Published var todaySteps: Int = 0
    @Published var lastSyncDate: Date?
    
    private init() {}
    
    // MARK: - Availability
    
    var isHealthKitAvailable: Bool {
        HKHealthStore.isHealthDataAvailable()
    }
    
    // MARK: - Authorization
    
    /// Request read access to step count data
    func requestAuthorization() async throws {
        guard isHealthKitAvailable else {
            throw BTHealthError.notAvailable
        }
        
        let typesToRead: Set<HKObjectType> = [stepType]
        
        try await healthStore.requestAuthorization(toShare: [], read: typesToRead)
        
        await MainActor.run {
            self.isAuthorized = true
        }
    }
    
    // MARK: - Fetch Today's Steps
    
    /// Fetches the total step count for today from HealthKit
    func fetchTodaySteps() async throws -> Int {
        let now = Date()
        let startOfDay = Calendar.current.startOfDay(for: now)
        
        let predicate = HKQuery.predicateForSamples(
            withStart: startOfDay,
            end: now,
            options: .strictStartDate
        )
        
        let steps = try await fetchStepCount(predicate: predicate)
        
        await MainActor.run {
            self.todaySteps = steps
            self.lastSyncDate = Date()
        }
        
        return steps
    }
    
    // MARK: - Fetch Steps for Date Range
    
    /// Fetches step count for a specific date
    func fetchSteps(for date: Date) async throws -> Int {
        let calendar = Calendar.current
        let startOfDay = calendar.startOfDay(for: date)
        guard let endOfDay = calendar.date(byAdding: .day, value: 1, to: startOfDay) else {
            throw BTHealthError.invalidDate
        }
        
        let predicate = HKQuery.predicateForSamples(
            withStart: startOfDay,
            end: endOfDay,
            options: .strictStartDate
        )
        
        return try await fetchStepCount(predicate: predicate)
    }
    
    /// Fetches daily step counts for the past N days
    func fetchDailySteps(days: Int) async throws -> [Date: Int] {
        let calendar = Calendar.current
        let now = Date()
        guard let startDate = calendar.date(byAdding: .day, value: -(days - 1), to: calendar.startOfDay(for: now)) else {
            throw BTHealthError.invalidDate
        }
        
        return try await withCheckedThrowingContinuation { continuation in
            let predicate = HKQuery.predicateForSamples(
                withStart: startDate,
                end: now,
                options: .strictStartDate
            )
            
            let query = HKStatisticsCollectionQuery(
                quantityType: stepType,
                quantitySamplePredicate: predicate,
                options: .cumulativeSum,
                anchorDate: startDate,
                intervalComponents: DateComponents(day: 1)
            )
            
            query.initialResultsHandler = { _, results, error in
                if let error = error {
                    continuation.resume(throwing: error)
                    return
                }
                
                var dailySteps: [Date: Int] = [:]
                
                results?.enumerateStatistics(from: startDate, to: now) { statistics, _ in
                    let steps = statistics.sumQuantity()?.doubleValue(for: .count()) ?? 0
                    let day = calendar.startOfDay(for: statistics.startDate)
                    dailySteps[day] = Int(steps)
                }
                
                continuation.resume(returning: dailySteps)
            }
            
            healthStore.execute(query)
        }
    }
    
    // MARK: - Private Helpers
    
    private func fetchStepCount(predicate: NSPredicate) async throws -> Int {
        try await withCheckedThrowingContinuation { continuation in
            let query = HKStatisticsQuery(
                quantityType: stepType,
                quantitySamplePredicate: predicate,
                options: .cumulativeSum
            ) { _, statistics, error in
                if let error = error {
                    continuation.resume(throwing: error)
                    return
                }
                
                let steps = statistics?.sumQuantity()?.doubleValue(for: .count()) ?? 0
                continuation.resume(returning: Int(steps))
            }
            
            healthStore.execute(query)
        }
    }
    
    // MARK: - Background Delivery (call from AppDelegate)
    
    /// Enable background delivery for step updates
    func enableBackgroundDelivery() {
        guard isHealthKitAvailable else { return }
        
        healthStore.enableBackgroundDelivery(
            for: stepType,
            frequency: .hourly
        ) { success, error in
            if let error = error {
                print("[HealthKit] Background delivery error: \(error.localizedDescription)")
            } else if success {
                print("[HealthKit] Background delivery enabled")
            }
        }
    }
}

// MARK: - Errors

enum BTHealthError: LocalizedError {
    case notAvailable
    case invalidDate
    case authorizationDenied
    
    var errorDescription: String? {
        switch self {
        case .notAvailable:
            return "HealthKit is not available on this device."
        case .invalidDate:
            return "Invalid date range for step query."
        case .authorizationDenied:
            return "HealthKit authorization was denied."
        }
    }
}
