require 'gem_hadar'

GemHadar do
  name           'gem_hadar'
  module_type    :class
  author         'Florian Frank'
  email          'flori@ping.de'
  homepage       "https://github.com/flori/#{name}"
  summary        'Library for the development of Ruby Gems'
  description    'This library contains some useful functionality to support the development of Ruby Gems'
  spec_dir       'spec'
  ignore         '.*.sw[pon]', 'pkg', 'Gemfile.lock', '.AppleDouble',
    '.bundle', '.yardoc', 'doc', 'tags', 'cscope.out', 'coverage'
  package_ignore '.gitignore', 'VERSION'
  readme         'README.md'

  executables << 'gem_hadar'

  github_workflows(
    'static.yml' => { branches: '[ "master" ]' }
  )

  dependency 'tins',           '~> 1.56'
  dependency 'term-ansicolor', '~> 1.0'
  dependency 'infobar',        '~> 0.11'
  dependency 'openssl',        '>= 3.3.1'
  dependency 'json',           '>= 2.0'
  dependency 'const_conf',     '>= 0.11'
  dependency 'camel'
  dependency 'mize'
  dependency 'rake'
  dependency 'yard'
  dependency 'net-http'
  dependency 'uri'
  dependency 'fileutils'
  dependency 'erb'
  development_dependency 'all_images'
  development_dependency 'rspec', '~> 3.13'
  development_dependency 'simplecov'

  licenses << 'MIT'
end
