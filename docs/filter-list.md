# filter list

I used NextDNS to block ads, trackers, malware and phishing. I also had a custom filter list. I do not remember which blocklists I turned on or what was in my own list.

## where to set it

All of it is in the NextDNS web page for your profile. The device only needs the NextDNS address, so the same blocking works on every device that uses your profile.

| page | what to do |
|---|---|
| security | turn on the threat protection options for malware and phishing |
| privacy | pick blocklists for ads and trackers |
| denylist | add your own domains, one at a time |
| allowlist | add a domain here if a site breaks |

The exact names of the options can change, so check the page when you set it up.

## my own list

`config/denylist.sample.txt` shows the format, one domain per line. The domains in it are placeholders. Put your own in.

## if a site stops working

1. open the NextDNS logs page
2. find the blocked domain
3. add it to the allowlist

## limits

- DNS blocking only works on domains. It cannot block an ad that is served from the same domain as the site.
- Blocklists can break some sites and apps.
