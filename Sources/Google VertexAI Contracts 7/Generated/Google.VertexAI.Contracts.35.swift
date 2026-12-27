public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MigratableResources: MigratableResources.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts7.MigratableResources.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts7.MigratableResources: HTTP.Interface {}
