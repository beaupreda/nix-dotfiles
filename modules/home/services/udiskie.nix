{ ... }:
{
  services.udiskie = {
    enable = true;
    automount = false;
    notify = true;
    tray = "never";
    settings.notifications = {
      device_added = 8;
      device_removed = 8;
      device_mounted = 8;
      device_unmounted = 8;
      job_failed = -1;
    };
  };
}
