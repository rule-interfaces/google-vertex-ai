public import Coder
public import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct EvaluationRuns: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var evaluationRuns: Google.VertexAI.Path.Project.Location.EvaluationRuns { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.EvaluationRuns {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListEvaluationRunsResponse {
        try await self.contract.projects.locations.evaluationRuns.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        completionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dataSource: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunDataSource? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        error: Google.VertexAI.GoogleRpcStatus? = nil,
        evaluationConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunEvaluationConfig? = nil,
        evaluationResults: Google.VertexAI.GoogleCloudAiplatformV1EvaluationResults? = nil,
        evaluationSetSnapshot: String? = nil,
        inferenceConfigs: [String: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunInferenceConfig]? = nil,
        labels: [String: String]? = nil,
        metadata: JSON? = nil,
        name: String? = nil,
        serviceAccount: String? = nil,
        state: GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request.Create.State? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EvaluationRun {
        try await self.contract.projects.locations.evaluationRuns.create(
            projectId: self.projectId,
            locationId: self.locationId,
            Self.createRequest(
                completionTime: completionTime,
                createTime: createTime,
                dataSource: dataSource,
                displayName: displayName,
                encryptionSpec: encryptionSpec,
                error: error,
                evaluationConfig: evaluationConfig,
                evaluationResults: evaluationResults,
                evaluationSetSnapshot: evaluationSetSnapshot,
                inferenceConfigs: inferenceConfigs,
                labels: labels,
                metadata: metadata,
                name: name,
                serviceAccount: serviceAccount,
                state: state
            )
        )
    }

    @inline(never)
    private static func createRequest(
        completionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dataSource: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunDataSource? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        error: Google.VertexAI.GoogleRpcStatus? = nil,
        evaluationConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunEvaluationConfig? = nil,
        evaluationResults: Google.VertexAI.GoogleCloudAiplatformV1EvaluationResults? = nil,
        evaluationSetSnapshot: String? = nil,
        inferenceConfigs: [String: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunInferenceConfig]? = nil,
        labels: [String: String]? = nil,
        metadata: JSON? = nil,
        name: String? = nil,
        serviceAccount: String? = nil,
        state: GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request.Create.State? = nil
    ) -> GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request.Create {
        GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request.Create(
            completionTime: completionTime,
            createTime: createTime,
            dataSource: dataSource,
            displayName: displayName,
            encryptionSpec: encryptionSpec,
            error: error,
            evaluationConfig: evaluationConfig,
            evaluationResults: evaluationResults,
            evaluationSetSnapshot: evaluationSetSnapshot,
            inferenceConfigs: inferenceConfigs,
            labels: labels,
            metadata: metadata,
            name: name,
            serviceAccount: serviceAccount,
            state: state
        )
    }
}
