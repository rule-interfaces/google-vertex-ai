import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudLocationLocation: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        public var labels: [String: String]?
        @Named("locationId")
        public var locationId: String?
        public var metadata: [String: JSON]?
        public var name: String?

        public init(displayName: String? = nil, labels: [String: String]? = nil, locationId: String? = nil, metadata: [String: JSON]? = nil, name: String? = nil) {
            self.displayName = displayName
            self.labels = labels
            self.locationId = locationId
            self.metadata = metadata
            self.name = name
        }
    }
}
