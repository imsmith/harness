# Consolidated disposable cache

Use `cache/<producer>/<version>/` for regenerated artifacts. The resource tool
creates namespaces locally. Producers sharing a format may deliberately share
a namespace; different formats must use separate names or versions.

Cache contents may be discarded and rebuilt. Do not place memory, credentials,
session transcripts, databases with unique state, or workflow outputs here.
No external cache is moved, linked, or reconfigured by this working file set.

Only this document is tracked. Actual payloads are ignored by Git.
