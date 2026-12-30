{ pkgs, lib, ... }: { b = 1; a = lib.id pkgs.hello; }
