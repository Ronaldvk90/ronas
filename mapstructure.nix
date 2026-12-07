{ config, ...}:

{
  systemd.tmpfiles.rules = [
    "d /ronas 0755 root root -"
    "d /ronas/users 0750 root root -"
    "d /ronas/www 0755 root root -"
    "d /ronas/nfs 0755 root root -"
    "d /ronas/samba 0755 root root -"
  ];
}