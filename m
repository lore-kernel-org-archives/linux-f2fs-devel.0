Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76198606A333
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=JUOoajEy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=UjYcSUgp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=LaSl2HdK;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yPcTImQy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=uDMScNNg2OpkkPiu6+O7xSuf8pi31mepviJ4p1AwhKc=; b=JUOoajEyRcPgo2ngbBDIZ/QB0/
	u/NnQnEaT7EWcXUPUJenbWtYjf1BTvJ6QI55gOumjqCINfrTpgHZvTIfK2JFiCl5XTxK1UMV0JnzV
	P/YhqnBxn6TPbLlPhnAdi4OVBHorECVVLcR+6FGkA516Cc85dwxuB/W+hxhD1+cT3j1M=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfopZ-000000005JG-1wkK;
	Tue, 22 Dec 2026 01:38:21 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <discodization@gmail.com>) id 1xfopI-000000005Iz-0PYb
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 01:38:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Dl9S8amPPx4d/4vyaMAEUAOWPL+TUprZlQJZiFCf9lg=; b=UjYcSUgpyYNpPK9p4idQV2ve69
 li8VH25RFRj1B55ORJPeHhebBWX6XsLJhfsU2bVhctd/xSfmfl66yvjZdBtSuqDIZ0mlbX6dXBdHH
 WhJVoaH10vwL0j4hPNCne5TWqok8EHlwYFh381KkS8Zmqg3bdxXIukORWHu+EuyZJ++8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Dl9S8amPPx4d/4vyaMAEUAOWPL+TUprZlQJZiFCf9lg=; b=LaSl2HdKTXrECOFitfmnRKxa1N
 XhwzvOvS5A6txz3ytk1W7iK2st/y+Gj2urpPvODM81Mj/ALE2yhEtC20eyCiIf5LMvyNrd9cLr3f4
 JG2rBgFuVlOaro/bM7P/5/Q4U4e010AVI1aOp/xp848FS6qLuiFpnWYmJtNIfArZK6y4=;
Received: from mail-dl1-f46.google.com ([74.125.82.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfopG-000000003YG-3HvN
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 01:38:04 +0000
Received: by mail-dl1-f46.google.com with SMTP id
 a92af1059eb24-1bd2ee5cfbdso562694c88.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 17:38:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797903477; x=1798508277; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Dl9S8amPPx4d/4vyaMAEUAOWPL+TUprZlQJZiFCf9lg=;
 b=yPcTImQynGCmGmv+lOby+Vf6jUIbWAjFoLAsNXcBGauKeW9Alwiokr0yAsRafYIsxz
 x1dgCkV0b5avmF6Yp3KbIdw18GylrQdp/BfK1ujXuaJWy/qYPHId60nUWMoHUT0oeCNE
 FWIGgjHAB2qYRLzBKwWIOFFeKgLrBOGnRX7htSxR88BXph+B7lrkNhWmfPH+Qzbwtdo/
 Gnr0EYj9vC8Pbsja+Embt23r54GcujLYhrskNUZbHGOsCqt8eMz38jg5H5ysGkMlFMCq
 PecNFh+Ru++V2iG/VVTj0L0GXC/4X41511PfcwmxCcmIgEVn4vkBDNLwq0XKviWT53j+
 3LtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797903477; x=1798508277;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Dl9S8amPPx4d/4vyaMAEUAOWPL+TUprZlQJZiFCf9lg=;
 b=n9VB2vyNf9btJmVqsx9fLtqTN4zkBszWENpETQGj6Oj5HtxWGKfEEXeUsMTbhqdIC/
 wXEgEbgl4HMMyX3onSx9DUMHqv02g0nvMH5c8/J4Asn73VIUDjVqOT42lsGHn1AoLh8C
 9uBHcrOIoN9DFpXRLQVN/dTE1gZsI+l+PVvkCPbtqnX6W92oIuZfua4EhNGiYJJMqolw
 h80O8P27KQk478WcxlhO4tpnBmYWJgBoEVOm8ycw0Ecas8J7pnGgWVbmxfXYIo8EHVRq
 CpraFEroGQUA/MMDtkU+D0SZJvpYrzfDDIXrMYMikaMw8E7JaG756bGPXNtFzRHwYqnz
 P1Dg==
X-Gm-Message-State: AB4q+uH4KlX7V7HUAj74BQ4W9dMzEtoN/FlqKksd8HEFdUxm2sPJed8e
 E6IDObiNG8omOZ8YHfF9yGlghFVOtSWhGgCJ4vKdTlaVZYQZMTBrvqpE
X-Gm-Gg: AZFdTZdVCAOgYhLycILpmtoNzTdoHU4YT5G89yoi5GGsz0bUhmm4kHnO88OCIAHYqel
 aJVSnBIKnM82OlkSfSX+QEf+umr7pQcLGetB2IRmVOwwXOxSEHPsEI6z5NA3TCxOZ4bFKJoqaUX
 bFd0Xj2wQgpmnYX7QztMbc08k3jnOfhLs6+AEBOyXqpUmtJH7CrvOivX+f3eYizhPIeZKHVUcht
 Bx6piFQ8OsSl4AN3Iwo6Y1ehHKyulED5XF/VIP7NvRqShY+TpcuHpnxT1dsirl3SnaaD0UnmsT1
 cadT9rioKj5ApC2SDvrMSBaDdeubzwXF+K+CvDWJPo+rlyjxdhJXjJRQCwovIKEv/WRs5kBZZ4t
 CgQ2/Lje7EzjW0Ei0XZDnjZPS0g13oUlscxuNNHz/h6XeY1IgpGRBRuGmN0sdOeU4+H6tN2xf0Q
 OBQX17lNi3ade6RASZcRtrLTLS6qpx9KuoXlvsn3CkFoZ+AK6ZhQUdvfDvTO8fExHqRCpQNAx/I
 2EJx6R0ogNlQNyVaywMOQlHz/royBx40d02GdwGeCJxmpA12eG2780bK9OSU5fo9rygtpc6xKRc
 NcLcG2gHbRgu4wiqKC2rSW6g/rbaHfLLaUJYUzE/l85V
X-Received: by 2002:a05:701a:cc41:10b0:1b6:2e32:f5d9 with SMTP id
 a92af1059eb24-1c9b96d1e31mr428038c88.30.1797903476992; 
 Mon, 21 Dec 2026 17:37:56 -0800 (PST)
Received: from ksxx.zopyr.us ([23.122.133.223])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15eb472absm31477970c88.8.2026.12.21.17.37.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 17:37:56 -0800 (PST)
From: Yufei Pan <discodization@gmail.com>
X-Google-Original-From: Yufei Pan <pan@zopyr.us>
To: jaegeuk@kernel.org,
	chao@kernel.org
Date: Mon, 21 Dec 2026 17:37:52 -0800
Message-ID: <20261221173748.1248029.f2fs-symlink@zopyr.us>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfopG-000000003YG-3HvN
Subject: [f2fs-dev] f2fs: a checkpoint inside symlink(2) leaves a symlink
 with no target after a power cut
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A checkpoint that runs while f2fs_symlink() is between adding the entry
and writing the target commits the new symlink without its target. If
the power goes before the next checkpoint, the symlink is left with
i_size 0, or with i_size set and no data. lstat() shows it, and
readlink() fails with ENOENT (by the code, with EUCLEAN for an encrypted
link; only unencrypted links were run). fsck.f2fs 1.16.0 did not flag
the two such links kept for the check (see "fsck.f2fs" below).

Affected versions: reproduced on the f2fs tree's dev branch at
772e8b2754c2 ("f2fs: fix LFS remount failure with ipu_policy=NOCACHE",
on v7.4-rc1); f2fs_symlink() has the same code in mainline at
426c963dc351 (7.4-rc7 by its Makefile). First seen in November on a
distribution kernel based on 7.0.14. By the code's history, the target
has been written after the entry, outside its lock, since f2fs was
merged in v3.8; older kernels were not tested.

Where: fs/f2fs/namei.c, f2fs_symlink(). The entry and the inode are
added under f2fs_lock_op(), the lock is dropped, and only then do
fscrypt_encrypt_symlink(), page_symlink() and
filemap_write_and_wait_range() write the target. A checkpoint in
between commits the entry and the inode as they are at that moment. The
caller cannot close the window: it is inside one system call, and it
has no descriptor of the link to fsync.

Conditions: any f2fs mount. A checkpoint inside that window (sync(2),
syncfs(2), an fsync that needs a checkpoint, a background or GC
checkpoint), then, before the next checkpoint, a power cut or anything
that stops writes the same way (F2FS_IOC_SHUTDOWN, a dm device suspended
with --noflush). In the runs, 38-byte targets (inline) came back with
i_size 0, and 4000-byte targets with i_size 0 or with i_size set and no
data. Other lengths were not cut-tested; by the code, every target that
fits inline (up to 3488 bytes on a default image) takes the first route
and every longer one the second. On a noinline_data mount every target
takes that longer route; the reproducer was not run on such a mount.

Reproducer: the script at the end, run as root in a VM. It makes a
256 MiB loop image with plain mkfs.f2fs, loops symlink() in one thread
and syncfs() in another, stops the filesystem with "f2fs_io shutdown 2"
(F2FS_GOING_DOWN_NOSYNC), mounts it again and reads back every link that
survived the cut. In a 16-vCPU x86_64 KVM guest, images on tmpfs,
kernels built from the dev branch above with CONFIG_PROVE_LOCKING:

  target      kernel          copies x time  cuts    links found  no target
  38 bytes    without patch   8 x 360 s      114125  23256        1203
  38 bytes    with patch      8 x 360 s      103203  25054        0
  4000 bytes  without patch   6 x 150 s       40672   8973        2009
  4000 bytes  with patch      6 x 150 s       38447   7640        1639

A typical hit: "cut 15: e1: size 0, readlink: FileNotFoundError(2, 'No
such file or directory')". In November the same loss also showed with a
power-cut model that uses no shutdown ioctl ("dmsetup suspend
--noflush"): 4 links with no target in 848 cuts, on 7.0.14; that was
not repeated on these kernels.

fsck.f2fs: two links left with no target were kept and checked with
fsck.f2fs 1.16.0 (by a second script, not attached): a 38-byte target
left with size 0 and a 4000-byte target left with size 4000. For both,
"fsck.f2fs --dry-run -f" and "fsck.f2fs -f -y" report every [FSCK]
check as "[Ok..]" and exit 0, and the link is still unreadable after the
repair run. The
reproducer's own final dry run prints no repair line with 38-byte
targets; with 4000-byte targets it proposes several in every run, on
both kernels: "[FIX] ... Symlink: recover 0x.. with i_size=4096". What
those repairs do to the links was not checked.

Fix: the reply to this message, "[PATCH] f2fs: don't checkpoint a new
symlink without its inline target". It writes a target that fits inline
(encrypted ones included) straight into the inode's inline data before
f2fs_unlock_op(), so that a checkpoint commits the entry and the target
together. Its notes list the tests.

Not fixed, and not done:
- Targets longer than the inline area (3489 to 4095 bytes on a default
  image) keep the window (the 4000-byte rows above), and so, by the same
  code, does every target on a noinline_data mount (not measured). Their
  data block is written by writeback, which may call f2fs_balance_fs()
  and through it a checkpoint, so it cannot run under f2fs_lock_op().
  Closing it would take writing the block directly and synchronously
  under the lock, not through writeback, as f2fs_convert_inline_folio()
  does, or creating the inode as an orphan first, as O_TMPFILE does, and
  linking it once its data is written. Both are larger changes. I lean
  to the first: f2fs_convert_inline_folio() already writes a block under
  f2fs_lock_op() and waits for it, and ext4_symlink() fills a long
  target's block in the same journal handle as the entry. It has not
  been tried here. Would you take that, or do you prefer the orphan
  route?
- No power cut on real hardware; no xfstests run; x86_64 only; no fault
  injection on the new error path; no backport to kernels before 7.4,
  which the patch's "Cc: stable" tag says it needs.
- lore.kernel.org was not searched for an earlier report: its bot check
  stopped the assistant's client. Patchwork's f2fs project shows only
  error-path work on f2fs_symlink(), such as "[PATCH v3] f2fs: log a
  failed symlink rollback", which this patch applies with, before or
  after.

Kind of bug: a regular bug, not a vulnerability, going by
Documentation/process/threat-model.rst. It needs a power cut, a device
that stops taking writes, or root's shutdown ioctl, and it gives no one
a capability or data they did not have: what is lost is the creator's
own new link.

How this was made: the problem was first met by the power-loss tests of
a backup tool, run by an AI coding assistant. The assistant was asked to
find why those tests saw links with no target on f2fs, then to reproduce
the bug, fix it, test the fix and report it as
Documentation/process/coding-assistants.rst asks. The analysis, the
reproducer, the fix, its tests and this text were done by Claude Opus
5.5 in Claude Code. I reviewed them before sending.

---- f2fs-symlink-repro.py ----
#!/usr/bin/env python3
'''
f2fs: a checkpoint inside symlink(2) keeps a link with no target.

One thread loops symlink(), one loops syncfs(), and the filesystem is stopped
with F2FS_IOC_SHUTDOWN (F2FS_GOING_DOWN_NOSYNC, "f2fs_io shutdown 2"), as at a
power cut. After mounting again, a link whose readlink() is not what was
written is a hit; every link found there is counted, to show that the cuts
caught links a checkpoint had committed. Everything happens on a loop image
this script makes; at the end the image is checked with "fsck.f2fs --dry-run".

Run as root, in a mount namespace of its own, on a folder with room for a
256 MiB image (tmpfs is fine):
    unshare -m --propagation private python3 f2fs-symlink-repro.py DIR
and, after DIR, up to two more arguments: SECONDS (default 60) and then
TARGET_LENGTH (default 38, an inline target; a length past the inode's inline
space, e.g. 4000, takes the data block route).
Needs mkfs.f2fs, fsck.f2fs, f2fs_io and losetup.
'''
import ctypes, os, shutil, subprocess, sys, tempfile, threading, time

libc = ctypes.CDLL(None, use_errno=True)

def run(*command):
    return subprocess.run(command, check=True, stdout=subprocess.PIPE,
                          text=True).stdout.strip()

def mounted_from(mount_point):
    # the device mounted at mount_point, by this process's own mount table
    with open('/proc/self/mountinfo') as table:
        for line in table:
            fields = line.split()
            if fields[4] == mount_point:
                return fields[fields.index('-') + 2]
    return None

def main():
    folder = sys.argv[1]
    seconds = float(sys.argv[2]) if len(sys.argv) > 2 else 60
    length = int(sys.argv[3]) if len(sys.argv) > 3 else 38
    text = '../some-folder-name/some-file-name.txt'
    text = (text * (length // len(text) + 1))[:length]
    print(f'kernel {os.uname().release}, target length {length}, '
          f'{seconds:g} s', flush=True)
    work = tempfile.mkdtemp(prefix='f2fs-symlink-', dir=folder)
    image, mount_point = (os.path.join(work, 'image'),
                          os.path.join(work, 'mnt'))
    os.mkdir(mount_point)
    with open(image, 'wb') as f:
        f.truncate(256 << 20)
    run('mkfs.f2fs', '-q', '-f', image)
    device = None
    for attempt in range(6):
        try:
            device = run('losetup', '-f', '--show', image)
            break
        except subprocess.CalledProcessError:
            time.sleep(0.2 * (attempt + 1))
    cuts = found = hits = 0
    try:
        run('mount', '-t', 'f2fs', device, mount_point)
        end = time.time() + seconds
        while time.time() < end:
            # stop only ever the image made here
            assert mounted_from(mount_point) == device
            cuts += 1
            links = os.path.join(mount_point, f'd{cuts}')
            os.mkdir(links)
            done = threading.Event()
            fd = os.open(mount_point, os.O_RDONLY)
            def checkpoints():
                while not done.is_set():
                    libc.syncfs(fd)
            hammer = threading.Thread(target=checkpoints)
            hammer.start()
            stopper = threading.Thread(
                target=run, args=('f2fs_io', 'shutdown', '2', mount_point))
            stopper.start()
            made = 0
            try:
                while True:
                    os.symlink(text, os.path.join(links, f'e{made}'))
                    made += 1
            except OSError:
                pass
            stopper.join()
            done.set()
            hammer.join()
            os.close(fd)
            run('umount', mount_point)
            run('mount', '-t', 'f2fs', device, mount_point)
            if os.path.isdir(links):
                for name in os.listdir(links):
                    found += 1
                    path = os.path.join(links, name)
                    try:
                        got = os.readlink(path)
                    except OSError as e:
                        got = repr(e)
                    if got != text:
                        hits += 1
                        shown = (got if len(got) <= 60 else
                                 f'{got[:40]}... ({len(got)} bytes)')
                        print(f'cut {cuts}: {name}: '
                              f'size {os.lstat(path).st_size}, '
                              f'readlink: {shown}', flush=True)
                shutil.rmtree(links, ignore_errors=True)
        run('umount', mount_point)
        fsck = subprocess.run(['fsck.f2fs', '--dry-run', '-f', device],
                              stdout=subprocess.PIPE,
                              stderr=subprocess.STDOUT, text=True)
        print(f'fsck.f2fs --dry-run -f: exit {fsck.returncode}; ' +
              ' | '.join(line.strip() for line in fsck.stdout.splitlines()
                         if 'Fail' in line or 'Done' in line
                         or '[FIX]' in line
                         or 'error' in line.lower())[:600],
              flush=True)
    finally:
        if mounted_from(mount_point) == device:
            run('umount', mount_point)
        if device:
            run('losetup', '-d', device)
        shutil.rmtree(work, ignore_errors=True)
    print(f'{cuts} cuts, {found} links found after the cuts, '
          f'{hits} links with no target')

main()


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
