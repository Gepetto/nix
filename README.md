# Gepetto Nix

This project is a flake which provide packages and development environment to gepetto members.

## Binary cache

```
extra-substituters = https://nix.laas.fr
extra-trusted-public-keys = nix.laas.fr-1:HVo0c+HTmP/MUqVBXiovoKYK60/GKQXR2KVzu2ZLepc=
```

## direnv

Use this project with direnv. If the default devShell does not suit your use case,
you can define your own `.envrc.local`
