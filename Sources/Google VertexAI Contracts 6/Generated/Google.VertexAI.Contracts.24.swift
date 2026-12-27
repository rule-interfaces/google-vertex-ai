public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts6.Datasets.DataItems {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Annotations: Annotations.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts6.Datasets.DataItems.Annotations.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts6.Datasets.DataItems.Annotations: HTTP.Interface {}
