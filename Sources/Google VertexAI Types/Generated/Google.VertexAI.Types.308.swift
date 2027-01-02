public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1GoogleMapsResultStep: Hashable, Sendable, JSON.Coded {
        public var result: [Google.VertexAI.GenaiVertexV1GoogleMapsResultStepGoogleMapsResultItem]?

        public init(result: [Google.VertexAI.GenaiVertexV1GoogleMapsResultStepGoogleMapsResultItem]? = nil) {
            self.result = result
        }
    }
}
