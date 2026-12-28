public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Annotation: Hashable, Sendable, JSON.Coded {
        @Named("annotationSource")
        public var annotationSource: Google.VertexAI.GoogleCloudAiplatformV1UserActionReference?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var etag: String?
        public var labels: [String: String]?
        public var name: String?
        public var payload: JSON?
        @Named("payloadSchemaUri")
        public var payloadSchemaUri: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            annotationSource: Google.VertexAI.GoogleCloudAiplatformV1UserActionReference? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            payload: JSON? = nil,
            payloadSchemaUri: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.annotationSource = annotationSource
            self.createTime = createTime
            self.etag = etag
            self.labels = labels
            self.name = name
            self.payload = payload
            self.payloadSchemaUri = payloadSchemaUri
            self.updateTime = updateTime
        }
    }
}
