import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SpecialistPool: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        public var name: String?
        @Named("pendingDataLabelingJobs")
        public var pendingDataLabelingJobs: [String]?
        @Named("specialistManagerEmails")
        public var specialistManagerEmails: [String]?
        @Named("specialistManagersCount")
        public var specialistManagersCount: Int32?
        @Named("specialistWorkerEmails")
        public var specialistWorkerEmails: [String]?

        public init(
            displayName: String? = nil,
            name: String? = nil,
            pendingDataLabelingJobs: [String]? = nil,
            specialistManagerEmails: [String]? = nil,
            specialistManagersCount: Int32? = nil,
            specialistWorkerEmails: [String]? = nil
        ) {
            self.displayName = displayName
            self.name = name
            self.pendingDataLabelingJobs = pendingDataLabelingJobs
            self.specialistManagerEmails = specialistManagerEmails
            self.specialistManagersCount = specialistManagersCount
            self.specialistWorkerEmails = specialistWorkerEmails
        }
    }
}
