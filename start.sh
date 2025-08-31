#! /usr/bin/env bash
if [ "$XMLTV_CMD" = "NOT_SPECIFIED" ]; then
	XMLTV_CMD="tv_grab_zz_sdjson --config-file=\"$XMLTV_CONF_FILE\" --output=\"$XMLTV_OUTPUT_LOC\" --days=$XMLTV_SYNC_DAYS"
fi

echo "$CRON_SCHEDULE $XMLTV_CMD" > /tmp/xmltv_crontab

# Due to https://github.com/aptible/supercronic/issues/181 you need to use the full path to the binary
exec $(which supercronic) -passthrough-logs /tmp/xmltv_crontab
