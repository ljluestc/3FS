# Architecture Overview (3FS)

3FS consists of the following components:
- Cluster Manager (`mgmtd`)
- Metadata Service (`meta`)
- Storage Service (`storage`)
- Clients (FUSE client and native client)

All components communicate over RDMA (InfiniBand/RoCE). Metadata is backed by a transactional KV store (e.g., FoundationDB). Storage uses Chain Replication with Apportioned Queries (CRAQ) for strong consistency.

See detailed design notes in `docs/design_notes.md`.
