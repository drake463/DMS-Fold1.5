cat > ~/.condarc <<'YAML'
channels:
  - pytorch
  - nvidia
  - conda-forge
  - bioconda
channel_priority: strict

envs_dirs:
  - /u/project/lindert/zdrake/mamba_envs

pkgs_dirs:
  - /u/project/lindert/zdrake/mamba_pkgs
YAML
