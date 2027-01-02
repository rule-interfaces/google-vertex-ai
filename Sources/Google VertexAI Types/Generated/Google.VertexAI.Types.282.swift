import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1StepDeltaData: Hashable, Sendable, JSON.Coded {
        @Named("argumentsDelta")
        public var argumentsDelta: Google.VertexAI.GenaiVertexV1ArgumentsDelta?
        public var audio: Google.VertexAI.GenaiVertexV1AudioDelta?
        public var document: Google.VertexAI.GenaiVertexV1DocumentDelta?
        @Named("functionResult")
        public var functionResult: Google.VertexAI.GenaiVertexV1FunctionResultDelta?
        public var image: Google.VertexAI.GenaiVertexV1ImageDelta?
        @Named("serverToolCall")
        public var serverToolCall: Google.VertexAI.GenaiVertexV1ServerToolCallDelta?
        @Named("serverToolResult")
        public var serverToolResult: Google.VertexAI.GenaiVertexV1ServerToolResultDelta?
        public var text: Google.VertexAI.GenaiVertexV1TextDelta?
        @Named("textAnnotationDelta")
        public var textAnnotationDelta: Google.VertexAI.GenaiVertexV1TextAnnotationDelta?
        @Named("thoughtSignature")
        public var thoughtSignature: Google.VertexAI.GenaiVertexV1ThoughtSignatureDelta?
        @Named("thoughtSummary")
        public var thoughtSummary: Google.VertexAI.GenaiVertexV1ThoughtSummaryDelta?
        public var video: Google.VertexAI.GenaiVertexV1VideoDelta?

        @inline(never)
        public init(
            argumentsDelta: Google.VertexAI.GenaiVertexV1ArgumentsDelta? = nil,
            audio: Google.VertexAI.GenaiVertexV1AudioDelta? = nil,
            document: Google.VertexAI.GenaiVertexV1DocumentDelta? = nil,
            functionResult: Google.VertexAI.GenaiVertexV1FunctionResultDelta? = nil,
            image: Google.VertexAI.GenaiVertexV1ImageDelta? = nil,
            serverToolCall: Google.VertexAI.GenaiVertexV1ServerToolCallDelta? = nil,
            serverToolResult: Google.VertexAI.GenaiVertexV1ServerToolResultDelta? = nil,
            text: Google.VertexAI.GenaiVertexV1TextDelta? = nil,
            textAnnotationDelta: Google.VertexAI.GenaiVertexV1TextAnnotationDelta? = nil,
            thoughtSignature: Google.VertexAI.GenaiVertexV1ThoughtSignatureDelta? = nil,
            thoughtSummary: Google.VertexAI.GenaiVertexV1ThoughtSummaryDelta? = nil,
            video: Google.VertexAI.GenaiVertexV1VideoDelta? = nil
        ) {
            self.argumentsDelta = argumentsDelta
            self.audio = audio
            self.document = document
            self.functionResult = functionResult
            self.image = image
            self.serverToolCall = serverToolCall
            self.serverToolResult = serverToolResult
            self.text = text
            self.textAnnotationDelta = textAnnotationDelta
            self.thoughtSignature = thoughtSignature
            self.thoughtSummary = thoughtSummary
            self.video = video
        }
    }
}
