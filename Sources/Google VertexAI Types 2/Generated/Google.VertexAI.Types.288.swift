import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FunctionCall: Hashable, Sendable, JSON.Coded {
        public var args: [String: JSON]?
        public var id: String?
        public var name: String?
        @Named("partialArgs")
        public var partialArgs: [Google.VertexAI.GoogleCloudAiplatformV1PartialArg]?
        @Named("willContinue")
        public var willContinue: Bool?

        public init(args: [String: JSON]? = nil, id: String? = nil, name: String? = nil, partialArgs: [Google.VertexAI.GoogleCloudAiplatformV1PartialArg]? = nil, willContinue: Bool? = nil) {
            self.args = args
            self.id = id
            self.name = name
            self.partialArgs = partialArgs
            self.willContinue = willContinue
        }
    }
}
