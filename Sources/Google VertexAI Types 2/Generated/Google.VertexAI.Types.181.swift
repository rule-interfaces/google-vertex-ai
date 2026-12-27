import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GenerationConfigRoutingConfig: Hashable, Sendable, JSON.Coded {
        @Named("autoMode")
        public var autoMode: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfigRoutingConfigAutoRoutingMode?
        @Named("manualMode")
        public var manualMode: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfigRoutingConfigManualRoutingMode?

        public init(
            autoMode: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfigRoutingConfigAutoRoutingMode? = nil,
            manualMode: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfigRoutingConfigManualRoutingMode? = nil
        ) {
            self.autoMode = autoMode
            self.manualMode = manualMode
        }
    }
}
