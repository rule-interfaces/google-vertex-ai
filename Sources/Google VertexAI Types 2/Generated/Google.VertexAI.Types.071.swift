import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1IndexPrivateEndpoints: Hashable, Sendable, JSON.Coded {
        @Named("matchGrpcAddress")
        public var matchGrpcAddress: String?
        @Named("pscAutomatedEndpoints")
        public var pscAutomatedEndpoints: [Google.VertexAI.GoogleCloudAiplatformV1PscAutomatedEndpoints]?
        @Named("serviceAttachment")
        public var serviceAttachment: String?

        public init(matchGrpcAddress: String? = nil, pscAutomatedEndpoints: [Google.VertexAI.GoogleCloudAiplatformV1PscAutomatedEndpoints]? = nil, serviceAttachment: String? = nil) {
            self.matchGrpcAddress = matchGrpcAddress
            self.pscAutomatedEndpoints = pscAutomatedEndpoints
            self.serviceAttachment = serviceAttachment
        }
    }
}
