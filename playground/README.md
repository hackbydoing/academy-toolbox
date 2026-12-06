# The Playground

Practice material that works **completely offline**, against nothing but
this sandbox. No network, no outside targets, no real people's data —
every address here is from the documentation ranges reserved for
examples (192.0.2.x, 198.51.100.x, 203.0.113.x), and every person is
fictional.

## Exercise 1 — Crack the practice hashes (John the Ripper)

`sample-hashes.txt` holds the MD5 password hashes of three fictional
users: alice, bob, and carol. All three chose passwords from the 200
most common passwords on Earth — the list in `../wordlists/`.

```
cd playground
john --format=raw-md5 --wordlist=../wordlists/common-200.txt sample-hashes.txt
john --show --format=raw-md5 sample-hashes.txt
```

Watch how fast they fall. Seconds. That speed is the lesson: a weak
password inside a fast hash like MD5 is barely a password at all.
Then the defender's half: what two changes would have saved alice,
bob, and carol? (A password that is *not* on any list — and a slow
hash like bcrypt on the server side.)

## Exercise 2 — Find the brute-force attack in the log (grep + awk)

`sample.log` is one day from a small website — 403 requests. Buried in
it is a brute-force login attack: one address guessing passwords over
and over. Normal visitors log in once or twice. Attackers log in *dozens of times — and fail*.

Find the attacker's address:

```
grep 'POST /login' sample.log | awk '{print $1}' | sort | uniq -c | sort -nr | head
```

One address will tower over the rest. Confirm it the defender's way —
count that address's failed logins (status 401):

```
grep '203.0.113.' sample.log | grep ' 401 ' | wc -l
```

(Use the address *your* pipeline found on top.) Then answer: at what
time did the attack start, and how long did it last? The timestamps
are right there in the lines.

## Exercise 3 — Scan your own machine (nmap)

Your Codespace is a real Linux machine, and it is the one machine on
Earth you always have permission to scan: your own.

```
nmap localhost
```

You will likely see very little open — maybe nothing at all. That is
a finding, not a failure. For every line nmap *does* print, answer in
plain words: what service is that, and why might it be listening?
Then try `nmap -sV localhost` and compare: what extra detail does
version detection give a defender — and what would it give an
attacker? Same data, two chairs. Sit in both.

## Exercise 4 — Ask a file about itself (exiftool)

Before you open a file, a professional asks the file what it is.
`field-notes.txt` sits in this folder. Don't read it yet — interrogate
it first:

```
exiftool field-notes.txt
```

Name, size, type, timestamps — metadata is everything a file admits
before you see a word of content. Now imagine that file is a photo:
phones stamp GPS coordinates, camera models, and timestamps into
every picture. That is why a "harmless" photo posted online can tell
strangers where you live. Run exiftool on your own photos at home
sometime — on *your* files, on *your* machine — and see what yours
have been saying about you.

## The rule that covers all of it

Every exercise here runs against your own sandbox, your own files,
your own machine. That is not a limitation — that is the profession.
Ethical hackers practice exactly this way: full skill, legal targets.
