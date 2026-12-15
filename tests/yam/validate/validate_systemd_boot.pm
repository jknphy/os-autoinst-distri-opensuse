# SUSE's openQA tests
#
# Copyright 2026 SUSE LLC
# SPDX-License-Identifier: FSFAP
#
# Summary: Verify the system is booted with systemd-boot
# Maintainer: QE Installation and Migration (QE Iam) <none@suse.de>

use Mojo::Base 'consoletest';
use testapi;
use Utils::Logging 'save_and_upload_log';

sub run {
    select_console 'root-console';

    validate_script_output('bootctl status', qr/Current Boot Loader:.*?Product:\s+systemd-boot\b/s,
        proceed_on_failure => 1,
        fail_message => 'The current boot loader is not systemd-boot');
}

sub post_fail_hook {
    my ($self) = @_;

    save_and_upload_log('efibootmgr -v', 'efibootmgr.txt');
    $self->SUPER::post_fail_hook;
}

1;
