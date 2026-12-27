public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TuningJobs: TuningJobs.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts8.TuningJobs.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts8.TuningJobs: HTTP.Interface {}
