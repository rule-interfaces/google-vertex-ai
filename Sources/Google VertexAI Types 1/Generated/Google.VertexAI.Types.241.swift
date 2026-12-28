import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GoogleDriveSourceResourceId: Hashable, Sendable, JSON.Coded {
        @Named("resourceId")
        public var resourceId: String?
        @Named("resourceType")
        public var resourceType: Google.VertexAI.GoogleCloudAiplatformV1GoogleDriveSourceResourceId.ResourceType?

        public init(resourceId: String? = nil, resourceType: Google.VertexAI.GoogleCloudAiplatformV1GoogleDriveSourceResourceId.ResourceType? = nil) {
            self.resourceId = resourceId
            self.resourceType = resourceType
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1GoogleDriveSourceResourceId.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RESOURCE_TYPE_UNSPECIFIED": .resourceTypeUnspecified
            case "RESOURCE_TYPE_FILE": .resourceTypeFile
            case "RESOURCE_TYPE_FOLDER": .resourceTypeFolder
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .resourceTypeUnspecified: "RESOURCE_TYPE_UNSPECIFIED"
        case .resourceTypeFile: "RESOURCE_TYPE_FILE"
        case .resourceTypeFolder: "RESOURCE_TYPE_FOLDER"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1GoogleDriveSourceResourceId {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case resourceTypeUnspecified
        case resourceTypeFile
        case resourceTypeFolder
        case other(String)
    }
}
