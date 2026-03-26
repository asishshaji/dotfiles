#!/bin/bash

case "$1" in
Suspend)
  betterlockscreen -s dim && systemctl suspend
  ;;
Hibernate)
  betterlockscreen -s dim && systemctl hibernate
  ;;
Reboot)
  systemctl reboot
  ;;
Shutdown)
  systemctl poweroff
  ;;
*)
  echo "Suspend"
  echo "Hibernate"
  echo "Reboot"
  echo "Shutdown"
  ;;
esac
