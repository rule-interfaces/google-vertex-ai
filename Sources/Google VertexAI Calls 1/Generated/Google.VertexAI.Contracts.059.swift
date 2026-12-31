public import Coder
import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct EvaluationSets: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var evaluationSets: Google.VertexAI.Path.Project.Location.EvaluationSets { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.EvaluationSets {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListEvaluationSetsResponse {
        try await self.contract.projects.locations.evaluationSets.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        fields: String? = nil,
        agentConfigs: [String: Google.VertexAI.GoogleCloudAiplatformV1AgentConfig]? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        evaluationItems: [String]? = nil,
        labels: [String: String]? = nil,
        metadata: JSON? = nil,
        name: String? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EvaluationSet {
        try await self.contract.projects.locations.evaluationSets.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.CreateQuery(fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.Create(
                agentConfigs: agentConfigs,
                createTime: createTime,
                displayName: displayName,
                encryptionSpec: encryptionSpec,
                evaluationItems: evaluationItems,
                labels: labels,
                metadata: metadata,
                name: name,
                updateTime: updateTime
            )
        )
    }

    public func `import`(
        evaluationSet: Google.VertexAI.GoogleCloudAiplatformV1EvaluationSet,
        fields: String? = nil,
        agentEngineSource: Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestAgentEngineSource? = nil,
        bigquerySource: Google.VertexAI.GoogleCloudAiplatformV1BigQueryRequestSet? = nil,
        cloudTraceSource: Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestCloudTraceSource? = nil,
        gcsDestination: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination? = nil,
        gcsSource: Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestGcsSource? = nil,
        inlineSource: Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestInlineSource? = nil,
        interactionsSource: Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestInteractionsSource? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.evaluationSets.`import`(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.ImportQuery(fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.Import(
                evaluationSet: evaluationSet,
                agentEngineSource: agentEngineSource,
                bigquerySource: bigquerySource,
                cloudTraceSource: cloudTraceSource,
                gcsDestination: gcsDestination,
                gcsSource: gcsSource,
                inlineSource: inlineSource,
                interactionsSource: interactionsSource
            )
        )
    }
}
