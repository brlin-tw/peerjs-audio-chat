#!/usr/bin/env bash
# Deploy test environment for the project
#
# Copyright 2025 Buo-ren Lin <buo.ren.lin@gmail.com>
# SPDX-License-Identifier: AGPL-3.0-or-later

if ! set -eu; then
    printf \
        'Error: Unable to configure defensive script interpreter behaviors.\n' \
        1>&2
    exit 1
fi

if grep -qF '//archive.u' /etc/apt/sources.list.d/ubuntu.sources; then
    printf \
        'Info: Switching to Taiwan local mirror of the Ubuntu archive...\n'
    if ! sed -i 's@//archive.u@//tw.archive.u@' /etc/apt/sources.list.d/ubuntu.sources; then
        printf \
            'Error: Unable to switch to Taiwan local mirror of the Ubuntu archive.\n' \
            1>&2
        exit 1
    fi
fi

if ! dpkg --status npm &>/dev/null; then
    printf \
        'Info: Installing npm...\n'
    if ! apt install npm --no-install-recommends; then
        printf \
            'Error: Unable to install npm.\n' \
            1>&2
        exit 1
    fi
fi

printf \
    'Info: Operation completed without errors.\n'
