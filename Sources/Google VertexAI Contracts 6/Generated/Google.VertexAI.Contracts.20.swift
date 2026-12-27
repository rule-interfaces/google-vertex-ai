public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DataLabelingJobs: DataLabelingJobs.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts6.DataLabelingJobs.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts6.DataLabelingJobs: HTTP.Interface {}
