public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MetadataSchema: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var name: String?
        public var schema: String?
        @Named("schemaType")
        public var schemaType: Google.VertexAI.GoogleCloudAiplatformV1MetadataSchema.SchemaType?
        @Named("schemaVersion")
        public var schemaVersion: String?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            name: String? = nil,
            schema: String? = nil,
            schemaType: Google.VertexAI.GoogleCloudAiplatformV1MetadataSchema.SchemaType? = nil,
            schemaVersion: String? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.name = name
            self.schema = schema
            self.schemaType = schemaType
            self.schemaVersion = schemaVersion
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1MetadataSchema.SchemaType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "METADATA_SCHEMA_TYPE_UNSPECIFIED": .metadataSchemaTypeUnspecified
            case "ARTIFACT_TYPE": .artifactType
            case "EXECUTION_TYPE": .executionType
            case "CONTEXT_TYPE": .contextType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .metadataSchemaTypeUnspecified: "METADATA_SCHEMA_TYPE_UNSPECIFIED"
        case .artifactType: "ARTIFACT_TYPE"
        case .executionType: "EXECUTION_TYPE"
        case .contextType: "CONTEXT_TYPE"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1MetadataSchema {
    public enum SchemaType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metadataSchemaTypeUnspecified
        case artifactType
        case executionType
        case contextType
        case other(String)
    }
}
