# p555dox

Read one or more three- or four-digit octal modes. The output includes setuid, setgid and sticky bits. The command never opens or modifies files.

```sh
p555dox 555 644 0755 1777
```

```text
555  r-xr-xr-x
644  rw-r--r--
0755  rwxr-xr-x
1777  rwxrwxrwt
```

Invalid octal input exits with status 2.

[PARADOXICA Ltd.](https://paradoxica.co.uk)

It also installs `dox`.
