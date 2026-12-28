import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelBaseModelSource: Hashable, Sendable, JSON.Coded {
        @Named("genieSource")
        public var genieSource: Google.VertexAI.GoogleCloudAiplatformV1GenieSource?
        @Named("modelGardenSource")
        public var modelGardenSource: Google.VertexAI.GoogleCloudAiplatformV1ModelGardenSource?

        public init(genieSource: Google.VertexAI.GoogleCloudAiplatformV1GenieSource? = nil, modelGardenSource: Google.VertexAI.GoogleCloudAiplatformV1ModelGardenSource? = nil) {
            self.genieSource = genieSource
            self.modelGardenSource = modelGardenSource
        }
    }
}
