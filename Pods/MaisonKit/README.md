# MaisonKit

![Tests](https://github.com/lvmh-clienteling/maisonkit/workflows/Test/badge.svg)
![Documentation](https://github.com/lvmh-clienteling/maisonkit/workflows/Documentation/badge.svg)
![SwiftLint](https://github.com/lvmh-clienteling/maisonkit/workflows/SwiftLint/badge.svg)

For MaisonKit's latest documentation, visit [our documentation site](https://lvmh-clienteling.github.io/maisonkit-docs/master/)

## Example

To run the example project, clone the repo, run `bundle` from the base folder and then and run `bundle exec pod install` from the Example directory.

## Requirements

- Cocoapods

## Installation

MaisonKit is available through [CocoaPods](https://cocoapods.org). To install
it, simply add the following line to your Podfile:

```ruby
pod 'MaisonKit'
```

then change directory to the `Example` directory and run

```bash
bundle exec pod install
```

## Development

To get started developing for MaisonKit, visit [our getting started guide](https://lvmh-clienteling.github.io/maisonkit-docs/master/getting-started.html)

### Testing

To run the tests run `bundle exec fastlane test`

## Releasing a new version of this pod

To release a new version of this pod, use the `release-maisonkit` GitHub action. You can find it in the actions tab: https://github.com/lvmh-clienteling/maisonkit/actions.

## Releasing a new version of the example app to stakeholders

Releases of the staging app go out to a limited number of testers every Monday, Wednesday and Friday nights. These releases are automated via GitHub actions. If you would like to be included in these releases, please contact the MaisonKit team.

Releases to production are done via the `Distribute` [GitHub action](https://github.com/lvmh-clienteling/maisonkit/actions/workflows/distribution.yml). Releases are also automated when a new version of MaisonKit is released. This action builds the production configuration of the app, signs it, and uploads it to TestFlight. Once the build has been processed it is released to a small number of stakeholders.

## License

MaisonKit is under a private license.
