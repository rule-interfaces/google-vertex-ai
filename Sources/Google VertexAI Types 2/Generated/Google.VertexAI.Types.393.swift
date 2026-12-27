public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleTypeDate: Hashable, Sendable, JSON.Coded {
        public var day: Int32?
        public var month: Int32?
        public var year: Int32?

        public init(day: Int32? = nil, month: Int32? = nil, year: Int32? = nil) {
            self.day = day
            self.month = month
            self.year = year
        }
    }
}
