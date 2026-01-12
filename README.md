IRONVEIL-LITE-UX
Easy User Manual (v1.0.1)

IRONVEIL-LITE-UX is a safe VPS security tool for Ubuntu/Debian servers.
It helps lock down SSH and enable a firewall without breaking your server.

This tool is designed so beginners don’t lock themselves out.

What This Tool Does (In Plain English)

IRONVEIL-LITE-UX can:

Show you how secure your server currently is (Audit mode)

Safely harden your server by:

Turning off SSH password logins (keys only)

Blocking root login over SSH

Enabling a firewall (UFW)

Automatically back up your SSH config before making changes

If something isn’t safe to change, the tool stops instead of breaking things 

ironveil-lite-ux

What You Need Before Running It

✅ A VPS running Ubuntu or Debian
✅ Root access (sudo)
✅ At least one SSH key added (recommended)

⚠️ If you don’t have an SSH key yet, the tool will refuse to disable passwords to protect you.

How to Run It

Upload the script to your server

Make it executable:

chmod +x ironveil-lite-ux.sh


Run it:

sudo ./ironveil-lite-ux.sh


You’ll see a simple menu.

The Menu Explained
1) Audit
2) Apply Safe Hardening
3) Exit

Option 1 — Audit (Start Here)

This only shows information.
Nothing is changed.

It tells you:

Your OS version

Your SSH port

If SSH passwords are enabled

If root login is enabled

Firewall (UFW) status

✅ 100% safe to run.

Option 2 — Apply Safe Hardening

This is the main security option.

When you choose this, IRONVEIL-LITE-UX will:

Back up your SSH config to:

/root/ironveil-lite-backups/


Disable SSH password login
(Only if an SSH key is detected — otherwise it stops)

Disable root SSH login

Enable firewall (UFW):

Blocks all incoming traffic

Allows outgoing traffic

Allows your current SSH port automatically

Restart SSH safely

If anything could cause a lockout, it aborts instead of continuing 

ironveil-lite-ux

Option 3 — Exit

Exits the program. No changes.

What Happens If Something Goes Wrong?

Nothing destructive.

SSH config is backed up

Firewall only opens the SSH port already in use

If no SSH key exists → hardening does not run

You can restore backups manually if needed

Where Backups Are Stored

All SSH backups are saved here:

/root/ironveil-lite-backups/


Each backup has a timestamp.

Is This Safe for Beginners?

Yes — this version is specifically designed for beginners.

It does not:

Change SSH ports

Lock you out

Install risky software

Add complicated rules

It focuses on the safest 80% of server security.

When NOT to Use This

❌ Shared hosting
❌ Servers without console access
❌ Systems that require SSH passwords for automation

Summary (TL;DR)

Run Audit first

Then run Apply Safe Hardening

Tool will refuse to break your server

Backups are automatic

Designed for public/noob use