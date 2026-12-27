public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts6.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SavedQueries: SavedQueries.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts6.Datasets.SavedQueries.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts6.Datasets.SavedQueries: HTTP.Interface {}
