import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpec: Hashable, Sendable, JSON.Coded {
        @Named("parameterSpec")
        public var parameterSpec: Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpec?
        @Named("parentCategoricalValues")
        public var parentCategoricalValues: Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpecCategoricalValueCondition?
        @Named("parentDiscreteValues")
        public var parentDiscreteValues: Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpecDiscreteValueCondition?
        @Named("parentIntValues")
        public var parentIntValues: Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpecIntValueCondition?

        public init(
            parameterSpec: Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpec? = nil,
            parentCategoricalValues: Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpecCategoricalValueCondition? = nil,
            parentDiscreteValues: Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpecDiscreteValueCondition? = nil,
            parentIntValues: Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpecIntValueCondition? = nil
        ) {
            self.parameterSpec = parameterSpec
            self.parentCategoricalValues = parentCategoricalValues
            self.parentDiscreteValues = parentDiscreteValues
            self.parentIntValues = parentIntValues
        }
    }
}
