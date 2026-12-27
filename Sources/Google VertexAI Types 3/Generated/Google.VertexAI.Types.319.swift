public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1GoogleMapsResultDelta: Hashable, Sendable, JSON.Coded {
        public var result: [Google.VertexAI.GenaiVertexV1GoogleMapsResultContentGoogleMapsResult]?

        public init(result: [Google.VertexAI.GenaiVertexV1GoogleMapsResultContentGoogleMapsResult]? = nil) {
            self.result = result
        }
    }
}
