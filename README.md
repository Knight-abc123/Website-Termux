# Hosting your own website with Termux
### Install Termux: [https://f-droid.org/packages/com.termux/](https://f-droid.org/packages/com.termux/)

Download the scripts `install_dependencies_website.sh`, `setup_website.sh`, `start_website.sh`, `stop_website.sh` and `uninstall_website.sh`.

Open Termux and run `termux-setup-storage` then open your file manager and add all of the scripts into the Termux directory.

Run the following in this specific order:

**Allow executing the scripts**

```bash
chmod +x install_dependencies_website.sh
chmod +x setup_website.sh
chmod +x start_website.sh
chmod +x stop_website.sh
```

**Now run the scripts in the following order:**

```bash
./install_dependencies_website.sh
./setup_website.sh
./start_website.sh
```

**To stop the instance, run this command:**

```bash
./stop_website.sh
```

**To uninstall the instance, run this command:**
```bash
chmod +x uninstall_website.sh
./uninstall_website.sh
```

Once you're done, you can access it from http://127.0.0.1:8085 *(or whichever port you chose during setup)*.

You can also access it through Tailscale [https://f-droid.org/packages/com.tailscale.ipn/](https://f-droid.org/packages/com.tailscale.ipn/) or expose it to a custom domain using a Cloudflare Tunnel (`cloudflared`).
