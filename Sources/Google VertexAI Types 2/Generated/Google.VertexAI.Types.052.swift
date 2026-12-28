public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureViewFeatureRegistrySource: Hashable, Sendable, JSON.Coded {
        @Named("featureGroups")
        public var featureGroups: [Google.VertexAI.GoogleCloudAiplatformV1FeatureViewFeatureRegistrySourceFeatureGroup]?
        @Named("projectNumber")
        public var projectNumber: Coder::Coder.Text<Int64>?

        public init(featureGroups: [Google.VertexAI.GoogleCloudAiplatformV1FeatureViewFeatureRegistrySourceFeatureGroup]? = nil, projectNumber: Coder::Coder.Text<Int64>? = nil) {
            self.featureGroups = featureGroups
            self.projectNumber = projectNumber
        }
    }
}
