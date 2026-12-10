# health-check

A small Bash script that checks if websites are up.

## Usage

```bash
./health.sh <url> [url...]
```

## Example

```
$ ./health.sh https://google.com http://localhost:9999
2026-11-28 00:28:14 UP   https://google.com
2026-11-28 00:28:14 DOWN http://localhost:9999 (got: 000)
```

## How it works

- Uses `curl` to request each URL, follows redirects, and times out after 5 seconds.
- Status 200 is UP. Anything else is DOWN. `000` means no connection at all.
- Exits with code `0` if every site is up and `1` if any is down or no URL is given, so a pipeline or cron job can react to failures.

## Run with Docker

```bash
docker build -t health-check:1.0 .
docker run --rm health-check:1.0 https://google.com
```
