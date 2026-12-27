import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CustomJobSpec: Hashable, Sendable, JSON.Coded {
        @Named("baseOutputDirectory")
        public var baseOutputDirectory: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination?
        @Named("enableDashboardAccess")
        public var enableDashboardAccess: Bool?
        @Named("enableWebAccess")
        public var enableWebAccess: Bool?
        public var experiment: String?
        @Named("experimentRun")
        public var experimentRun: String?
        public var models: [String]?
        public var network: String?
        @Named("persistentResourceId")
        public var persistentResourceId: String?
        @Named("protectedArtifactLocationId")
        public var protectedArtifactLocationId: String?
        @Named("pscInterfaceConfig")
        public var pscInterfaceConfig: Google.VertexAI.GoogleCloudAiplatformV1PscInterfaceConfig?
        @Named("reservedIpRanges")
        public var reservedIpRanges: [String]?
        public var scheduling: Google.VertexAI.GoogleCloudAiplatformV1Scheduling?
        @Named("serviceAccount")
        public var serviceAccount: String?
        public var tensorboard: String?
        @Named("workerPoolSpecs")
        public var workerPoolSpecs: [Google.VertexAI.GoogleCloudAiplatformV1WorkerPoolSpec]?

        public init(
            baseOutputDirectory: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination? = nil,
            enableDashboardAccess: Bool? = nil,
            enableWebAccess: Bool? = nil,
            experiment: String? = nil,
            experimentRun: String? = nil,
            models: [String]? = nil,
            network: String? = nil,
            persistentResourceId: String? = nil,
            protectedArtifactLocationId: String? = nil,
            pscInterfaceConfig: Google.VertexAI.GoogleCloudAiplatformV1PscInterfaceConfig? = nil,
            reservedIpRanges: [String]? = nil,
            scheduling: Google.VertexAI.GoogleCloudAiplatformV1Scheduling? = nil,
            serviceAccount: String? = nil,
            tensorboard: String? = nil,
            workerPoolSpecs: [Google.VertexAI.GoogleCloudAiplatformV1WorkerPoolSpec]? = nil
        ) {
            self.baseOutputDirectory = baseOutputDirectory
            self.enableDashboardAccess = enableDashboardAccess
            self.enableWebAccess = enableWebAccess
            self.experiment = experiment
            self.experimentRun = experimentRun
            self.models = models
            self.network = network
            self.persistentResourceId = persistentResourceId
            self.protectedArtifactLocationId = protectedArtifactLocationId
            self.pscInterfaceConfig = pscInterfaceConfig
            self.reservedIpRanges = reservedIpRanges
            self.scheduling = scheduling
            self.serviceAccount = serviceAccount
            self.tensorboard = tensorboard
            self.workerPoolSpecs = workerPoolSpecs
        }
    }
}
