#!/usr/bin/env bash
set -u

WARN=80
CRIT=90

temp_file=""
for hw in /sys/class/hwmon/hwmon*; do
    name=$(cat "$hw/name" 2>/dev/null) || continue
    case "$name" in
        coretemp)          # Intel: temp1 = "Package id 0"
            temp_file="$hw/temp1_input"; break ;;
        k10temp|zenpower)  # AMD: prefer Tctl/Tdie, else temp1
            for lbl in "$hw"/temp*_label; do
                case "$(cat "$lbl" 2>/dev/null)" in
                    Tctl|Tdie) temp_file="${lbl%_label}_input"; break ;;
                esac
            done
            [ -n "$temp_file" ] || temp_file="$hw/temp1_input"
            break ;;
    esac
done

# Fallback
[ -n "$temp_file" ] || temp_file=/sys/class/thermal/thermal_zone0/temp

if ! raw=$(cat "$temp_file" 2>/dev/null); then
    printf '{"text":"󰔏 --","tooltip":"No CPU temperature sensor found","class":"unknown"}\n'
    exit 0
fi

t=$(( raw / 1000 ))
class=normal
[ "$t" -ge "$WARN" ] && class=warning
[ "$t" -ge "$CRIT" ] && class=critical

printf '{"text":"󰔏 %d°","tooltip":"CPU package %d °C\\nsensor: %s","class":"%s","percentage":%d}\n' \
    "$t" "$t" "$temp_file" "$class" "$t"
