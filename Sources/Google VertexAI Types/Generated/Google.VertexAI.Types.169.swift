import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AutoraterConfig: Hashable, Sendable, JSON.Coded {
        @Named("autoraterModel")
        public var autoraterModel: String?
        @Named("flipEnabled")
        public var flipEnabled: Bool?
        @Named("generationConfig")
        public var generationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig?
        @Named("samplingCount")
        public var samplingCount: Int32?

        @inline(never)
        public init(autoraterModel: String? = nil, flipEnabled: Bool? = nil, generationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig? = nil, samplingCount: Int32? = nil) {
            self.autoraterModel = autoraterModel
            self.flipEnabled = flipEnabled
            self.generationConfig = generationConfig
            self.samplingCount = samplingCount
        }
    }
}
