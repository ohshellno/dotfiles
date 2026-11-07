# Rebuild: wipe this laptop and come back as box / ohshellno

Read this on the phone while the laptop is busy. Every step says what to
do if it goes wrong.

## A. Before wiping (on the old laptop)

1. NetBird: on the phone, private tab, app.netbird.io logged in with the
   ohshellno GitHub → Peers → delete `box` (that was the test VM).
2. Close the VM window. Close omp.
3. Plug in the backup stick (57 GB, label Public). In a terminal:

   ```sh
   udisksctl mount -b /dev/sda1
   ~/.dotfiles/backup.sh /run/media/suazo/Public
   ```

   Pick a backup password, type it twice, then once more when it checks the
   backup. Write it down: without it there is no restore.

   - "not a writable folder": the stick isn't open. Run `lsblk`, find the
     ~57 GB usb disk (sda1, sdb1…) and mount that one instead.
   - "gh is logged in as the new account": run
     `gh auth switch -u suazo-dev`, then backup.sh again.
   - "close omp first": an omp window is still open somewhere; close it.

4. When it says `Saved …/backup-….tar.gpg`, unplug the stick.

## B. Reinstall

5. Plug in the CachyOS stick, restart, press F12 at the ThinkPad logo, pick
   the USB. (If it won't boot: F1 at the logo → Security → Secure Boot off.)
6. In the installer:
   - Bootloader: Limine
   - Disk: erase disk, Btrfs, encrypt (your real disk password)
   - Desktop: KDE Plasma
   - Computer name: `box`. Username: `ohshellno`. Automatic login: off.
   - Type the computer name yourself: the suggested one leaks the model.
7. Restart, unlock the disk, log in. Connect to Wi-Fi (top-right corner).

## C. Set it up (on box, in a terminal)

8. ```sh
   sudo pacman -S --needed github-cli
   gh auth login
   ```
   Pick GitHub.com → HTTPS → Yes → Login with a web browser. Log in as
   ohshellno. If it offers to upload an SSH key: skip.
9. ```sh
   gh repo clone ohshellno/dotfiles ~/.dotfiles
   ~/.dotfiles/install.sh
   ```
   It asks the sudo password once, then runs about an hour.
   - NetBird link: open it on the phone in a private tab, log in with the
     ohshellno GitHub. Then app.netbird.io → Peers must show `box`. If box
     isn't there, it joined another account: `sudo netbird down`,
     `sudo netbird logout`, `sudo netbird up`, and use the new link.
   - It prints a Matrix password and a homeserver address
     (`http://100.x.x.x:8008`): take a photo of both.
   - If it stops with an error: run `~/.dotfiles/install.sh` again. It is
     safe to rerun and skips what is done.
   - "Not installed: …" at the end is fine; those can wait.
10. Restore (omp must not be running yet). Plug in the backup stick:
    ```sh
    lsblk                         # find the ~57 GB usb disk, e.g. sda1
    udisksctl mount -b /dev/sda1
    ~/.dotfiles/restore.sh /run/media/ohshellno/Public/backup-*.tar.gpg
    ```
    Type the backup password. It must end with `nothing restored holds
    the old names`.
    - Wrong password: run it again.
    - "old names still found in": stop there and show omp the list.

## D. Back to normal

11. Restart. At the login screen pick niri and log in.
12. Open a terminal, run `omp`, log in to Claude when it asks, then quit
    and run `omp -c` to continue the last session. If it starts fresh,
    run `omp -r` and pick the newest session.
13. Phone, Element X: Sign in manually → Change account provider → Other →
    the address from step 9 → user `ohshellno`, the password from step 9.
14. Phone SSH: give omp the phone app's public key (`ssh-ed25519 …`).
