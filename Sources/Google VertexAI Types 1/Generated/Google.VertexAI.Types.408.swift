import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PublisherModelCallToActionDeployDeployMetadata: Hashable, Sendable, JSON.Coded {
        public var labels: [String: String]?
        @Named("sampleRequest")
        public var sampleRequest: String?

        public init(labels: [String: String]? = nil, sampleRequest: String? = nil) {
            self.labels = labels
            self.sampleRequest = sampleRequest
        }
    }
}
