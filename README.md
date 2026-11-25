# secure dns

Notes and sample configs for encrypted DNS with NextDNS and Cloudflare, plus a custom filter list. I used this on my Fedora PC, my Android phone and tablet, and my router.

I lost my original files, so this repo is rebuilt. The configs are samples written from the official docs. They are not my exact old files.

## what is in here

| folder | what |
|---|---|
| docs/ | short guides |
| config/ | sample config files with placeholders |
| scripts/ | a small check script |

## guides

| part | guide |
|---|---|
| encrypted dns on fedora, android and router | docs/encrypted-dns.md |
| nextdns blocking and the custom list | docs/filter-list.md |

## how it works

DNS is how a device finds the address of a website. Normally it is sent in plain text, so the network can see it. DNS over TLS (DoT) and DNS over HTTPS (DoH) encrypt it.

NextDNS and Cloudflare both support encrypted DNS. NextDNS can also block ads, trackers and malware with a filter list. Cloudflare has the 1.1.1.2 resolver that blocks malware.

## check script

```
bash scripts/check-dns.sh
```

It shows what systemd-resolved is using and asks the test pages which DNS you are on.

## limits

- Nothing here was tested after rebuilding. The commands follow the official docs.
- I do not remember my exact NextDNS settings, my exact list or how I set up the router. The docs say where this is general.
- Encrypted DNS only hides the DNS part. The websites you visit and your IP address are still visible to the network.
- The filter list file is a placeholder, not my real list.
