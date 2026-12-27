public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts6.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DataItems: DataItems.Interface, Sendable {
        public protocol Interface {
            var annotations: GoogleVertexAIContracts6.Datasets.DataItems.Annotations { get }
            var operations: GoogleVertexAIContracts6.Datasets.DataItems.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts6.Datasets.DataItems: HTTP.Interface {}
