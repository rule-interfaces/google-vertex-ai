import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EventMetadata: Hashable, Sendable, JSON.Coded {
        public var branch: String?
        @Named("customMetadata")
        public var customMetadata: [String: JSON]?
        @Named("groundingMetadata")
        public var groundingMetadata: Google.VertexAI.GoogleCloudAiplatformV1GroundingMetadata?
        @Named("inputTranscription")
        public var inputTranscription: Google.VertexAI.GoogleCloudAiplatformV1Transcription?
        public var interrupted: Bool?
        @Named("longRunningToolIds")
        public var longRunningToolIds: [String]?
        @Named("outputTranscription")
        public var outputTranscription: Google.VertexAI.GoogleCloudAiplatformV1Transcription?
        public var partial: Bool?
        @Named("turnComplete")
        public var turnComplete: Bool?

        public init(
            branch: String? = nil,
            customMetadata: [String: JSON]? = nil,
            groundingMetadata: Google.VertexAI.GoogleCloudAiplatformV1GroundingMetadata? = nil,
            inputTranscription: Google.VertexAI.GoogleCloudAiplatformV1Transcription? = nil,
            interrupted: Bool? = nil,
            longRunningToolIds: [String]? = nil,
            outputTranscription: Google.VertexAI.GoogleCloudAiplatformV1Transcription? = nil,
            partial: Bool? = nil,
            turnComplete: Bool? = nil
        ) {
            self.branch = branch
            self.customMetadata = customMetadata
            self.groundingMetadata = groundingMetadata
            self.inputTranscription = inputTranscription
            self.interrupted = interrupted
            self.longRunningToolIds = longRunningToolIds
            self.outputTranscription = outputTranscription
            self.partial = partial
            self.turnComplete = turnComplete
        }
    }
}
