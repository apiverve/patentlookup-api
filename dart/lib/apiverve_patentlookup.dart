/// Patent Lookup API client for Dart/Flutter
///
/// Patent Lookup returns a US patent by number: title, abstract, grant and filing dates, application number, claim count, owner (assignee), primary CPC class and how many later patents cite it. Paid plans add inventors, every CPC classification with its title, the patents it cites and the patents that cite it. Covers 9M+ grants since 1976 (utility, design, plant, reissue), updated weekly from USPTO.
///
/// For more information, visit: https://apiverve.com/marketplace/patentlookup?utm_source=dart&utm_medium=referral&utm_content=readme
library apiverve_patentlookup;

export 'src/client.dart';
export 'src/models.dart';
