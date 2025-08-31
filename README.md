# xmltv Docker

Yes, this is yet another docker wrapper around `xmltv`. Most that already exist are wildly out of date and therefore should not be used (in my opinion).

This consists of a very simple container that runs `xmltv`'s SchedulesDirect sd_json fetcher as a cron job (via `supercronic`) to allow for easy automation of syncing guide data..

## Use
To use the resulting docker container, the following are required:
 - A `xmltv.conf` file (by default at `/config/xmltv.conf`)
    - See the `xmltv` documentation for details
 - A filepath at which to store the resulting guide data (defaults to `/out/tv.xml` in the container)

Additionally, you can optionally specify the following variables to adjust behavior:
 - `CRON_SCHEDULE` : A cron specifier to instruct the container how often to sync mail
    - By default set to run daily at midnight
 - `XMLTV_CONF_FILE` : The path in the container at which we find the xmltv conf file to use
    - Defaults to `/config/xmltv.conf`
 - `XMLTV_OUTPUT_LOC` : The path in the container at which to store the resulting xml guide data
    - Defaults to `/out/tv.xml`
 - `XMLTV_SYNC_DAYS` : The number of days of guide data to sync from SchedulesDirect
    - Defaults to `14`
 - `XMLTV_CMD` : The command you would like run
    - This should be the option of last resort to use here. The above config options are much better supported.
    - Depending on use case, you may want something more complicated here


