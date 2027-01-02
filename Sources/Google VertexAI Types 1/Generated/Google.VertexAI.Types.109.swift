import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PrivateEndpoints: Hashable, Sendable, JSON.Coded {
        @Named("explainHttpUri")
        public var explainHttpUri: String?
        @Named("healthHttpUri")
        public var healthHttpUri: String?
        @Named("predictHttpUri")
        public var predictHttpUri: String?
        @Named("serviceAttachment")
        public var serviceAttachment: String?

        public init(explainHttpUri: String? = nil, healthHttpUri: String? = nil, predictHttpUri: String? = nil, serviceAttachment: String? = nil) {
            self.explainHttpUri = explainHttpUri
            self.healthHttpUri = healthHttpUri
            self.predictHttpUri = predictHttpUri
            self.serviceAttachment = serviceAttachment
        }
    }
}
