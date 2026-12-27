public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HyperparameterTuningJobs: HyperparameterTuningJobs.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts7.HyperparameterTuningJobs.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts7.HyperparameterTuningJobs: HTTP.Interface {}
