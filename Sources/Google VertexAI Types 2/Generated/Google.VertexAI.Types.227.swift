import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TFRecordDestination: Hashable, Sendable, JSON.Coded {
        @Named("gcsDestination")
        public var gcsDestination: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination?

        public init(gcsDestination: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination? = nil) {
            self.gcsDestination = gcsDestination
        }
    }
}
