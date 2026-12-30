{
  global: {
    // Common labels for all object directly managed by this chart.
    withCommonLabels(commonLabels): { global+: { commonLabels: commonLabels } },
    // Common labels for all object directly managed by this chart.
    //
    // **Note:** This function merges passed data with existing values
    withCommonLabelsMixin(commonLabels): { global+: { commonLabels+: commonLabels } },
    // Overrides the Docker registry globally for all images
    withImageRegistry(imageRegistry): { global+: { imageRegistry: imageRegistry } },
  },
  // Transforms each element using the function f.
  mapExtraContainers(f): { extraContainers: std.map(f, super.extraContainers) },
  // Transforms each element using the function f.
  mapExtraVolumes(f): { extraVolumes: std.map(f, super.extraVolumes) },
  // Transforms each element using the function f.
  mapHostAliases(f): { hostAliases: std.map(f, super.hostAliases) },
  // Transforms each element using the function f.
  mapInitContainers(f): { initContainers: std.map(f, super.initContainers) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  networkPolicy: {
    egress: {
      // Transforms each element using the function f.
      mapPorts(f): { networkPolicy+: { egress+: { ports: std.map(f, super.ports) } } },
      // Transforms each element using the function f.
      mapTo(f): { networkPolicy+: { egress+: { to: std.map(f, super.to) } } },
      // When enabled, DNS resolution will be blocked
      //
      // Default: `false`
      withBlockDNSResolution(blockDNSResolution): { networkPolicy+: { egress+: { blockDNSResolution: blockDNSResolution } } },
      // When enabled, an egress network policy will be
      //
      // Default: `false`
      withEnabled(enabled): { networkPolicy+: { egress+: { enabled: enabled } } },
      // Add individual ports to be allowed by the egress
      withPorts(ports): { networkPolicy+: { egress+: { ports: if std.isArray(v=ports) then ports else [ports] } } },
      // Add individual ports to be allowed by the egress
      //
      // **Note:** This function appends passed data to existing values
      withPortsMixin(ports): { networkPolicy+: { egress+: { ports+: if std.isArray(v=ports) then ports else [ports] } } },
      // Allow egress traffic to specific destinations
      withTo(to): { networkPolicy+: { egress+: { to: if std.isArray(v=to) then to else [to] } } },
      // Allow egress traffic to specific destinations
      //
      // **Note:** This function appends passed data to existing values
      withToMixin(to): { networkPolicy+: { egress+: { to+: if std.isArray(v=to) then to else [to] } } },
    },
    // Don't require client label for connections
    //
    // Default: `true`
    withAllowExternal(allowExternal): { networkPolicy+: { allowExternal: allowExternal } },
    withEgress(egress): { networkPolicy+: { egress: egress } },
    // **Note:** This function merges passed data with existing values
    withEgressMixin(egress): { networkPolicy+: { egress+: egress } },
    // Enable creation of NetworkPolicy resources. Only Ingress traffic is filtered for now.
    //
    // Default: `false`
    withEnabled(enabled): { networkPolicy+: { enabled: enabled } },
    // A Kubernetes LabelSelector to explicitly select namespaces from which traffic could be allowed
    withExplicitNamespacesSelector(explicitNamespacesSelector): { networkPolicy+: { explicitNamespacesSelector: explicitNamespacesSelector } },
    // A Kubernetes LabelSelector to explicitly select namespaces from which traffic could be allowed
    //
    // **Note:** This function merges passed data with existing values
    withExplicitNamespacesSelectorMixin(explicitNamespacesSelector): { networkPolicy+: { explicitNamespacesSelector+: explicitNamespacesSelector } },
    // When true enables the creation
    //
    // Default: `true`
    withIngress(ingress): { networkPolicy+: { ingress: ingress } },
  },
  persistence: {
    // Transforms each element using the function f.
    mapAccessModes(f): { persistence+: { accessModes: std.map(f, super.accessModes) } },
    withAccessModes(accessModes): { persistence+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } },
    // **Note:** This function appends passed data to existing values
    withAccessModesMixin(accessModes): { persistence+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } },
    // Enable StatefulSetAutoDeletePVC feature
    //
    // Default: `false`
    withEnableStatefulSetAutoDeletePVC(enableStatefulSetAutoDeletePVC): { persistence+: { enableStatefulSetAutoDeletePVC: enableStatefulSetAutoDeletePVC } },
    // Default: `false`
    withEnabled(enabled): { persistence+: { enabled: enabled } },
    // Default: `"10Gi"`
    withSize(size): { persistence+: { size: size } },
  },
  // BETA: Configure the gateway routes for the chart here. More routes can be added by adding a dictionary key like the 'main' route. Being BETA this can/will change in the future without notice, do not use unless you want to take that risk [[ref]](https://gateway-api.sigs.k8s.io/references/spec/#gateway.networking.k8s.io%2fv1alpha2)
  route: {
    main: {
      // Transforms each element using the function f.
      mapAdditionalRules(f): { route+: { main+: { additionalRules: std.map(f, super.additionalRules) } } },
      // Transforms each element using the function f.
      mapFilters(f): { route+: { main+: { filters: std.map(f, super.filters) } } },
      // Transforms each element using the function f.
      mapHostnames(f): { route+: { main+: { hostnames: std.map(f, super.hostnames) } } },
      // Transforms each element using the function f.
      mapMatches(f): { route+: { main+: { matches: std.map(f, super.matches) } } },
      // Transforms each element using the function f.
      mapParentRefs(f): { route+: { main+: { parentRefs: std.map(f, super.parentRefs) } } },
      // Helpers to construct a single item of `matches`.
      matches: {
        path: {
          // Default: `"PathPrefix"`
          withType(type): { path+: { type: type } },
          // Default: `"/"`
          withValue(value): { path+: { value: value } },
        },
        withPath(path): { path: path },
        // **Note:** This function merges passed data with existing values
        withPathMixin(path): { path+: path },
      },
      withAdditionalRules(additionalRules): { route+: { main+: { additionalRules: if std.isArray(v=additionalRules) then additionalRules else [additionalRules] } } },
      // **Note:** This function appends passed data to existing values
      withAdditionalRulesMixin(additionalRules): { route+: { main+: { additionalRules+: if std.isArray(v=additionalRules) then additionalRules else [additionalRules] } } },
      // Route annotations
      withAnnotations(annotations): { route+: { main+: { annotations: annotations } } },
      // Route annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { route+: { main+: { annotations+: annotations } } },
      // Set the route apiVersion, e.g. gateway.networking.k8s.io/v1 or gateway.networking.k8s.io/v1beta1 If not set, the latest available version will be auto-detected
      //
      // Default: `""`
      withApiVersion(apiVersion): { route+: { main+: { apiVersion: apiVersion } } },
      // Port of the tempo service to route to. Defaults to the Tempo HTTP API port. Use 4318 for the OTLP HTTP receiver or tempoQuery.service.port for the Jaeger UI. The port must be one that the tempo service exposes. The receiver ports follow `tempo.receivers`, so a route to a disabled receiver fails the render.
      //
      // Default: `3200`
      withBackendPort(backendPort): { route+: { main+: { backendPort: backendPort } } },
      // Enables or disables the route
      //
      // Default: `false`
      withEnabled(enabled): { route+: { main+: { enabled: enabled } } },
      withFilters(filters): { route+: { main+: { filters: if std.isArray(v=filters) then filters else [filters] } } },
      // **Note:** This function appends passed data to existing values
      withFiltersMixin(filters): { route+: { main+: { filters+: if std.isArray(v=filters) then filters else [filters] } } },
      // Hostnames for the route
      withHostnames(hostnames): { route+: { main+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // Hostnames for the route
      //
      // **Note:** This function appends passed data to existing values
      withHostnamesMixin(hostnames): { route+: { main+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // Default: `false`
      withHttpsRedirect(httpsRedirect): { route+: { main+: { httpsRedirect: httpsRedirect } } },
      // Set the route kind. The template renders an HTTPRoute body, so only HTTPRoute is supported. The field stays configurable for a future route kind.
      //
      // Default: `"HTTPRoute"`
      withKind(kind): { route+: { main+: { kind: kind } } },
      // Route labels
      withLabels(labels): { route+: { main+: { labels: labels } } },
      // Route labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { route+: { main+: { labels+: labels } } },
      withMatches(matches): { route+: { main+: { matches: if std.isArray(v=matches) then matches else [matches] } } },
      // **Note:** This function appends passed data to existing values
      withMatchesMixin(matches): { route+: { main+: { matches+: if std.isArray(v=matches) then matches else [matches] } } },
      // Parent references (gateway to attach to)
      withParentRefs(parentRefs): { route+: { main+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // Parent references (gateway to attach to)
      //
      // **Note:** This function appends passed data to existing values
      withParentRefsMixin(parentRefs): { route+: { main+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      withTimeouts(timeouts): { route+: { main+: { timeouts: timeouts } } },
      // **Note:** This function merges passed data with existing values
      withTimeoutsMixin(timeouts): { route+: { main+: { timeouts+: timeouts } } },
    },
    withMain(main): { route+: { main: main } },
    // **Note:** This function merges passed data with existing values
    withMainMixin(main): { route+: { main+: main } },
  },
  // securityContext for container
  securityContext: {
    // Default: `10001`
    withFsGroup(fsGroup): { securityContext+: { fsGroup: fsGroup } },
    // Default: `10001`
    withRunAsGroup(runAsGroup): { securityContext+: { runAsGroup: runAsGroup } },
    // Default: `true`
    withRunAsNonRoot(runAsNonRoot): { securityContext+: { runAsNonRoot: runAsNonRoot } },
    // Default: `10001`
    withRunAsUser(runAsUser): { securityContext+: { runAsUser: runAsUser } },
  },
  service: {
    withAnnotations(annotations): { service+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { service+: { annotations+: annotations } },
    // Default: `""`
    withClusterIP(clusterIP): { service+: { clusterIP: clusterIP } },
    withLabels(labels): { service+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { service+: { labels+: labels } },
    // (string) IP address, in case of 'type: LoadBalancer'
    withLoadBalancerIP(loadBalancerIP): { service+: { loadBalancerIP: loadBalancerIP } },
    // If service type is LoadBalancer, the exposed protocol can either be "UDP", "TCP" or "UDP,TCP"
    //
    // Default: `"TCP"`
    withProtocol(protocol): { service+: { protocol: protocol } },
    // Default: `""`
    withTargetPort(targetPort): { service+: { targetPort: targetPort } },
    // Default: `"ClusterIP"`
    withType(type): { service+: { type: type } },
  },
  serviceAccount: {
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { serviceAccount+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Annotations for the service account
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // Annotations for the service account
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // Default: `true`
    withAutomountServiceAccountToken(automountServiceAccountToken): { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Specifies whether a ServiceAccount should be created
    //
    // Default: `true`
    withCreate(create): { serviceAccount+: { create: create } },
    // Image pull secrets for the service account
    withImagePullSecrets(imagePullSecrets): { serviceAccount+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Image pull secrets for the service account
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { serviceAccount+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Labels for the service account
    withLabels(labels): { serviceAccount+: { labels: labels } },
    // Labels for the service account
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { serviceAccount+: { labels+: labels } },
    // The name of the ServiceAccount to use. If not set and create is true, a name is generated using the fullname template
    withName(name): { serviceAccount+: { name: name } },
  },
  serviceMonitor: {
    withAdditionalLabels(additionalLabels): { serviceMonitor+: { additionalLabels: additionalLabels } },
    // **Note:** This function merges passed data with existing values
    withAdditionalLabelsMixin(additionalLabels): { serviceMonitor+: { additionalLabels+: additionalLabels } },
    withAnnotations(annotations): { serviceMonitor+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceMonitor+: { annotations+: annotations } },
    // Default: `false`
    withEnabled(enabled): { serviceMonitor+: { enabled: enabled } },
    // Default: `""`
    withInterval(interval): { serviceMonitor+: { interval: interval } },
  },
  tempo: {
    livenessProbe: {
      httpGet: {
        // Default: `"/ready"`
        withPath(path): { tempo+: { livenessProbe+: { httpGet+: { path: path } } } },
        // Default: `3200`
        withPort(port): { tempo+: { livenessProbe+: { httpGet+: { port: port } } } },
      },
      // Default: `3`
      withFailureThreshold(failureThreshold): { tempo+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      withHttpGet(httpGet): { tempo+: { livenessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { tempo+: { livenessProbe+: { httpGet+: httpGet } } },
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { tempo+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Default: `10`
      withPeriodSeconds(periodSeconds): { tempo+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Default: `1`
      withSuccessThreshold(successThreshold): { tempo+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { tempo+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapExtraEnv(f): { tempo+: { extraEnv: std.map(f, super.extraEnv) } },
    // Transforms each element using the function f.
    mapExtraEnvFrom(f): { tempo+: { extraEnvFrom: std.map(f, super.extraEnvFrom) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { tempo+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    metricsGenerator: {
      // Storage configuration for metrics generator This section configures the storage path and remote write endpoints
      storage: {
        // Transforms each element using the function f.
        mapRemoteWrite(f): { tempo+: { metricsGenerator+: { storage+: { remote_write: std.map(f, super.remote_write) } } } },
        // Path for storing metrics blocks. Defaults to /tmp/tempo for backward compatibility, but /var/tempo/metrics is recommended for production with persistent storage
        //
        // Default: `"/tmp/tempo"`
        withPath(path): { tempo+: { metricsGenerator+: { storage+: { path: path } } } },
        // Optional remote write configuration (will use remoteWriteUrl if not specified) Supports full Prometheus remote_write config: https://prometheus.io/docs/prometheus/latest/configuration/configuration/#remote_write
        withRemoteWrite(remoteWrite): { tempo+: { metricsGenerator+: { storage+: { remote_write: if std.isArray(v=remoteWrite) then remoteWrite else [remoteWrite] } } } },
        // Optional remote write configuration (will use remoteWriteUrl if not specified) Supports full Prometheus remote_write config: https://prometheus.io/docs/prometheus/latest/configuration/configuration/#remote_write
        //
        // **Note:** This function appends passed data to existing values
        withRemoteWriteMixin(remoteWrite): { tempo+: { metricsGenerator+: { storage+: { remote_write+: if std.isArray(v=remoteWrite) then remoteWrite else [remoteWrite] } } } },
      },
      // If true, enables Tempo's metrics generator (https://grafana.com/docs/tempo/next/metrics-generator/)
      //
      // Default: `false`
      withEnabled(enabled): { tempo+: { metricsGenerator+: { enabled: enabled } } },
      // Processor-specific configuration for metrics generator (optional) Supports the service_graphs, span_metrics and host_info processors
      withProcessor(processor): { tempo+: { metricsGenerator+: { processor: processor } } },
      // Processor-specific configuration for metrics generator (optional) Supports the service_graphs, span_metrics and host_info processors
      //
      // **Note:** This function merges passed data with existing values
      withProcessorMixin(processor): { tempo+: { metricsGenerator+: { processor+: processor } } },
      // Registry configuration for metrics generator (optional)
      withRegistry(registry): { tempo+: { metricsGenerator+: { registry: registry } } },
      // Registry configuration for metrics generator (optional)
      //
      // **Note:** This function merges passed data with existing values
      withRegistryMixin(registry): { tempo+: { metricsGenerator+: { registry+: registry } } },
      // Default: `"http://prometheus.monitoring:9090/api/v1/write"`
      withRemoteWriteUrl(remoteWriteUrl): { tempo+: { metricsGenerator+: { remoteWriteUrl: remoteWriteUrl } } },
      // Storage configuration for metrics generator This section configures the storage path and remote write endpoints
      withStorage(storage): { tempo+: { metricsGenerator+: { storage: storage } } },
      // Storage configuration for metrics generator This section configures the storage path and remote write endpoints
      //
      // **Note:** This function merges passed data with existing values
      withStorageMixin(storage): { tempo+: { metricsGenerator+: { storage+: storage } } },
    },
    // The standard overrides configuration section. This can include a `defaults` object for applying to all tenants (not to be confused with the `global` property of the same name, which overrides `max_byte_per_trace` for all tenants). For an example on how to enable the metrics generator using the `overrides` object, see the 'Activate metrics generator' section below. Refer to [Standard overrides](https://grafana.com/docs/tempo/latest/configuration/#standard-overrides) for more details.
    overrides: {
      // Default config values for all tenants, can be overridden by per-tenant overrides. If a tenant's specific overrides are not found in the `per_tenant_overrides` block, the values in this `default` block will be used. Configs inside this block should follow the new overrides indentation format
      withDefaults(defaults): { tempo+: { overrides+: { defaults: defaults } } },
      // Default config values for all tenants, can be overridden by per-tenant overrides. If a tenant's specific overrides are not found in the `per_tenant_overrides` block, the values in this `default` block will be used. Configs inside this block should follow the new overrides indentation format
      //
      // **Note:** This function merges passed data with existing values
      withDefaultsMixin(defaults): { tempo+: { overrides+: { defaults+: defaults } } },
      // Path to the per tenant override config file. The values of the `per_tenant_overrides` config below will be written to the default path `/conf/overrides.yaml`. Users can set tenant-specific overrides settings in a separate file and point per_tenant_override_config to it if not using the per_tenant_overrides block below.
      //
      // Default: `"/conf/overrides.yaml"`
      withPerTenantOverrideConfig(perTenantOverrideConfig): { tempo+: { overrides+: { per_tenant_override_config: perTenantOverrideConfig } } },
    },
    readinessProbe: {
      httpGet: {
        // Default: `"/ready"`
        withPath(path): { tempo+: { readinessProbe+: { httpGet+: { path: path } } } },
        // Default: `3200`
        withPort(port): { tempo+: { readinessProbe+: { httpGet+: { port: port } } } },
      },
      // Default: `3`
      withFailureThreshold(failureThreshold): { tempo+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      withHttpGet(httpGet): { tempo+: { readinessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { tempo+: { readinessProbe+: { httpGet+: httpGet } } },
      // Default: `20`
      withInitialDelaySeconds(initialDelaySeconds): { tempo+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Default: `10`
      withPeriodSeconds(periodSeconds): { tempo+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Default: `1`
      withSuccessThreshold(successThreshold): { tempo+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { tempo+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    receivers: {
      jaeger: {
        protocols: {
          grpc: {
            // Default: `"0.0.0.0:14250"`
            withEndpoint(endpoint): { tempo+: { receivers+: { jaeger+: { protocols+: { grpc+: { endpoint: endpoint } } } } } },
          },
          thriftBinary: {
            // Default: `"0.0.0.0:6832"`
            withEndpoint(endpoint): { tempo+: { receivers+: { jaeger+: { protocols+: { thrift_binary+: { endpoint: endpoint } } } } } },
          },
          thriftCompact: {
            // Default: `"0.0.0.0:6831"`
            withEndpoint(endpoint): { tempo+: { receivers+: { jaeger+: { protocols+: { thrift_compact+: { endpoint: endpoint } } } } } },
          },
          thriftHttp: {
            // Default: `"0.0.0.0:14268"`
            withEndpoint(endpoint): { tempo+: { receivers+: { jaeger+: { protocols+: { thrift_http+: { endpoint: endpoint } } } } } },
          },
          withGrpc(grpc): { tempo+: { receivers+: { jaeger+: { protocols+: { grpc: grpc } } } } },
          // **Note:** This function merges passed data with existing values
          withGrpcMixin(grpc): { tempo+: { receivers+: { jaeger+: { protocols+: { grpc+: grpc } } } } },
          withThriftBinary(thriftBinary): { tempo+: { receivers+: { jaeger+: { protocols+: { thrift_binary: thriftBinary } } } } },
          // **Note:** This function merges passed data with existing values
          withThriftBinaryMixin(thriftBinary): { tempo+: { receivers+: { jaeger+: { protocols+: { thrift_binary+: thriftBinary } } } } },
          withThriftCompact(thriftCompact): { tempo+: { receivers+: { jaeger+: { protocols+: { thrift_compact: thriftCompact } } } } },
          // **Note:** This function merges passed data with existing values
          withThriftCompactMixin(thriftCompact): { tempo+: { receivers+: { jaeger+: { protocols+: { thrift_compact+: thriftCompact } } } } },
          withThriftHttp(thriftHttp): { tempo+: { receivers+: { jaeger+: { protocols+: { thrift_http: thriftHttp } } } } },
          // **Note:** This function merges passed data with existing values
          withThriftHttpMixin(thriftHttp): { tempo+: { receivers+: { jaeger+: { protocols+: { thrift_http+: thriftHttp } } } } },
        },
        withProtocols(protocols): { tempo+: { receivers+: { jaeger+: { protocols: protocols } } } },
        // **Note:** This function merges passed data with existing values
        withProtocolsMixin(protocols): { tempo+: { receivers+: { jaeger+: { protocols+: protocols } } } },
      },
      otlp: {
        protocols: {
          grpc: {
            // Default: `"0.0.0.0:4317"`
            withEndpoint(endpoint): { tempo+: { receivers+: { otlp+: { protocols+: { grpc+: { endpoint: endpoint } } } } } },
          },
          http: {
            // Default: `"0.0.0.0:4318"`
            withEndpoint(endpoint): { tempo+: { receivers+: { otlp+: { protocols+: { http+: { endpoint: endpoint } } } } } },
          },
          withGrpc(grpc): { tempo+: { receivers+: { otlp+: { protocols+: { grpc: grpc } } } } },
          // **Note:** This function merges passed data with existing values
          withGrpcMixin(grpc): { tempo+: { receivers+: { otlp+: { protocols+: { grpc+: grpc } } } } },
          withHttp(http): { tempo+: { receivers+: { otlp+: { protocols+: { http: http } } } } },
          // **Note:** This function merges passed data with existing values
          withHttpMixin(http): { tempo+: { receivers+: { otlp+: { protocols+: { http+: http } } } } },
        },
        withProtocols(protocols): { tempo+: { receivers+: { otlp+: { protocols: protocols } } } },
        // **Note:** This function merges passed data with existing values
        withProtocolsMixin(protocols): { tempo+: { receivers+: { otlp+: { protocols+: protocols } } } },
      },
      withJaeger(jaeger): { tempo+: { receivers+: { jaeger: jaeger } } },
      // **Note:** This function merges passed data with existing values
      withJaegerMixin(jaeger): { tempo+: { receivers+: { jaeger+: jaeger } } },
      withOtlp(otlp): { tempo+: { receivers+: { otlp: otlp } } },
      // **Note:** This function merges passed data with existing values
      withOtlpMixin(otlp): { tempo+: { receivers+: { otlp+: otlp } } },
    },
    server: {
      // HTTP server listen port
      //
      // Default: `3200`
      withHttpListenPort(httpListenPort): { tempo+: { server+: { http_listen_port: httpListenPort } } },
    },
    storage: {
      trace: {
        local_: {
          // Default: `"/var/tempo/traces"`
          withPath(path): { tempo+: { storage+: { trace+: { 'local'+: { path: path } } } } },
        },
        wal: {
          // Default: `"/var/tempo/wal"`
          withPath(path): { tempo+: { storage+: { trace+: { wal+: { path: path } } } } },
        },
        // Default: `"local"`
        withBackend(backend): { tempo+: { storage+: { trace+: { backend: backend } } } },
        withLocal(local_): { tempo+: { storage+: { trace+: { 'local': local_ } } } },
        // **Note:** This function merges passed data with existing values
        withLocalMixin(local_): { tempo+: { storage+: { trace+: { 'local'+: local_ } } } },
        withWal(wal): { tempo+: { storage+: { trace+: { wal: wal } } } },
        // **Note:** This function merges passed data with existing values
        withWalMixin(wal): { tempo+: { storage+: { trace+: { wal+: wal } } } },
      },
      withTrace(trace): { tempo+: { storage+: { trace: trace } } },
      // **Note:** This function merges passed data with existing values
      withTraceMixin(trace): { tempo+: { storage+: { trace+: trace } } },
    },
    // Configuration options for the backend scheduler, which creates the compaction and retention jobs. Replaces the compactor of Tempo 2.x. Compaction settings are inherited by the backend worker and override `tempo.retention`, unless overridden in `tempo.backendWorker.compaction`. Refers to: https://grafana.com/docs/tempo/latest/configuration/#backend-scheduler
    withBackendScheduler(backendScheduler): { tempo+: { backendScheduler: backendScheduler } },
    // Configuration options for the backend scheduler, which creates the compaction and retention jobs. Replaces the compactor of Tempo 2.x. Compaction settings are inherited by the backend worker and override `tempo.retention`, unless overridden in `tempo.backendWorker.compaction`. Refers to: https://grafana.com/docs/tempo/latest/configuration/#backend-scheduler
    //
    // **Note:** This function merges passed data with existing values
    withBackendSchedulerMixin(backendScheduler): { tempo+: { backendScheduler+: backendScheduler } },
    // Configuration options for the backend worker, which runs the jobs of the backend scheduler. Compaction settings override those inherited from `tempo.backendScheduler`, including the `block_retention` set by `tempo.retention`. Refers to: https://grafana.com/docs/tempo/latest/configuration/#backend-worker
    withBackendWorker(backendWorker): { tempo+: { backendWorker: backendWorker } },
    // Configuration options for the backend worker, which runs the jobs of the backend scheduler. Compaction settings override those inherited from `tempo.backendScheduler`, including the `block_retention` set by `tempo.retention`. Refers to: https://grafana.com/docs/tempo/latest/configuration/#backend-worker
    //
    // **Note:** This function merges passed data with existing values
    withBackendWorkerMixin(backendWorker): { tempo+: { backendWorker+: backendWorker } },
    withExtraArgs(extraArgs): { tempo+: { extraArgs: extraArgs } },
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { tempo+: { extraArgs+: extraArgs } },
    // Environment variables to add
    withExtraEnv(extraEnv): { tempo+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // Environment variables from secrets or configmaps to add to the ingester pods
    withExtraEnvFrom(extraEnvFrom): { tempo+: { extraEnvFrom: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // Environment variables from secrets or configmaps to add to the ingester pods
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvFromMixin(extraEnvFrom): { tempo+: { extraEnvFrom+: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // Environment variables to add
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvMixin(extraEnv): { tempo+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // Volume mounts to add
    withExtraVolumeMounts(extraVolumeMounts): { tempo+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Volume mounts to add
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { tempo+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Configuration options for the live-store, which holds recent traces in memory and flushes them to storage. Replaces the ingester of Tempo 2.x. Refers to: https://grafana.com/docs/tempo/latest/configuration/#live-store
    withLiveStore(liveStore): { tempo+: { liveStore: liveStore } },
    // Configuration options for the live-store, which holds recent traces in memory and flushes them to storage. Replaces the ingester of Tempo 2.x. Refers to: https://grafana.com/docs/tempo/latest/configuration/#live-store
    //
    // **Note:** This function merges passed data with existing values
    withLiveStoreMixin(liveStore): { tempo+: { liveStore+: liveStore } },
    withLivenessProbe(livenessProbe): { tempo+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { tempo+: { livenessProbe+: livenessProbe } },
    withMetricsGenerator(metricsGenerator): { tempo+: { metricsGenerator: metricsGenerator } },
    // **Note:** This function merges passed data with existing values
    withMetricsGeneratorMixin(metricsGenerator): { tempo+: { metricsGenerator+: metricsGenerator } },
    // Default: `false`
    withMultitenancyEnabled(multitenancyEnabled): { tempo+: { multitenancyEnabled: multitenancyEnabled } },
    // The standard overrides configuration section. This can include a `defaults` object for applying to all tenants (not to be confused with the `global` property of the same name, which overrides `max_byte_per_trace` for all tenants). For an example on how to enable the metrics generator using the `overrides` object, see the 'Activate metrics generator' section below. Refer to [Standard overrides](https://grafana.com/docs/tempo/latest/configuration/#standard-overrides) for more details.
    withOverrides(overrides): { tempo+: { overrides: overrides } },
    // The standard overrides configuration section. This can include a `defaults` object for applying to all tenants (not to be confused with the `global` property of the same name, which overrides `max_byte_per_trace` for all tenants). For an example on how to enable the metrics generator using the `overrides` object, see the 'Activate metrics generator' section below. Refer to [Standard overrides](https://grafana.com/docs/tempo/latest/configuration/#standard-overrides) for more details.
    //
    // **Note:** This function merges passed data with existing values
    withOverridesMixin(overrides): { tempo+: { overrides+: overrides } },
    // The `per tenant` aka `tenant-specific` runtime overrides. This allows overriding values set in the configuration on a per-tenant basis. Note that *all* values must be given for each per-tenant configuration block. Refer to [Runtime overrides](https://grafana.com/docs/tempo/latest/configuration/#runtime-overrides) and [Tenant-Specific overrides](https://grafana.com/docs/tempo/latest/configuration/#tenant-specific-overrides) documentation for more details.
    withPerTenantOverrides(perTenantOverrides): { tempo+: { per_tenant_overrides: perTenantOverrides } },
    // The `per tenant` aka `tenant-specific` runtime overrides. This allows overriding values set in the configuration on a per-tenant basis. Note that *all* values must be given for each per-tenant configuration block. Refer to [Runtime overrides](https://grafana.com/docs/tempo/latest/configuration/#runtime-overrides) and [Tenant-Specific overrides](https://grafana.com/docs/tempo/latest/configuration/#tenant-specific-overrides) documentation for more details.
    //
    // **Note:** This function merges passed data with existing values
    withPerTenantOverridesMixin(perTenantOverrides): { tempo+: { per_tenant_overrides+: perTenantOverrides } },
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { tempo+: { pullPolicy: pullPolicy } },
    // Configuration options for the querier. Refers to: https://grafana.com/docs/tempo/latest/configuration/#querier
    withQuerier(querier): { tempo+: { querier: querier } },
    // Configuration options for the querier. Refers to: https://grafana.com/docs/tempo/latest/configuration/#querier
    //
    // **Note:** This function merges passed data with existing values
    withQuerierMixin(querier): { tempo+: { querier+: querier } },
    // Configuration options for the query-fronted. Refers to: https://grafana.com/docs/tempo/latest/configuration/#query-frontend
    withQueryFrontend(queryFrontend): { tempo+: { queryFrontend: queryFrontend } },
    // Configuration options for the query-fronted. Refers to: https://grafana.com/docs/tempo/latest/configuration/#query-frontend
    //
    // **Note:** This function merges passed data with existing values
    withQueryFrontendMixin(queryFrontend): { tempo+: { queryFrontend+: queryFrontend } },
    withReadinessProbe(readinessProbe): { tempo+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { tempo+: { readinessProbe+: readinessProbe } },
    withReceivers(receivers): { tempo+: { receivers: receivers } },
    // **Note:** This function merges passed data with existing values
    withReceiversMixin(receivers): { tempo+: { receivers+: receivers } },
    // Default: `"docker.io"`
    withRegistry(registry): { tempo+: { registry: registry } },
    // If true, Tempo will report anonymous usage data about the shape of a deployment to Grafana Labs
    //
    // Default: `true`
    withReportingEnabled(reportingEnabled): { tempo+: { reportingEnabled: reportingEnabled } },
    // Default: `"grafana/tempo"`
    withRepository(repository): { tempo+: { repository: repository } },
    withResources(resources): { tempo+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { tempo+: { resources+: resources } },
    // Duration to keep blocks. Rendered into `backend_worker.compaction.block_retention`, where Tempo enforces retention, and `backend_scheduler.provider.compaction.compaction.block_retention`. Explicit compaction settings in `tempo.backendScheduler` or `tempo.backendWorker` take precedence.
    //
    // Default: `"24h"`
    withRetention(retention): { tempo+: { retention: retention } },
    withSecurityContext(securityContext): { tempo+: { securityContext: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { tempo+: { securityContext+: securityContext } },
    withServer(server): { tempo+: { server: server } },
    // **Note:** This function merges passed data with existing values
    withServerMixin(server): { tempo+: { server+: server } },
    withStorage(storage): { tempo+: { storage: storage } },
    // **Note:** This function merges passed data with existing values
    withStorageMixin(storage): { tempo+: { storage+: storage } },
    // Default: `false`
    withStreamOverHttpEnabled(streamOverHttpEnabled): { tempo+: { streamOverHttpEnabled: streamOverHttpEnabled } },
    // Default: `""`
    withTag(tag): { tempo+: { tag: tag } },
    // Default: `"RollingUpdate"`
    withUpdateStrategy(updateStrategy): { tempo+: { updateStrategy: updateStrategy } },
  },
  tempoQuery: {
    ingress: {
      // Transforms each element using the function f.
      mapExtraPaths(f): { tempoQuery+: { ingress+: { extraPaths: std.map(f, super.extraPaths) } } },
      // Transforms each element using the function f.
      mapHosts(f): { tempoQuery+: { ingress+: { hosts: std.map(f, super.hosts) } } },
      // Transforms each element using the function f.
      mapTls(f): { tempoQuery+: { ingress+: { tls: std.map(f, super.tls) } } },
      withAnnotations(annotations): { tempoQuery+: { ingress+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { tempoQuery+: { ingress+: { annotations+: annotations } } },
      // Default: `false`
      withEnabled(enabled): { tempoQuery+: { ingress+: { enabled: enabled } } },
      withExtraPaths(extraPaths): { tempoQuery+: { ingress+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      // **Note:** This function appends passed data to existing values
      withExtraPathsMixin(extraPaths): { tempoQuery+: { ingress+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      withHosts(hosts): { tempoQuery+: { ingress+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } } },
      // **Note:** This function appends passed data to existing values
      withHostsMixin(hosts): { tempoQuery+: { ingress+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } } },
      withLabels(labels): { tempoQuery+: { ingress+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { tempoQuery+: { ingress+: { labels+: labels } } },
      // Default: `"/"`
      withPath(path): { tempoQuery+: { ingress+: { path: path } } },
      // Default: `"Prefix"`
      withPathType(pathType): { tempoQuery+: { ingress+: { pathType: pathType } } },
      withTls(tls): { tempoQuery+: { ingress+: { tls: if std.isArray(v=tls) then tls else [tls] } } },
      // **Note:** This function appends passed data to existing values
      withTlsMixin(tls): { tempoQuery+: { ingress+: { tls+: if std.isArray(v=tls) then tls else [tls] } } },
    },
    // Transforms each element using the function f.
    mapExtraEnv(f): { tempoQuery+: { extraEnv: std.map(f, super.extraEnv) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { tempoQuery+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    service: {
      // Default: `16686`
      withPort(port): { tempoQuery+: { service+: { port: port } } },
    },
    // if False the tempo-query container is not deployed
    //
    // Default: `false`
    withEnabled(enabled): { tempoQuery+: { enabled: enabled } },
    withExtraArgs(extraArgs): { tempoQuery+: { extraArgs: extraArgs } },
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { tempoQuery+: { extraArgs+: extraArgs } },
    // Environment variables to add
    withExtraEnv(extraEnv): { tempoQuery+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // Environment variables to add
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvMixin(extraEnv): { tempoQuery+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // Volume mounts to add
    withExtraVolumeMounts(extraVolumeMounts): { tempoQuery+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Volume mounts to add
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { tempoQuery+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    withIngress(ingress): { tempoQuery+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { tempoQuery+: { ingress+: ingress } },
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { tempoQuery+: { pullPolicy: pullPolicy } },
    // Default: `"grafana/tempo-query"`
    withRepository(repository): { tempoQuery+: { repository: repository } },
    withResources(resources): { tempoQuery+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { tempoQuery+: { resources+: resources } },
    withSecurityContext(securityContext): { tempoQuery+: { securityContext: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { tempoQuery+: { securityContext+: securityContext } },
    withService(service): { tempoQuery+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { tempoQuery+: { service+: service } },
    withTag(tag): { tempoQuery+: { tag: tag } },
  },
  // Affinity for pod assignment. See: https://kubernetes.io/docs/concepts/configuration/assign-pod-node/#affinity-and-anti-affinity
  withAffinity(affinity): { affinity: affinity },
  // Affinity for pod assignment. See: https://kubernetes.io/docs/concepts/configuration/assign-pod-node/#affinity-and-anti-affinity
  //
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  // Annotations for the StatefulSet
  withAnnotations(annotations): { annotations: annotations },
  // Annotations for the StatefulSet
  //
  // **Note:** This function merges passed data with existing values
  withAnnotationsMixin(annotations): { annotations+: annotations },
  // Tempo configuration file contents (default: Dynamically generated tempo configmap)
  //
  // Default: `"stream_over_http_enabled: {{ .Values.tempo.streamOverHttpEnabled }}\nmemberlist:\n  cluster_label: \"{{ .Release.Name }...`
  withConfig(config): { config: config },
  // Add extra containers to the Tempo StatefulSet
  withExtraContainers(extraContainers): { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] },
  // Add extra containers to the Tempo StatefulSet
  //
  // **Note:** This function appends passed data to existing values
  withExtraContainersMixin(extraContainers): { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] },
  withExtraLabels(extraLabels): { extraLabels: extraLabels },
  // **Note:** This function merges passed data with existing values
  withExtraLabelsMixin(extraLabels): { extraLabels+: extraLabels },
  // Volumes to add
  withExtraVolumes(extraVolumes): { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // Volumes to add
  //
  // **Note:** This function appends passed data to existing values
  withExtraVolumesMixin(extraVolumes): { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // Overrides the chart's computed fullname
  //
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withGlobal(global): { global: global },
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  // hostAliases to add
  withHostAliases(hostAliases): { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  // hostAliases to add
  //
  // **Note:** This function appends passed data to existing values
  withHostAliasesMixin(hostAliases): { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  // Add initContainers to the Tempo StatefulSet
  withInitContainers(initContainers): { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] },
  // Add initContainers to the Tempo StatefulSet
  //
  // **Note:** This function appends passed data to existing values
  withInitContainersMixin(initContainers): { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] },
  // labels for tempo
  withLabels(labels): { labels: labels },
  // labels for tempo
  //
  // **Note:** This function merges passed data with existing values
  withLabelsMixin(labels): { labels+: labels },
  // Overrides the chart's name
  //
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  withNetworkPolicy(networkPolicy): { networkPolicy: networkPolicy },
  // **Note:** This function merges passed data with existing values
  withNetworkPolicyMixin(networkPolicy): { networkPolicy+: networkPolicy },
  // Node labels for pod assignment. See: https://kubernetes.io/docs/user-guide/node-selection/
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // Node labels for pod assignment. See: https://kubernetes.io/docs/user-guide/node-selection/
  //
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  withPersistence(persistence): { persistence: persistence },
  // **Note:** This function merges passed data with existing values
  withPersistenceMixin(persistence): { persistence+: persistence },
  // Pod Annotations
  withPodAnnotations(podAnnotations): { podAnnotations: podAnnotations },
  // Pod Annotations
  //
  // **Note:** This function merges passed data with existing values
  withPodAnnotationsMixin(podAnnotations): { podAnnotations+: podAnnotations },
  // Pod (extra) Labels
  withPodLabels(podLabels): { podLabels: podLabels },
  // Pod (extra) Labels
  //
  // **Note:** This function merges passed data with existing values
  withPodLabelsMixin(podLabels): { podLabels+: podLabels },
  // The name of the PriorityClass
  withPriorityClassName(priorityClassName): { priorityClassName: priorityClassName },
  // Define the amount of instances
  //
  // Default: `1`
  withReplicas(replicas): { replicas: replicas },
  // BETA: Configure the gateway routes for the chart here. More routes can be added by adding a dictionary key like the 'main' route. Being BETA this can/will change in the future without notice, do not use unless you want to take that risk [[ref]](https://gateway-api.sigs.k8s.io/references/spec/#gateway.networking.k8s.io%2fv1alpha2)
  withRoute(route): { route: route },
  // BETA: Configure the gateway routes for the chart here. More routes can be added by adding a dictionary key like the 'main' route. Being BETA this can/will change in the future without notice, do not use unless you want to take that risk [[ref]](https://gateway-api.sigs.k8s.io/references/spec/#gateway.networking.k8s.io%2fv1alpha2)
  //
  // **Note:** This function merges passed data with existing values
  withRouteMixin(route): { route+: route },
  // securityContext for container
  withSecurityContext(securityContext): { securityContext: securityContext },
  // securityContext for container
  //
  // **Note:** This function merges passed data with existing values
  withSecurityContextMixin(securityContext): { securityContext+: securityContext },
  withService(service): { service: service },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  withServiceMonitor(serviceMonitor): { serviceMonitor: serviceMonitor },
  // **Note:** This function merges passed data with existing values
  withServiceMonitorMixin(serviceMonitor): { serviceMonitor+: serviceMonitor },
  withTempo(tempo): { tempo: tempo },
  // **Note:** This function merges passed data with existing values
  withTempoMixin(tempo): { tempo+: tempo },
  withTempoQuery(tempoQuery): { tempoQuery: tempoQuery },
  // **Note:** This function merges passed data with existing values
  withTempoQueryMixin(tempoQuery): { tempoQuery+: tempoQuery },
  // Tolerations for pod assignment. See: https://kubernetes.io/docs/concepts/configuration/taint-and-toleration/
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Tolerations for pod assignment. See: https://kubernetes.io/docs/concepts/configuration/taint-and-toleration/
  //
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
}
