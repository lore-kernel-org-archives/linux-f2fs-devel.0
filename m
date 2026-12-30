Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E40D0606A687
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 30 Dec 2026 09:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=XeoLnjw9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jsDK9sLw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CgR+YUFJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:From:Message-ID:Date:MIME-Version:Sender:Reply-To:Cc:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=yZeiaCzCPgiJeTkWPkIqHyjw6WjHtBhVJAUNpa64f6o=; b=XeoLnjw9fDqteQLRgI8ZshrJ5p
	eMvsXo/kT4kRbuMhqL0DZ+9KMXdh6I4/9VTLAq3sg1NKfLJqMYHhTePRptWE9GRoCry3xIdZaWlJE
	WvFx4imAUN0slGS/cfEMECJmsTDZ2V9AqmkjBpX6GqX/D8zLHtrIh8iaTmMTBISB22eY=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiq13-000000003mI-1UTW;
	Wed, 30 Dec 2026 09:30:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1) (envelope-from
 <3OM80awkbAAs39Avlwwp2l00to.rzzrwp53p2nzy4py4.nzx@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com>)
 id 1xiq11-000000003mB-1VEj
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 09:30:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:To:From:Subject:Message-ID:Date:
 MIME-Version:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vfPbXECChi+YxsxFGzpJYJIQzbj1X1VZzejxurQP2Tk=; b=jsDK9sLwu9iFeREZtxXYHRXgSC
 Xp36G+NsUyaWcQB1nzLqTZ/lcHhWlpaMoBB16yTQhzqHmCrubdnp4sgiEVfjev3iCiRwkh+0vczB6
 e9LiP9JinLjloDgLJIrWCRtt36omtcBwCAaZmB1WlLMl9jH1NHitpWsnWUHf9R5ZLMZU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:To:From:Subject:Message-ID:Date:MIME-Version:Sender:Reply-To
 :Cc:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vfPbXECChi+YxsxFGzpJYJIQzbj1X1VZzejxurQP2Tk=; b=CgR+YUFJcTZovyd4RYdYliNf6O
 6jice22Su5U9fM5S8QkjmN8LTq2ygir5gGqwzvht79wCD40UiAoCmIvgzSmL0dbukuUCE+qGPXqgZ
 qxPJUl3Qr8q3wp3XfdLKuzmfR2bymYR5mPaiBuBqP/dqUazmmLJSc9+DpLaIpQ5FD2a4=;
Received: from mail-oi1-f197.google.com ([209.85.167.197])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiq10-000000005gl-1YJM
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 09:30:39 +0000
Received: by mail-oi1-f197.google.com with SMTP id
 5614622812f47-5735cd94235so6227769b6e.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 01:30:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798623033; x=1799227833;
 h=content-type:to:from:subject:message-id:date:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vfPbXECChi+YxsxFGzpJYJIQzbj1X1VZzejxurQP2Tk=;
 b=EbRfPrLP+1SbsBuPVH0J0DNe4K6gznwxskby1X9nt+0RAIglOHoUFEO65XpjogXcRT
 5QpvSK+SnekC+W01FR64yeQoLeYB87htXJ2L2wdg3fnx4VTCK9Z0hFjAbfOi2vwizjxp
 oIo2RaZSiRMj4kJOsNpOhzs/t7MZF+eIJ/kifaHN78ccfdkah5fZmNXucmgnKzqicuE0
 rh9ZXexR7g4cGB0in39/3gh17pgFfNZJONTdHjzDaR/VvLa/tpG8MgakU3s4LiEt3Mq/
 csz/R5Q37eh0/Q4qrnRhFYUGvr/Tg22WAyoJHMuGywpCzeFhENS/Z8FItrkjBoofBW+e
 A5aQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF77sTdI3seBOFmGzivFQMkvuvMfZ7+d+kfLyBCFF2P8S3CEpb75MSJ6Kd4kL+811q0/RdKP3BvGDOGehmkLVG5@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGp5UhDSZ71cqiAvLtmzd8a0qNSpyJqvc7EYZ/M5S8Y8qgG9Rhe
 h2zUAgZQzWFwkaQq7/4WkjmS7AvVJzemPcO+LnONqtiQC/YYdcZ0+QB4IyMjMYDfH1vNth1AXy1
 wF0K26FRRdzOtgSGfQZugmg+LYniMnwxHl/KU9MAXxH046E3nGlW5DusbOSw=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4f24:b0:580:3a97:636a with SMTP id
 5614622812f47-589a4a67a0amr22883934b6e.38.1798623032739; Wed, 30 Dec 2026
 01:30:32 -0800 (PST)
Date: Wed, 30 Dec 2026 01:30:32 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b34cf38.27c3a449.1a2834.0002.GAE@google.com>
From: syzbot <syzbot+25f7f0fada75362d27d6@syzkaller.appspotmail.com>
To: chao@kernel.org, jaegeuk@kernel.org, 
 linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
 syzkaller-bugs@googlegroups.com, yuchao0@huawei.com
X-Spam-Score: 0.4 (/)
X-Headers-End: 1xiq10-000000005gl-1YJM
Subject: [f2fs-dev] [syzbot] [f2fs?] kernel BUG in folio_end_writeback (3)
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel...
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=1100e05b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=e5f22949337dd194
dashboard link: https://syzkaller.appspot.com/bug?extid=25f7f0fada75362d27d6
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=155d00f3580000

The issue was bisected by AI to:

commit 9557727876674893d35940fddbd03d3b505e7ed8
Author: Chao Yu <yuchao0@huawei.com>
Date:   Thu Apr 22 10:19:25 2021 +0000

    f2fs: drop inplace IO if fs status is abnormal

reasoning:      https://syzkaller.appspot.com/ai_job?id=543758a2-2a90-42de-acdd-e2fbc48d3ea4

AI-generated root cause summary:
In `f2fs_inplace_write_data()` (`fs/f2fs/segment.c`), the `drop_bio:` error path
(lines 4303-4310) directly sets `bio->bi_status = BLK_STS_IOERR` and calls
`bio_endio(bio)` on the cached `*(fio->bio)` pointer without checking whether
the `bio` is still present in `sbi->write_io[DATA][temp].bio_list` or removing
its `struct bio_entry` via `del_bio_entry()`. Because
`f2fs_submit_all_merged_ipu_writes()` (from `f2fs_balance_fs()`) and
`f2fs_submit_merged_ipu_write(sbi, NULL, folio)` (from
`f2fs_folio_wait_writeback()`) can detach and submit the `bio` without clearing
the caller's local `bio` pointer in `f2fs_write_cache_pages()`, `drop_bio:` can
call `bio_endio()` a second time on an already-submitted and completed `bio`. In
the reported crash, this invokes `f2fs_write_end_bio()` ->
`folio_end_writeback()` on a folio whose `PG_writeback` bit was already cleared,
triggering `VM_BUG_ON_FOLIO(!folio_test_writeback(folio))` at
`mm/filemap.c:1722`. Conversely, if the `bio` has not yet been submitted,
`drop_bio:` ends writeback prematurely while leaving a dangling `bio_entry` in
`io->bio_list` that will later be submitted to disk and completed a second time.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=25f7f0fada75362d27d6

AI patch candidate, your feedback is welcome:
f2fs: don't call bio_endio() directly in f2fs_inplace_write_data()
https://lore.kernel.org/all/78c7c1e9-5c7d-4ddf-8074-78d73a526954@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+25f7f0fada75362d27d6@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 955772787667 ("f2fs: drop inplace IO if fs status is abnormal")

 __vm_munmap+0x240/0x420 mm/vma.c:3629
 __do_sys_munmap mm/mmap.c:1094 [inline]
 __se_sys_munmap mm/mmap.c:1091 [inline]
 __x64_sys_munmap+0x60/0x70 mm/mmap.c:1091
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
------------[ cut here ]------------
kernel BUG at mm/filemap.c:1722!
Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
CPU: 0 UID: 0 PID: 5691 Comm: syz-executor252 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:folio_end_writeback+0x3d9/0x440 mm/filemap.c:1722
Code: d0 a4 ff 48 89 df 48 c7 c6 e0 03 5a 8c e8 7f 55 02 ff 90 0f 0b e8 b7 d0 a4 ff 48 89 df 48 c7 c6 20 fb 59 8c e8 68 55 02 ff 90 <0f> 0b e8 a0 d0 a4 ff 48 89 df 48 c7 c6 e0 03 5a 8c e8 51 55 02 ff
RSP: 0018:ffffc90002f4ef30 EFLAGS: 00010246
RAX: 344f26d9795df000 RBX: ffffea00012510c0 RCX: ffffffff9c191a01
RDX: 0000000000000001 RSI: ffffffff8e8cb626 RDI: 00000000ffffffff
RBP: ffffea00012510c0 R08: ffffffff91e095bf R09: 1ffffffff23c12b7
R10: dffffc0000000000 R11: fffffbfff23c12b8 R12: 1ffffd400024a218
R13: dffffc0000000000 R14: 0000000000000000 R15: 1ffffd400024a219
FS:  0000555561bd1400(0000) GS:ffff88808a724000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007faa25c5f000 CR3: 000000001430f000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 f2fs_write_end_bio+0xc6c/0x15d0 fs/f2fs/data.c:380
 f2fs_inplace_write_data+0x4a2/0x8e0 fs/f2fs/segment.c:4308
 f2fs_do_write_data_page+0xcec/0x12b0 fs/f2fs/data.c:3257
 f2fs_write_single_data_page+0x9c4/0x1750 fs/f2fs/data.c:3403
 f2fs_write_cache_pages fs/f2fs/data.c:3665 [inline]
 __f2fs_write_data_pages fs/f2fs/data.c:3841 [inline]
 f2fs_write_data_pages+0x1d4d/0x36f0 fs/f2fs/data.c:3879
 do_writepages+0x39a/0x640 mm/page-writeback.c:2569
 filemap_writeback mm/filemap.c:391 [inline]
 filemap_fdatawrite_range mm/filemap.c:416 [inline]
 file_write_and_wait_range+0x36e/0x440 mm/filemap.c:790
 f2fs_do_sync_file+0x5c0/0x1880 fs/f2fs/file.c:367
 vfs_fsync_range fs/sync.c:199 [inline]
 vfs_fsync fs/sync.c:213 [inline]
 do_fsync fs/sync.c:224 [inline]
 __do_sys_fsync fs/sync.c:229 [inline]
 __se_sys_fsync+0x22e/0x2a0 fs/sync.c:227
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f729f8c8137
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
RSP: 002b:00007ffc569c2a80 EFLAGS: 00000202 ORIG_RAX: 000000000000004a
RAX: ffffffffffffffda RBX: 0000555561bd1400 RCX: 00007f729f8c8137
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000003
RBP: 00007f729f904e0e R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 00007ffc569c2af0
R13: 0000000000000003 R14: 00007f729f904e5a R15: 00007ffc569c2b30
 </TASK>
Modules linked in:
---[ end trace 0000000000000000 ]---
RIP: 0010:folio_end_writeback+0x3d9/0x440 mm/filemap.c:1722
Code: d0 a4 ff 48 89 df 48 c7 c6 e0 03 5a 8c e8 7f 55 02 ff 90 0f 0b e8 b7 d0 a4 ff 48 89 df 48 c7 c6 20 fb 59 8c e8 68 55 02 ff 90 <0f> 0b e8 a0 d0 a4 ff 48 89 df 48 c7 c6 e0 03 5a 8c e8 51 55 02 ff
RSP: 0018:ffffc90002f4ef30 EFLAGS: 00010246
RAX: 344f26d9795df000 RBX: ffffea00012510c0 RCX: ffffffff9c191a01
RDX: 0000000000000001 RSI: ffffffff8e8cb626 RDI: 00000000ffffffff
RBP: ffffea00012510c0 R08: ffffffff91e095bf R09: 1ffffffff23c12b7
R10: dffffc0000000000 R11: fffffbfff23c12b8 R12: 1ffffd400024a218
R13: dffffc0000000000 R14: 0000000000000000 R15: 1ffffd400024a219
FS:  0000555561bd1400(0000) GS:ffff88808a724000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007f7ca0b5dad0 CR3: 000000001430f000 CR4: 0000000000352ef0


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
