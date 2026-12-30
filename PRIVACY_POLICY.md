# Privacy Policy

Thank you for using MyDevice!!!!!. We take your privacy seriously. This privacy policy explains how the app handles your data.

## Data Collection

MyDevice!!!!! **does not collect, upload, or share any personal information**. The app contains no analytics, advertising trackers, or data collection of any kind.

## Data Storage

All data you enter in the app — device information, specs, cover images, and settings — is stored locally on your device. Choose a custom local folder before setting up WebDAV sync (**Desktop Version Only**).

## Network Access

MyDevice!!!!! accesses the internet only in the following situations:

- **CPU/GPU chip search** *(full flavor only)*: When you actively search for chip specifications, the app sends requests to TechPowerUp (techpowerup.com), AMD (amd.com), and Intel (intel.com) to retrieve publicly available hardware information such as model names, architectures, core counts, and frequencies. Locating those pages also sends your search term to Startpage (startpage.com), which the app uses purely to resolve a product URL. **This feature is not included in versions distributed through the App Store or Google Play.**
- **Device spec search** *(full flavor only)*: When you actively search for a device, the app sends the text you typed to Notebookcheck (notebookcheck.net) and PhoneDB (phonedb.net), for Apple products also to Apple Support (support.apple.com), and, only when none of these finds the device, to Wikipedia (en.wikipedia.org), to retrieve publicly available specifications such as chipset, memory, display, battery, operating system, and release date. If you then choose to download a device image, the app fetches that image from the same source (Apple's and Wikimedia's image servers for those two). **This feature is not included in versions distributed through the App Store or Google Play.**
- **Map tiles**: When you use the map view to set or display device locations, the app loads map tile images from OpenStreetMap (tile.openstreetmap.org).
- **Exchange rates**: If automatic exchange-rate updates are enabled or you refresh rates manually, the app requests rates from open.er-api.com. Only the base currency code is sent; no device or financial records are transmitted.
- **WebDAV sync**: If you enable WebDAV cloud sync, the app sends your data to a WebDAV server that you configure yourself. The app does not send data to any other server. The server check can create missing folders along the path you select and retry a temporary test file if locked. After confirmation, SQLite keeps the current records and history on this device. The server receives record changes and referenced images in a subfolder of the selected folder. These objects are readable by the server. Use HTTPS. Existing local and remote files are retained.

No other network communication takes place.

## Third-Party Services

The full-featured version of the app uses the following third-party data sources for chip and device search:

- TechPowerUp (techpowerup.com)
- AMD (amd.com)
- Intel (intel.com)
- Startpage (startpage.com) — used only to locate the chip pages above
- Notebookcheck (notebookcheck.net)
- PhoneDB (phonedb.net)
- Apple Support (support.apple.com, cdsassets.apple.com)
- Wikipedia (en.wikipedia.org, upload.wikimedia.org)

The app also uses the following service regardless of flavor:

- OpenStreetMap (openstreetmap.org) — Map tile provider
- open.er-api.com — Currency exchange-rate provider

These services have their own privacy policies, which we encourage you to review. MyDevice!!!!! only retrieves publicly available hardware information, map tiles, and currency rates, and does not send any of your personal data to these services.

**Note:** Versions distributed through the App Store and Google Play (store flavor) do not include the online chip or device search features, and do not connect to TechPowerUp, AMD, Intel, Startpage, Notebookcheck, PhoneDB, Apple Support, or Wikipedia.

## On-Device AI (optional, since 1.6.0)

The Financial Overview, Services and Data Sets pages can optionally show short summaries and suggestions written by the language model built into your device — Gemini Nano through Android AICore, or the model that is part of Apple Intelligence on iOS 26 and macOS 26 or later. This is off by default and runs only after you turn on **Use on-device AI** in Settings. It is not available on Windows or Linux.

- Everything the model does happens on your device. It is given only figures the app has already calculated: for the Financial Overview, cost totals and daily costs, cost by category, recurring-cost totals and the names of a few devices; for Services, counts of services, endpoints, access paths, ports and warnings by type, and how many services the busiest host runs; for Data Sets, how many copies each data set has, where they are healthy, and the names of up to two data sets most at risk. Serial numbers, notes, locations, host names, IP addresses, URLs and port numbers are never given to it.

- On Android, the model is downloaded by the AICore system service from Google, and only when you tap Download in Settings. On Apple devices the model is part of Apple Intelligence and is managed by the system.

- Generated results stay on your device: they are neither synced, backed up nor exported, and you can clear them in Settings. No cloud model is used, including Apple's Private Cloud Compute.

## Data Backup

Backups stay on this device and are excluded from WebDAV sync. The first backup saves your records and referenced images. Later backups store changes and reuse existing images. Keep the entire backups folder together when moving your history.

## Changes to This Policy

This privacy policy may be updated from time to time. Updated versions will be published within the app or on the relevant distribution channels.
