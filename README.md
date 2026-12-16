# gexis-curator sample plugins

Samples for authors of [gexis-curator](https://github.com/gcarstoiu/gexis-curator) plugins,
and the plugins its [catalogue](https://github.com/gcarstoiu/gexis-curator-plugins) was first
tested with. They are not offered to users: the catalogue lists them only while a test runs.

- [`sample-short-tracks`](sample-short-tracks): a `report_check` plugin. In the health
  report, it lists albums with tracks shorter than a length you set (30 seconds unless set).

Each sample follows the
[plugin contract](https://github.com/gcarstoiu/gexis-curator/blob/main/docs/PLUGIN-CONTRACT.md).
To try one, copy its folder into the curator's plugins folder (`/config/plugins`) and switch
it on in Plugins.

## Packaging

`./package.sh <id>` writes `out/<id>-<version>.tar.gz` with the curator's own packer, which
runs the same check as the catalogue. Each version is published on a release tagged
`<id>-<version>`, with that file attached.

## Licence

GNU General Public License, version 3 or later ([LICENSE](LICENSE)).
