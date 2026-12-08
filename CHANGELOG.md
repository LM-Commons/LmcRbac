# Changelog

All notable changes to this project are documented in this file.

## 2.5.1 - TBD

### Added

- Nothing.

### Changed

- Nothing.

### Deprecated

- Nothing.

### Removed

- Nothing.

### Fixed

- Nothing.

## [2.5.0](https://github.com/LM-Commons/LmcRbac/releases/tag/2.5.0) - 2026-12-08

##### Release Notes for [2.5.0](https://github.com/LM-Commons/LmcRbac/milestone/16)

Feature release (minor)
- Support for PHP 8.6

##### 2.5.0

- Total issues resolved: **2**
- Total pull requests resolved: **6**
- Total contributors: **1**

###### Documentation

 - [189: Added CHANGELOG file](https://github.com/LM-Commons/LmcRbac/pull/189) thanks to @visto9259
 - [171: Improved documentation for Lmc\Rbac\Role\Doctrine\ObjectRepositoryRoleProvider](https://github.com/LM-Commons/LmcRbac/pull/171) thanks to @visto9259

###### Enhancement

 - [187: Added support for PHP 8.6](https://github.com/LM-Commons/LmcRbac/pull/187) thanks to @visto9259

QA
--

 - [184: Fixed minor GH action schema issues in continuous-integration.yml](https://github.com/LM-Commons/LmcRbac/pull/184) thanks to @visto9259
 - [183: Added dev dependency to phpunit 13](https://github.com/LM-Commons/LmcRbac/pull/183) thanks to @visto9259
 - [182: Upgrade to psalm v7 and a few QA fixes](https://github.com/LM-Commons/LmcRbac/pull/182) thanks to @visto9259

###### Dependencies

 - [177: Add support for PHP 8.6](https://github.com/LM-Commons/LmcRbac/issues/177) thanks to @visto9259


## [2.4.0](https://github.com/LM-Commons/LmcRbac/releases/tag/2.4.0) - 2026-04-21

##### Release Notes for [2.4.0](https://github.com/LM-Commons/LmcRbac/milestone/13)

Feature release (minor)

##### 2.4.0

- Total issues resolved: **0**
- Total pull requests resolved: **3**
- Total contributors: **1**

###### documentation

 - [169: Adjusted README](https://github.com/LM-Commons/LmcRbac/pull/169) thanks to @visto9259

###### dependencies

 - [168: Upgraded phpunit to v12. Replaced mocks without expectations by stubs](https://github.com/LM-Commons/LmcRbac/pull/168) thanks to @visto9259
 - [167: Dropped support for PHP 8.2.  Upgraded dependencies for psalm.](https://github.com/LM-Commons/LmcRbac/pull/167) thanks to @visto9259

## [2.3.0](https://github.com/LM-Commons/LmcRbac/releases/tag/2.3.0) - 2025-12-10

##### Release Notes for [2.3.0](https://github.com/LM-Commons/LmcRbac/milestone/8)

Next minor release (no breaking changes)

- Deprecated Lmc\Rbac\Role\ObjectRepositoryRoleProvider which is now implenent in a separate package lm-common/lmc-rbac-role-provider-doctrine-orm

##### 2.3.0

- Total issues resolved: **1**
- Total pull requests resolved: **11**
- Total contributors: **2**

###### documentation

 - [160: Created version 2.3 of the documentation.](https://github.com/LM-Commons/LmcRbac/pull/160) thanks to @visto9259
 - [156: Updated description in composer.json](https://github.com/LM-Commons/LmcRbac/pull/156) thanks to @visto9259
 - [155: Updates badges, requirements, install instructions in README.md](https://github.com/LM-Commons/LmcRbac/pull/155) thanks to @visto9259
 - [154: Delete CHANGELOG.md file](https://github.com/LM-Commons/LmcRbac/pull/154) thanks to @visto9259
 - [153: Updated license to BSD-3](https://github.com/LM-Commons/LmcRbac/pull/153) thanks to @visto9259

###### enhancement

 - [159: Deprecated ObjectRepositoryRoleProvider and related classes](https://github.com/LM-Commons/LmcRbac/pull/159) thanks to @visto9259
 - [157: Adding Unauthorized exception and RoleFactoryInterface](https://github.com/LM-Commons/LmcRbac/pull/157) thanks to @visto9259

###### dependencies,enhancement

 - [158: Enabled native lazy object in ORM config for PHP version &gt;=8.4. Added dependencies on doctrine/persistence v4 and symfony/cache on v7 and v8](https://github.com/LM-Commons/LmcRbac/pull/158) thanks to @visto9259
 - [150: Added support for ServiceManager v4](https://github.com/LM-Commons/LmcRbac/pull/150) thanks to @visto9259

 - [149: Merge release 2.2.2 into 2.3.x](https://github.com/LM-Commons/LmcRbac/pull/149) thanks to @github-actions[bot]
 - [145: Merge release 2.2.1 into 2.3.x](https://github.com/LM-Commons/LmcRbac/pull/145) thanks to @github-actions[bot]

## [2.2.2](https://github.com/LM-Commons/LmcRbac/releases/tag/2.2.2) - 2025-11-28

##### Release Notes for [2.2.2](https://github.com/LM-Commons/LmcRbac/milestone/10)

2.2.x bugfix release (patch)

##### 2.2.2

- Total issues resolved: **1**
- Total pull requests resolved: **1**
- Total contributors: **1**

###### bug

 - [148: Fixed the invalid use of a PHPUnit assertion in src code.  Issue #147](https://github.com/LM-Commons/LmcRbac/pull/148) thanks to @visto9259

## [2.2.1](https://github.com/LM-Commons/LmcRbac/releases/tag/2.2.1) - 2025-11-24

##### Release Notes for [2.2.1](https://github.com/LM-Commons/LmcRbac/milestone/9)

2.2.x bugfix release (patch)

##### 2.2.1

- Total issues resolved: **0**
- Total pull requests resolved: **1**
- Total contributors: **1**

###### bug

 - [144: Remove final attribute in ModuleOptions.php. Replaced by annotation t&hellip;](https://github.com/LM-Commons/LmcRbac/pull/144) thanks to @visto9259

## [2.2.0](https://github.com/LM-Commons/LmcRbac/releases/tag/2.2.0) - 2025-11-24

##### Release Notes for [2.2.0](https://github.com/LM-Commons/LmcRbac/milestone/7)

Next minor release (no breaking changes)

##### 2.2.0

- Total issues resolved: **3**
- Total pull requests resolved: **12**
- Total contributors: **3**

###### documentation,enhancement

 - [143: Added support for Php 8.5. Minor fiix in documentation](https://github.com/LM-Commons/LmcRbac/pull/143) thanks to @visto9259

###### renovate

 - [141: Update actions/checkout action to v6](https://github.com/LM-Commons/LmcRbac/pull/141) thanks to @renovate[bot]
 - [134: Update dependency node to v24](https://github.com/LM-Commons/LmcRbac/pull/134) thanks to @renovate[bot]
 - [133: Update actions/setup-node action to v6](https://github.com/LM-Commons/LmcRbac/pull/133) thanks to @renovate[bot]
 - [131: Update actions/checkout action to v5](https://github.com/LM-Commons/LmcRbac/pull/131) thanks to @renovate[bot]
 - [130: Update dependency node to v22](https://github.com/LM-Commons/LmcRbac/pull/130) thanks to @renovate[bot]

###### enhancement

 - [138: Dropped php 8.1, upgraded to Psalm v6, phpunit 11,  removed Prophecy, fix coding issues](https://github.com/LM-Commons/LmcRbac/pull/138) thanks to @visto9259
 - [136: Relaxed the use of IdentittyInterface. Fixed Markdown linting issues](https://github.com/LM-Commons/LmcRbac/pull/136) thanks to @visto9259

###### documentation

 - [137: Updated documentation](https://github.com/LM-Commons/LmcRbac/pull/137) thanks to @visto9259
 - [120: Fixed quick-start.md in both current and 2.0 versions](https://github.com/LM-Commons/LmcRbac/pull/120) thanks to @visto9259

###### dependencies

 - [128: Updated docusaurus to v3.8.1 and react to v19. Updated lock file](https://github.com/LM-Commons/LmcRbac/pull/128) thanks to @visto9259

###### dependencies,javascript

 - [126: Bump http-proxy-middleware from 2.0.7 to 2.0.9 in /docs](https://github.com/LM-Commons/LmcRbac/pull/126) thanks to @dependabot[bot]

## [2.1.1](https://github.com/LM-Commons/LmcRbac/releases/tag/2.1.1) - 2025-01-04

##### Release Notes for [2.1.1](https://github.com/LM-Commons/LmcRbac/milestone/6)

Patch release

##### 2.1.1

- Total issues resolved: **0**
- Total pull requests resolved: **1**
- Total contributors: **1**

###### documentation,good first issue

 - [118: Updated example in quick-start.md](https://github.com/LM-Commons/LmcRbac/pull/118) thanks to @riceri

## [2.1.0](https://github.com/LM-Commons/LmcRbac/releases/tag/2.1.0) - 2025-01-02

##### Release Notes for [2.1.0](https://github.com/LM-Commons/LmcRbac/milestone/3)

Added support for PHP 8.4
Updated dependencies


##### 2.1.0

- Total issues resolved: **0**
- Total pull requests resolved: **7**
- Total contributors: **2**

###### dependencies,enhancement

 - [116: Added support for PHP 8 4 and moved to laminas CI workflow](https://github.com/LM-Commons/LmcRbac/pull/116) thanks to @visto9259

###### dependencies

 - [107: Bump express from 4.19.2 to 4.21.1 in /docs](https://github.com/LM-Commons/LmcRbac/pull/107) thanks to @dependabot[bot]
 - [102: Bump http-proxy-middleware from 2.0.6 to 2.0.7 in /docs](https://github.com/LM-Commons/LmcRbac/pull/102) thanks to @dependabot[bot]
 - [101: Bump webpack from 5.93.0 to 5.95.0 in /docs](https://github.com/LM-Commons/LmcRbac/pull/101) thanks to @dependabot[bot]
 - [88: Bump micromatch from 4.0.7 to 4.0.8 in /docs](https://github.com/LM-Commons/LmcRbac/pull/88) thanks to @dependabot[bot]

 - [104: Add release automation](https://github.com/LM-Commons/LmcRbac/pull/104) thanks to @visto9259
 - [103: Updated renovate config to use common renovate configuration](https://github.com/LM-Commons/LmcRbac/pull/103) thanks to @visto9259

## [1.5.0](https://github.com/LM-Commons/LmcRbac/releases/tag/1.5.0) - 2024-12-10

##### Release Notes for [1.5.0](https://github.com/LM-Commons/LmcRbac/milestone/4)

Minor release

##### 1.5.0

- Total issues resolved: **0**
- Total pull requests resolved: **1**
- Total contributors: **1**

###### dependencies

 - [113: Update php 8 4](https://github.com/LM-Commons/LmcRbac/pull/113) thanks to @visto9259

## [2.0.0](https://github.com/LM-Commons/LmcRbac/releases/tag/2.0.0) - 2024-09-10

### Version 2.0.0 

LmcRbac v2 is a major version upgrade with many major breaking changes that prevent straightforward upgrading.

#### Major changes
LmcRbac v2 is now based on Role and Rbac classes from laminas-permissions-rbac. All services have been updated to use these classes and interfaces.

Refer to #16 for details and rationale for version 2.

##### Namespace change
- The namespace has been changed from LmcRbac to Lmc\Rbac. Please review your code to replace LmcRbac namespace by Lmc\Rbac namespace.

##### Deprecations and removals
- LmcRbac\HierarchicalRole, LmcRbac\Role and LmcRbac\RoleInterface has been deleted. Use the equivalent classes from laminas-permissions-rbac instead.
- The factories for services have been refactored from the src/Container folder to be colocated with the service that a factory is creating. All factories in the src/Container has been deleted.
- The AssertionContainer class, interface and factory have been deprecated and replaced by AssertionPluginManager class, interface and factory.

## [2.0.0-alpha.1](https://github.com/LM-Commons/LmcRbac/releases/tag/2.0.0-alpha.1) - 2024-08-30 (pre-release)

This is an alpha release of v2.0.0

## [v1.4.1](https://github.com/LM-Commons/LmcRbac/releases/tag/v1.4.1) - 2024-07-11

#### Changes
- None

#### Updated dependencies
- Updated docusaurus to 3.4.0

#### Updated documentation
- Updated source for website

#### Updated testing
- None

#### Breaking change
- None

## [v1.4.0](https://github.com/LM-Commons/LmcRbac/releases/tag/v1.4.0) - 2024-05-23

#### Changes
- In previous versions, the role provider was created by providing a factory or alias for `RoleProviderInterface`.  Starting with this version, the Role Provider passed to `RoleService` is the role provider defined in the `'lmc_rbac'` configuration. (#45)
- Updated `RoleServiceFactory` to use the role provider defined by the `'role_provider'` key in the `'lmc_rbac'` configuration. (#45)
- Updated `ModuleOptions` to set the default role provider to `InMemoryRoleProvider` (#45)

#### Updated dependencies
- None

#### Updated documentation
- None

#### Updated testing
- Updated test cases for the above changes (#45)
- Update php-cs-fixer to replace deprecated standard (#42)

#### Breaking change
- See changes above

## [v1.3.1](https://github.com/LM-Commons/LmcRbac/releases/tag/v1.3.1) - 2024-05-16

#### Updated dependencies
- None
- Made PHP requirements more explicit

#### Updated documentation
- Minor updates on PHP requirements in README

#### Updated testing
- Fixed issues releated to the upgrade to php-cs-fixer v3 (#38)

#### Breaking change
- None

## [v1.3.0](https://github.com/LM-Commons/LmcRbac/releases/tag/v1.3.0) - 2024-04-26

#### Updated dependencies
- doctrine/persistence v2 & v3
- phpunit v10
- php-cs-fixer v3

#### Updated documentation
- Added documentation websire using Docusaurus under [LM-Commons](https://lm-commons.github.io/LmcRbac)

#### Updated testing
- Removed Travis CI
- Added GitHub Actions for CI testing (PHP 8.1, 8.2 , 8.3)

#### Breaking change
- None

## [v1.2.0](https://github.com/LM-Commons/LmcRbac/releases/tag/v1.2.0) - 2021-06-23

#### Updated dependency to PHP 8.0
- Updated composer.json
- Updated travis-ci configuration

#### Updated documentation
- None

#### Breaking change
- None

## [v1.1.0](https://github.com/LM-Commons/LmcRbac/releases/tag/v1.1.0) - 2021-02-06

#### Updated dependency to doctrine/persistence v2
- Updated composer.json

#### Updated documentation
- Removed the docs folder which was to related to this library

#### Breaking change
- If doctrine/persistence v1 is required, use LmcRbac v1.0.x

## [v1.0.2](https://github.com/LM-Commons/LmcRbac/releases/tag/v1.0.2) - 2021-02-06

#### Added dependency on doctrine/persistence v1
- Dependency added to composer.json

#### Updated documentation
- Removed the docs folder which was to related to this library

#### Upgrade
- If doctrine/persistence v2 is required, use LmcRbac v1.1.0 and above

## [v1.0.1](https://github.com/LM-Commons/LmcRbac/releases/tag/v1.0.1) - 2021-01-23

#### Fixed documentation

- Updated the links to badges

#### Composer

- Updated links to homepage
- Updated org name

#### CI Testing

- Dropped testing against PHP 7.2
- Prevented issues with xdebug when testing coverage

## [1.0.0](https://github.com/LM-Commons/LmcRbac/releases/tag/1.0.0) - 2020-10-02

What used to be [ZF-Commons/ZfcRbac:3.0.0-alpha.1](https://github.com/ZF-Commons/zfc-rbac/releases/tag/3.0.0-alpha.1) has now been released as LM-Commons/LmcRbac:1.0.0

- It moved to lm-commons
- now uses laminas namespace

see [upgrade](https://github.com/Lm-Commons/LmcRbac/blob/master/UPGRADE.md) instructions

