import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GoogleMaps: Hashable, Sendable, JSON.Coded {
        @Named("enableWidget")
        public var enableWidget: Bool?
        @Named("groundingTypes")
        public var groundingTypes: Google.VertexAI.GoogleCloudAiplatformV1GoogleMapsGroundingTypes?

        public init(enableWidget: Bool? = nil, groundingTypes: Google.VertexAI.GoogleCloudAiplatformV1GoogleMapsGroundingTypes? = nil) {
            self.enableWidget = enableWidget
            self.groundingTypes = groundingTypes
        }
    }
}
