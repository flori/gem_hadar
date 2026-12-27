require 'camel'
require 'const_conf'

# A module that provides per-script Camel client configuration for GemHadar.
#
# This module reads a single JSON blob from the `GEM_HADAR_CAMEL` environment
# variable. The blob describes the OpenAI-compatible endpoint, the model to
# use, and any client or model options. It mirrors the per-script Camel config
# pattern used by the `utils` tooling.
#
# @example Configuring the Camel client
#   export GEM_HADAR_CAMEL='{"base_url":"http://user:pass@host:9292",
#     "model":"qwen3-27b","client_options":{"read_timeout":3600,
#     "connect_timeout":60},"model_options":{}}'
module GemHadarConfig
  include ConstConf
  plugin ConstConf::JSONPlugin

  description 'gem_hadar Camel client configuration'
  prefix 'GEM_HADAR'

  CAMEL = set do
    description 'JSON: base_url, model, client_options, model_options'
    decode json
    check do
      value or next true
      value.base_url.present? && value.model.present?
    end
  end
end

class GemHadar
  # A module that provides Camel AI integration support for GemHadar.
  #
  # This module generates responses from an OpenAI-compatible inference engine
  # through the `Camel::Client`, using the configuration supplied via the
  # `GEM_HADAR_CAMEL` environment variable.
  module CamelSupport
    # Generates a response from an AI model using the Camel::Client.
    #
    # This method reads the `GEM_HADAR_CAMEL` configuration, builds a
    # `Camel::Client` from the supplied client options, and issues a
    # non-streaming, non-thinking generation request.
    #
    # @param system [ String ] the system prompt for the AI model
    # @param prompt [ String ] the user prompt to generate a response to
    #
    # @return [ String ] the generated response from the AI model
    #
    # @raise [ RuntimeError ] if the `GEM_HADAR_CAMEL` environment variable is
    #   not set or fails validation
    def camel_generate(system:, prompt:)
      cfg           = GemHadarConfig::CAMEL? or
        abort 'Need configuration GEM_HADAR_CAMEL env var'
      base_url      = Camel.base_url(cfg.base_url)
      model         = cfg.model
      client_config = Camel::Client::Config[cfg.client_options.to_h]
      client_config.base_url = base_url
      client  = Camel::Client.configure_with(client_config)
      options = Camel::Options.from_hash(cfg.model_options.to_h)
      client.generate(model:, system:, prompt:, options:, stream: false, think: false)
        .response
    end
  end
end
