public import Async_Sequence
public import Byte
public import Coder
public import Google_Protocol_Buffers
import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import HTTP
public import HTTP_Router
public import IETF_RFC_3339
public import IETF_RFC_4648
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct Endpoint: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let endpointId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func endpoint(_ endpointId: String) -> Google.VertexAI.Path.Project.Location.Endpoint { .init(contract: contract, projectId: projectId, locationId: locationId, endpointId: endpointId) }
}

extension Google.VertexAI.Path.Project.Location.Endpoint {
    public func computeTokens(
        fields: String? = nil,
        contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]? = nil,
        instances: [JSON]? = nil,
        model: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ComputeTokensResponse {
        try await self.contract.projects.locations.endpoints.computeTokens(
            projectId: self.projectId,
            locationId: self.locationId,
            endpointId: self.endpointId,
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.ComputeTokensQuery(fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.ComputeTokens(contents: contents, instances: instances, model: model)
        )
    }

    public func countTokens(
        fields: String? = nil,
        contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]? = nil,
        generationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig? = nil,
        instances: [JSON]? = nil,
        model: String? = nil,
        systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
        tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1CountTokensResponse {
        try await self.contract.projects.locations.endpoints.countTokens(
            projectId: self.projectId,
            locationId: self.locationId,
            endpointId: self.endpointId,
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.CountTokensQuery(fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.CountTokens(
                contents: contents,
                generationConfig: generationConfig,
                instances: instances,
                model: model,
                systemInstruction: systemInstruction,
                tools: tools
            )
        )
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Endpoint {
        try await self.contract.projects.locations.endpoints.get(
            projectId: self.projectId,
            locationId: self.locationId,
            endpointId: self.endpointId,
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        clientConnectionConfig: Google.VertexAI.GoogleCloudAiplatformV1ClientConnectionConfig? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dedicatedEndpointDns: String? = nil,
        dedicatedEndpointEnabled: Bool? = nil,
        deployedModels: [Google.VertexAI.GoogleCloudAiplatformV1DeployedModel]? = nil,
        description: String? = nil,
        displayName: String? = nil,
        enablePrivateServiceConnect: Bool? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        etag: String? = nil,
        gdcConfig: Google.VertexAI.GoogleCloudAiplatformV1GdcConfig? = nil,
        genAiAdvancedFeaturesConfig: Google.VertexAI.GoogleCloudAiplatformV1GenAiAdvancedFeaturesConfig? = nil,
        labels: [String: String]? = nil,
        modelDeploymentMonitoringJob: String? = nil,
        name: String? = nil,
        network: String? = nil,
        predictRequestResponseLoggingConfig: Google.VertexAI.GoogleCloudAiplatformV1PredictRequestResponseLoggingConfig? = nil,
        privateServiceConnectConfig: Google.VertexAI.GoogleCloudAiplatformV1PrivateServiceConnectConfig? = nil,
        satisfiesPzi: Bool? = nil,
        satisfiesPzs: Bool? = nil,
        trafficSplit: [String: Int32]? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Endpoint {
        try await self.contract.projects.locations.endpoints.update(
            projectId: self.projectId,
            locationId: self.locationId,
            endpointId: self.endpointId,
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.Update(
                clientConnectionConfig: clientConnectionConfig,
                createTime: createTime,
                dedicatedEndpointDns: dedicatedEndpointDns,
                dedicatedEndpointEnabled: dedicatedEndpointEnabled,
                deployedModels: deployedModels,
                description: description,
                displayName: displayName,
                enablePrivateServiceConnect: enablePrivateServiceConnect,
                encryptionSpec: encryptionSpec,
                etag: etag,
                gdcConfig: gdcConfig,
                genAiAdvancedFeaturesConfig: genAiAdvancedFeaturesConfig,
                labels: labels,
                modelDeploymentMonitoringJob: modelDeploymentMonitoringJob,
                name: name,
                network: network,
                predictRequestResponseLoggingConfig: predictRequestResponseLoggingConfig,
                privateServiceConnectConfig: privateServiceConnectConfig,
                satisfiesPzi: satisfiesPzi,
                satisfiesPzs: satisfiesPzs,
                trafficSplit: trafficSplit,
                updateTime: updateTime
            )
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.endpoints.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            endpointId: self.endpointId,
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.DeleteQuery(fields: fields)
        )
    }

    public func deployModel(
        deployedModel: Google.VertexAI.GoogleCloudAiplatformV1DeployedModel,
        fields: String? = nil,
        trafficSplit: [String: Int32]? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.endpoints.deployModel(
            projectId: self.projectId,
            locationId: self.locationId,
            endpointId: self.endpointId,
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.DeployModelQuery(fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.DeployModel(deployedModel: deployedModel, trafficSplit: trafficSplit)
        )
    }

    public func directPredict(
        fields: String? = nil,
        inputs: [Google.VertexAI.GoogleCloudAiplatformV1Tensor]? = nil,
        parameters: Google.VertexAI.GoogleCloudAiplatformV1Tensor? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1DirectPredictResponse {
        try await self.contract.projects.locations.endpoints.directPredict(
            projectId: self.projectId,
            locationId: self.locationId,
            endpointId: self.endpointId,
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.DirectPredictQuery(fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.DirectPredict(inputs: inputs, parameters: parameters)
        )
    }

    public func directRawPredict(
        fields: String? = nil,
        input: IETF.RFC.`4648`.Base64.Bytes? = nil,
        methodName: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1DirectRawPredictResponse {
        try await self.contract.projects.locations.endpoints.directRawPredict(
            projectId: self.projectId,
            locationId: self.locationId,
            endpointId: self.endpointId,
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.DirectRawPredictQuery(fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.DirectRawPredict(input: input, methodName: methodName)
        )
    }

    public func explain(
        instances: [JSON],
        fields: String? = nil,
        deployedModelId: String? = nil,
        explanationSpecOverride: Google.VertexAI.GoogleCloudAiplatformV1ExplanationSpecOverride? = nil,
        parameters: JSON? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ExplainResponse {
        try await self.contract.projects.locations.endpoints.explain(
            projectId: self.projectId,
            locationId: self.locationId,
            endpointId: self.endpointId,
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.ExplainQuery(fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.Explain(
                instances: instances,
                deployedModelId: deployedModelId,
                explanationSpecOverride: explanationSpecOverride,
                parameters: parameters
            )
        )
    }

    public func fetchPredictOperation(operationName: String, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.endpoints.fetchPredictOperation(
            projectId: self.projectId,
            locationId: self.locationId,
            endpointId: self.endpointId,
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.FetchPredictOperationQuery(fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.FetchPredictOperation(operationName: operationName)
        )
    }

    public func generateContent(
        contents: [Google.VertexAI.GoogleCloudAiplatformV1Content],
        fields: String? = nil,
        cachedContent: String? = nil,
        continuationToken: IETF.RFC.`4648`.Base64.Bytes? = nil,
        generationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig? = nil,
        labels: [String: String]? = nil,
        modelArmorConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelArmorConfig? = nil,
        outputConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerateContentRequestOutputConfig? = nil,
        safetySettings: [Google.VertexAI.GoogleCloudAiplatformV1SafetySetting]? = nil,
        systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
        toolConfig: Google.VertexAI.GoogleCloudAiplatformV1ToolConfig? = nil,
        tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponse {
        try await self.contract.projects.locations.endpoints.generateContent(
            projectId: self.projectId,
            locationId: self.locationId,
            endpointId: self.endpointId,
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.GenerateContentQuery(fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.GenerateContent(
                contents: contents,
                cachedContent: cachedContent,
                continuationToken: continuationToken,
                generationConfig: generationConfig,
                labels: labels,
                modelArmorConfig: modelArmorConfig,
                outputConfig: outputConfig,
                safetySettings: safetySettings,
                systemInstruction: systemInstruction,
                toolConfig: toolConfig,
                tools: tools
            )
        )
    }

    public func mutateDeployedModel(
        deployedModel: Google.VertexAI.GoogleCloudAiplatformV1DeployedModel,
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.endpoints.mutateDeployedModel(
            projectId: self.projectId,
            locationId: self.locationId,
            endpointId: self.endpointId,
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.MutateDeployedModelQuery(fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.MutateDeployedModel(deployedModel: deployedModel, updateMask: updateMask)
        )
    }

    public func predict(
        instances: [JSON],
        fields: String? = nil,
        labels: [String: String]? = nil,
        parameters: JSON? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1PredictResponse {
        try await self.contract.projects.locations.endpoints.predict(
            projectId: self.projectId,
            locationId: self.locationId,
            endpointId: self.endpointId,
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.PredictQuery(fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.Predict(instances: instances, labels: labels, parameters: parameters)
        )
    }

    public func predictLongRunning(
        instances: [JSON],
        fields: String? = nil,
        labels: [String: String]? = nil,
        parameters: JSON? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.endpoints.predictLongRunning(
            projectId: self.projectId,
            locationId: self.locationId,
            endpointId: self.endpointId,
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.PredictLongRunningQuery(fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.PredictLongRunning(instances: instances, labels: labels, parameters: parameters)
        )
    }

    public func rawPredict(_ request: HTTP.Body.Media) async throws(Google.VertexAI.Failure) -> [Byte] {
        try await self.contract.projects.locations.endpoints.rawPredict(projectId: self.projectId, locationId: self.locationId, endpointId: self.endpointId, request)
    }

    public func serverStreamingPredict(
        fields: String? = nil,
        inputs: [Google.VertexAI.GoogleCloudAiplatformV1Tensor]? = nil,
        parameters: Google.VertexAI.GoogleCloudAiplatformV1Tensor? = nil
    ) async throws(Google.VertexAI.Failure) -> [Google.VertexAI.GoogleCloudAiplatformV1StreamingPredictResponse] {
        try await self.contract.projects.locations.endpoints.serverStreamingPredict(
            projectId: self.projectId,
            locationId: self.locationId,
            endpointId: self.endpointId,
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.ServerStreamingPredictQuery(fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.ServerStreamingPredict(inputs: inputs, parameters: parameters)
        )
    }

    public func streamGenerateContent(
        contents: [Google.VertexAI.GoogleCloudAiplatformV1Content],
        cachedContent: String? = nil,
        continuationToken: IETF.RFC.`4648`.Base64.Bytes? = nil,
        generationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig? = nil,
        labels: [String: String]? = nil,
        modelArmorConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelArmorConfig? = nil,
        outputConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerateContentRequestOutputConfig? = nil,
        safetySettings: [Google.VertexAI.GoogleCloudAiplatformV1SafetySetting]? = nil,
        systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
        toolConfig: Google.VertexAI.GoogleCloudAiplatformV1ToolConfig? = nil,
        tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil
    ) async throws(Google.VertexAI.Failure) -> Async.Sequence.Witness<Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponse, Google.VertexAI.Failure> {
        try await self.contract.projects.locations.endpoints.streamGenerateContent(
            projectId: self.projectId,
            locationId: self.locationId,
            endpointId: self.endpointId,
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.StreamGenerateContent(
                contents: contents,
                cachedContent: cachedContent,
                continuationToken: continuationToken,
                generationConfig: generationConfig,
                labels: labels,
                modelArmorConfig: modelArmorConfig,
                outputConfig: outputConfig,
                safetySettings: safetySettings,
                systemInstruction: systemInstruction,
                toolConfig: toolConfig,
                tools: tools
            )
        )
    }

    public func streamRawPredict(_ request: HTTP.Body.Media) async throws(Google.VertexAI.Failure) -> Async.Sequence.Witness<[Byte], Google.VertexAI.Failure> {
        try await self.contract.projects.locations.endpoints.streamRawPredict(projectId: self.projectId, locationId: self.locationId, endpointId: self.endpointId, request)
    }

    public func undeployModel(
        deployedModelId: String,
        fields: String? = nil,
        trafficSplit: [String: Int32]? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.endpoints.undeployModel(
            projectId: self.projectId,
            locationId: self.locationId,
            endpointId: self.endpointId,
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.UndeployModelQuery(fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.UndeployModel(deployedModelId: deployedModelId, trafficSplit: trafficSplit)
        )
    }

    public func updateEndpointId(endpoint: Google.VertexAI.GoogleCloudAiplatformV1Endpoint, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.endpoints.updateEndpointId(
            projectId: self.projectId,
            locationId: self.locationId,
            endpointId: self.endpointId,
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.UpdateEndpointIdQuery(fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.UpdateEndpointId(endpoint: endpoint)
        )
    }
}
