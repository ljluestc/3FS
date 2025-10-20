## 3FS Ansible Deployment (experimental)

This directory contains a minimal Ansible toolkit to provision a 3FS cluster. It is not a full production deployer yet, but provides a starting point you can adapt.

### Structure

- `inventory/hosts.ini`: example inventory for a `stage` cluster
- `site.yml`: top-level playbook
- `roles/common`: creates base directories under `/opt/3fs` and `/var/log/3fs`
- `roles/admin_cli`: copies `admin_cli` binary and renders `admin_cli.toml`

### Prereqs

- Ansible 2.12+
- SSH access to target nodes
- Built 3FS binaries available on control host (or a shared path)

### Quickstart

1. Edit `inventory/hosts.ini` with your hosts.
2. Ensure the following local paths exist on the control host (or override the vars):
   - `~/3fs/build/bin/admin_cli`
   - `/etc/foundationdb/fdb.cluster`
3. Run:

```bash
cd ansible
ansible-playbook -i inventory/hosts.ini site.yml
```

### Variables

See `roles/common/defaults/main.yml` and `roles/admin_cli/defaults/main.yml`.

### Next steps

- Add roles for `monitor_collector_main`, `mgmtd_main`, `meta_main`, `storage_main`, `hf3fs_fuse_main`.
- Parameterize binary source locations and integrate rsync from a build host.
- Add Molecule scenarios for testing.

