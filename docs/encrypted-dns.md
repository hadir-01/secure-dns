# encrypted dns

How to use NextDNS or Cloudflare with encrypted DNS. I used both on my Fedora PC, my Android devices and my router. I do not remember the exact install method for each one, so the steps below follow the official docs.

## fedora pc (dot with systemd-resolved)

systemd-resolved supports DNS over TLS, not DoH.

1. install and start it:

```
sudo dnf install -y systemd-resolved
sudo systemctl enable --now systemd-resolved
```

2. copy a sample from `config/` to `/etc/systemd/resolved.conf`. Use `resolved-nextdns.conf.sample` or `resolved-cloudflare.conf.sample`. Put your own NextDNS id in the first one.

3. link resolv.conf and restart:

```
sudo ln -sf /run/systemd/resolve/stub-resolv.conf /etc/resolv.conf
sudo systemctl restart systemd-resolved
```

4. check it:

```
resolvectl status
```

then open https://test.nextdns.io or https://1.1.1.1/help.

Note: `DNSOverTLS=yes` is global. If a network only has its own DNS server without TLS (for example a work network), names can stop resolving. Use `DNSOverTLS=opportunistic` if that happens.

## android phone and tablet

Android 9 and newer has Private DNS. It only takes a hostname and only uses DoT.

1. settings, network and internet, advanced, private DNS
2. choose private DNS provider hostname
3. NextDNS: type `<your-id>.dns.nextdns.io`
4. Cloudflare: type `one.one.one.one`
5. save

Do not type `https://`. Android does not accept it.

## router

Many routers only take plain DNS addresses, which are not encrypted. Some routers support DoT or DoH in the settings. I do not remember which router I used or which way I set it up. Check what your router supports.

Cloudflare addresses (from their docs):

| resolver | ipv4 |
|---|---|
| 1.1.1.1 | 1.1.1.1 and 1.0.0.1 |
| 1.1.1.2 (blocks malware) | 1.1.1.2 and 1.0.0.2 |

For NextDNS use the addresses shown on your own setup page.

## cloudflare hostnames

| use | dot hostname |
|---|---|
| normal | one.one.one.one |
| block malware | security.cloudflare-dns.com |

DoH for the Families malware filter is `https://security.cloudflare-dns.com/dns-query`.

## nextdns settings

The ads, trackers, malware and phishing blocking is set in the NextDNS web page for your profile, not on the device. See `filter-list.md`.
