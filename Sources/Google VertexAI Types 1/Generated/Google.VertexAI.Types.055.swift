public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelDataStats: Hashable, Sendable, JSON.Coded {
        @Named("testAnnotationsCount")
        public var testAnnotationsCount: Coder::Coder.Text<Int64>?
        @Named("testDataItemsCount")
        public var testDataItemsCount: Coder::Coder.Text<Int64>?
        @Named("trainingAnnotationsCount")
        public var trainingAnnotationsCount: Coder::Coder.Text<Int64>?
        @Named("trainingDataItemsCount")
        public var trainingDataItemsCount: Coder::Coder.Text<Int64>?
        @Named("validationAnnotationsCount")
        public var validationAnnotationsCount: Coder::Coder.Text<Int64>?
        @Named("validationDataItemsCount")
        public var validationDataItemsCount: Coder::Coder.Text<Int64>?

        public init(
            testAnnotationsCount: Coder::Coder.Text<Int64>? = nil,
            testDataItemsCount: Coder::Coder.Text<Int64>? = nil,
            trainingAnnotationsCount: Coder::Coder.Text<Int64>? = nil,
            trainingDataItemsCount: Coder::Coder.Text<Int64>? = nil,
            validationAnnotationsCount: Coder::Coder.Text<Int64>? = nil,
            validationDataItemsCount: Coder::Coder.Text<Int64>? = nil
        ) {
            self.testAnnotationsCount = testAnnotationsCount
            self.testDataItemsCount = testDataItemsCount
            self.trainingAnnotationsCount = trainingAnnotationsCount
            self.trainingDataItemsCount = trainingDataItemsCount
            self.validationAnnotationsCount = validationAnnotationsCount
            self.validationDataItemsCount = validationDataItemsCount
        }
    }
}
