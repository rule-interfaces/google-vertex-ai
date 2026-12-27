public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts5.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Skills: Skills.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts5.Projects.Locations.Skills.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Skills: HTTP.Interface {}
