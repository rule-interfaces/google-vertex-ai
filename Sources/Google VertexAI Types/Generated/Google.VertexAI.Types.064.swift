import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FetchFeatureValuesResponse: Hashable, Sendable, JSON.Coded {
        @Named("dataKey")
        public var dataKey: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDataKey?
        @Named("keyValues")
        public var keyValues: Google.VertexAI.GoogleCloudAiplatformV1FetchFeatureValuesResponseFeatureNameValuePairList?
        @Named("protoStruct")
        public var protoStruct: [String: JSON]?

        public init(
            dataKey: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDataKey? = nil,
            keyValues: Google.VertexAI.GoogleCloudAiplatformV1FetchFeatureValuesResponseFeatureNameValuePairList? = nil,
            protoStruct: [String: JSON]? = nil
        ) {
            self.dataKey = dataKey
            self.keyValues = keyValues
            self.protoStruct = protoStruct
        }
    }
}
