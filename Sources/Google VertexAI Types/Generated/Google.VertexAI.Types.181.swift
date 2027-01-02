import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RubricGenerationSpec: Hashable, Sendable, JSON.Coded {
        @Named("modelConfig")
        public var modelConfig: Google.VertexAI.GoogleCloudAiplatformV1AutoraterConfig?
        @Named("promptTemplate")
        public var promptTemplate: String?
        @Named("rubricContentType")
        public var rubricContentType: Google.VertexAI.GoogleCloudAiplatformV1RubricGenerationSpec.RubricContentType?
        @Named("rubricTypeOntology")
        public var rubricTypeOntology: [String]?

        @inline(never)
        public init(
            modelConfig: Google.VertexAI.GoogleCloudAiplatformV1AutoraterConfig? = nil,
            promptTemplate: String? = nil,
            rubricContentType: Google.VertexAI.GoogleCloudAiplatformV1RubricGenerationSpec.RubricContentType? = nil,
            rubricTypeOntology: [String]? = nil
        ) {
            self.modelConfig = modelConfig
            self.promptTemplate = promptTemplate
            self.rubricContentType = rubricContentType
            self.rubricTypeOntology = rubricTypeOntology
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1RubricGenerationSpec.RubricContentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RUBRIC_CONTENT_TYPE_UNSPECIFIED": .rubricContentTypeUnspecified
            case "PROPERTY": .property
            case "NL_QUESTION_ANSWER": .nlQuestionAnswer
            case "PYTHON_CODE_ASSERTION": .pythonCodeAssertion
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rubricContentTypeUnspecified: "RUBRIC_CONTENT_TYPE_UNSPECIFIED"
        case .property: "PROPERTY"
        case .nlQuestionAnswer: "NL_QUESTION_ANSWER"
        case .pythonCodeAssertion: "PYTHON_CODE_ASSERTION"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1RubricGenerationSpec {
    public enum RubricContentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rubricContentTypeUnspecified
        case property
        case nlQuestionAnswer
        case pythonCodeAssertion
        case other(String)
    }
}
