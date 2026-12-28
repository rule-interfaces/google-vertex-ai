public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct DataLabelingJob: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let dataLabelingJobId: String
    }
}

extension Google.VertexAI.Path {
    public func dataLabelingJob(_ dataLabelingJobId: String) -> Google.VertexAI.Path.DataLabelingJob { .init(contract: contract, dataLabelingJobId: dataLabelingJobId) }
}
