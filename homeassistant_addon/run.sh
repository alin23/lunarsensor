#!/usr/bin/with-contenv bashio
# Export an option only when it is set. For a missing option, bashio::config prints the text
# "null" even when given an empty default (it reads the default as ${2:-null}), and the add-on
# took that text as an entity ID: an empty sensor_entity_id never started the discovery of the
# illuminance sensor, and an empty color_entity_id asked Home Assistant for the entity "null"
# every 2 seconds.
if bashio::config.has_value 'sensor_entity_id'; then
    export SENSOR_ENTITY_ID="$(bashio::config 'sensor_entity_id')"
fi
if bashio::config.has_value 'color_entity_id'; then
    export COLOR_ENTITY_ID="$(bashio::config 'color_entity_id')"
fi
exec python3 /lunarsensor.py
