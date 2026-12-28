import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1InteractionUsage: Hashable, Sendable, JSON.Coded {
        @Named("cachedTokensByModality")
        public var cachedTokensByModality: [Google.VertexAI.GenaiVertexV1InteractionUsageModalityTokens]?
        @Named("groundingToolCount")
        public var groundingToolCount: [Google.VertexAI.GenaiVertexV1InteractionUsageGroundingToolCount]?
        @Named("initialInputTokens")
        public var initialInputTokens: Int32?
        @Named("inputTokensByModality")
        public var inputTokensByModality: [Google.VertexAI.GenaiVertexV1InteractionUsageModalityTokens]?
        @Named("outputTokensByModality")
        public var outputTokensByModality: [Google.VertexAI.GenaiVertexV1InteractionUsageModalityTokens]?
        @Named("toolUseTokensByModality")
        public var toolUseTokensByModality: [Google.VertexAI.GenaiVertexV1InteractionUsageModalityTokens]?
        @Named("totalCachedTokens")
        public var totalCachedTokens: Int32?
        @Named("totalInputTokens")
        public var totalInputTokens: Int32?
        @Named("totalOutputTokens")
        public var totalOutputTokens: Int32?
        @Named("totalThoughtTokens")
        public var totalThoughtTokens: Int32?
        @Named("totalTokens")
        public var totalTokens: Int32?
        @Named("totalToolUseTokens")
        public var totalToolUseTokens: Int32?

        public init(
            cachedTokensByModality: [Google.VertexAI.GenaiVertexV1InteractionUsageModalityTokens]? = nil,
            groundingToolCount: [Google.VertexAI.GenaiVertexV1InteractionUsageGroundingToolCount]? = nil,
            initialInputTokens: Int32? = nil,
            inputTokensByModality: [Google.VertexAI.GenaiVertexV1InteractionUsageModalityTokens]? = nil,
            outputTokensByModality: [Google.VertexAI.GenaiVertexV1InteractionUsageModalityTokens]? = nil,
            toolUseTokensByModality: [Google.VertexAI.GenaiVertexV1InteractionUsageModalityTokens]? = nil,
            totalCachedTokens: Int32? = nil,
            totalInputTokens: Int32? = nil,
            totalOutputTokens: Int32? = nil,
            totalThoughtTokens: Int32? = nil,
            totalTokens: Int32? = nil,
            totalToolUseTokens: Int32? = nil
        ) {
            self.cachedTokensByModality = cachedTokensByModality
            self.groundingToolCount = groundingToolCount
            self.initialInputTokens = initialInputTokens
            self.inputTokensByModality = inputTokensByModality
            self.outputTokensByModality = outputTokensByModality
            self.toolUseTokensByModality = toolUseTokensByModality
            self.totalCachedTokens = totalCachedTokens
            self.totalInputTokens = totalInputTokens
            self.totalOutputTokens = totalOutputTokens
            self.totalThoughtTokens = totalThoughtTokens
            self.totalTokens = totalTokens
            self.totalToolUseTokens = totalToolUseTokens
        }
    }
}
