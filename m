Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0AEB606A31C
	for <linux-f2fs-devel@archiver.kernel.org>; Sun, 29 Nov 2026 07:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=OC9J9Moq;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fnge67bB;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bYgmksOE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:From:Message-ID:Date:MIME-Version:Sender:Reply-To:Cc:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=Y0wGB6DOtfqwWYfXjki2cmvFJbEy9zHU5RI02BQH4nc=; b=OC9J9Moq1ciR7mOMgZfkCJVicK
	3fKnx/egU0x9bQKy66AYv0J2xAtcgFNbNrRA+q1vW48gVh0SLetVY41Vi/Rs76NhTC5GlyWhh00pH
	zPZ/3Vzmfjck1PW/diVg+PhXqsLGYAhwYaK79Vi3E214XJ0t0rxcKyW8nzGWXL48sWGc=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xXYwx-00000000703-2a0y;
	Sun, 29 Nov 2026 07:03:51 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1) (envelope-from
 <3T84LawkbAHoqwxiYjjcpYnngb.emmejcsqcpamlrclr.amk@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com>)
 id 1xXYww-000000006zw-170S
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 07:03:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:To:From:Subject:Message-ID:Date:
 MIME-Version:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZsMa+EhEEFOKfGqABeBqfQe8RyARSe1pxfsmzrY8OSo=; b=fnge67bB9oFq2JUKePTtOIeg3a
 pzw5jgD85BDbjPoCYSv28LxUR568vEOZogxM2GjDq3KattaR0WAVKEiCV3SGxbewu9FY8b6Jz5TGL
 gHydAXUi99X/kF/BHOBrF9oShbSTNuoNVVqk74wliA0nUZW0zayvU+judZsfADZ+pCKo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:To:From:Subject:Message-ID:Date:MIME-Version:Sender:Reply-To
 :Cc:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZsMa+EhEEFOKfGqABeBqfQe8RyARSe1pxfsmzrY8OSo=; b=bYgmksOEAhLcvjAbaDSUvToVnP
 nMR9ehLUQEp5zPJvT3YtRxx/2uTGMG+BOL7nvUOBIO1p2s8vjASGdUUZQdGqyNtGpN1LKjaBUVPf1
 enipz5aCyJMdz3nI6+eM8sIWzkCfZ/kLJ0EQiRWCLFlhhe0XZ83Os5+OFB+oMGDnH588=;
Received: from mail-oi1-f199.google.com ([209.85.167.199])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXYwv-000000005q6-1xQo
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 07:03:50 +0000
Received: by mail-oi1-f199.google.com with SMTP id
 5614622812f47-4b37620eb73so11899007b6e.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sat, 28 Nov 2026 23:03:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795935824; x=1796540624;
 h=content-type:to:from:subject:message-id:date:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZsMa+EhEEFOKfGqABeBqfQe8RyARSe1pxfsmzrY8OSo=;
 b=gdJdOAvYfHfdKUi5Oa4pqM5r+fKbsLOOpKR+iUQrNVLZdHq+hxspmm4u9Q7/zQY+SZ
 914dBu66cC+kYYDPI8TDC/Sigi6DR4vrxzhUYnRlpj/F/3YZ8ggYgVokt427CXT6fUqP
 jvwHXGj8ljxWLNowzuXZClNp8aYTxMcUyLArj6nHjYKuMJtWL34tLA2QyMUxe3F4ZPhJ
 CLo//SJ6fHbEMQRY0uVLtDlNhqEruNvKqZuPAI16q8vMOgKueRjt37j8qIorRUwj8RWO
 1xvn28kFUjCdi/5mjV+J0DZr8KBXL3l+7zxfT0XqI0Ok3Neo3awOaPY2m8JOz8NcLbEQ
 iafA==
X-Forwarded-Encrypted: i=1;
 AL+hErFbSTs/OJr9krgrsOLCo3H8YZ0Gnz4k/2za7/6j0/vuYAP/+Acm0O6XwiVbWd0P9Wn7HiG7OPFdKdoxtMRkRtmT@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/VmLpRhPETAyVExDbigzk2WcUH+o5Bk1vaS0TDMcf7nzCC3fzf
 FzNDQqPeppiJpTy0IQi24TF11lLzpjaM0PUh0psBHIJx6F5KDFsARrm0liB3gDxTfO3oMM5cTRW
 AAZ7T1H63NB/c+acGg2Fr5t9DCTjgz+04gmlcPorceCVWR+JQZ9r8t0FNue4=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: by 2002:a05:6808:30aa:b0:573:2f45:6441 with SMTP id
 5614622812f47-57a06b1d9c5mr30646769b6e.5.1795935823788; Sat, 28 Nov 2026
 23:03:43 -0800 (PST)
Date: Sat, 28 Nov 2026 23:03:43 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0bce4f.417e6985.1597c7.009f.GAE@google.com>
From: syzbot <syzbot+467d56faa7809a907f05@syzkaller.appspotmail.com>
To: chao@kernel.org, jaegeuk@kernel.org, 
 linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
 syzkaller-bugs@googlegroups.com
X-Spam-Score: 0.6 (/)
X-Headers-End: 1xXYwv-000000005q6-1xQo
Subject: [f2fs-dev] [syzbot] [f2fs?] kernel BUG in f2fs_put_super (6)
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

syzbot found the following issue on:

HEAD commit:    7cd8495c0f16 Merge tag 'io_uring-7.4-20261127' of git://gi..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=15291b4d580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=ecf66ac0f0885fc5
dashboard link: https://syzkaller.appspot.com/bug?extid=467d56faa7809a907f05
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/6882ee450f0f/disk-7cd8495c.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/2522d0f617b0/vmlinux-7cd8495c.xz
kernel image: https://storage.googleapis.com/syzbot-assets/d7bf9f20704c/bzImage-7cd8495c.xz

The issue was bisected by AI to:

commit 2c8a4a28233482ad697db92d86da10fcb498eaf7
Author: Jaegeuk Kim <jaegeuk@kernel.org>
Date:   Tue Nov 14 01:46:38 2017 +0000

    f2fs: expose quota information in debugfs

reasoning:      https://syzkaller.appspot.com/ai_job?id=afdc04f1-1f8f-4df0-b173-64508745fa2f

AI-generated root cause summary:
In f2fs, sbi->nr_caches[F2FS_DIRTY_QDATA] is incremented in
inode_inc_dirty_pages() and decremented in inode_dec_dirty_pages() conditionally
on IS_NOQUOTA(inode) (S_NOQUOTA), which assumes S_NOQUOTA cannot change while an
inode has dirty folios. However, f2fs_quota_on() flushes dirty pages via
filemap_fdatawrite()/filemap_fdatawait() without holding inode_lock,
filemap_invalidate_lock, or denying concurrent writes/mmap faults before
dquot_quota_on() -> vfs_setup_quota_inode() sets S_NOQUOTA on the inode. A folio
dirtied during that window increments F2FS_DIRTY_DATA without incrementing
F2FS_DIRTY_QDATA, and when subsequently written back or invalidated (including
by sync_filesystem() inside dquot_load_quota_sb()) after S_NOQUOTA is set,
inode_dec_dirty_pages() decrements both F2FS_DIRTY_DATA and F2FS_DIRTY_QDATA,
driving F2FS_DIRTY_QDATA to -1 and triggering f2fs_bug_on(sbi, 1) in
f2fs_put_super().

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=467d56faa7809a907f05

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+467d56faa7809a907f05@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 2c8a4a282334 ("f2fs: expose quota information in debugfs")

F2FS-fs (loop2): detect filesystem reference count leak during umount, type: 2, count: -1, err: -5, cp_err: 1
------------[ cut here ]------------
kernel BUG at fs/f2fs/super.c:2084!
Oops: invalid opcode: 0000 [#1] SMP KASAN PTI
CPU: 1 UID: 0 PID: 9855 Comm: syz-executor Not tainted syzkaller #0 PREEMPT_{RT,(full)} 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
RIP: 0010:f2fs_put_super+0x145a/0x1460 fs/f2fs/super.c:2084
Code: c1 e8 03 83 e0 01 48 8b 7c 24 18 31 f6 48 c7 c2 20 54 df 8b 44 89 f9 4d 89 f0 44 8b 4c 24 28 50 e8 fb 21 fd ff 48 83 c4 08 90 <0f> 0b 0f 1f 40 00 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90
RSP: 0018:ffffc900060df8c0 EFLAGS: 00010296
RAX: fdbdcb890ea42100 RBX: dffffc0000000000 RCX: fdbdcb890ea42100
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000000
RBP: ffffc900060dfb38 R08: 0000000000000000 R09: 0000000000000000
R10: dffffc0000000000 R11: fffff52000c1bea1 R12: ffff88802a8b8084
R13: ffff88802a8b8087 R14: ffffffffffffffff R15: 0000000000000002
FS:  00005555614a9500(0000) GS:ffff8881247f8000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007f146c9d7000 CR3: 000000003c794000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 generic_shutdown_super+0x140/0x2d0 fs/super.c:723
 kill_block_super+0x44/0xa0 fs/super.c:1852
 kill_f2fs_super+0x3b5/0x700 fs/f2fs/super.c:5788
 deactivate_locked_super+0xbe/0x110 fs/super.c:558
 cleanup_mnt+0x204/0x2a0 fs/namespace.c:1396
 task_work_run+0x1d9/0x260 kernel/task_work.c:233
 resume_user_mode_work include/linux/resume_user_mode.h:50 [inline]
 __exit_to_user_mode_loop kernel/entry/common.c:70 [inline]
 exit_to_user_mode_loop+0x204/0x770 kernel/entry/common.c:101
 __exit_to_user_mode_prepare include/linux/irq-entry-common.h:207 [inline]
 syscall_exit_to_user_mode_prepare include/linux/irq-entry-common.h:230 [inline]
 syscall_exit_to_user_mode include/linux/entry-common.h:343 [inline]
 do_syscall_64+0x336/0x540 arch/x86/entry/syscall_64.c:107
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f8ead2aadc7
Code: a2 c7 05 2c 69 25 00 00 00 00 00 eb 96 e8 b1 13 00 00 90 31 f6 e9 09 00 00 00 66 0f 1f 84 00 00 00 00 00 b8 a6 00 00 00 0f 05 <48> 3d 00 f0 ff ff 77 01 c3 48 c7 c2 e8 ff ff ff f7 d8 64 89 02 b8
RSP: 002b:00007ffd4e9e6048 EFLAGS: 00000246 ORIG_RAX: 00000000000000a6
RAX: 0000000000000000 RBX: 00007f8ead33955b RCX: 00007f8ead2aadc7
RDX: 0000000000000000 RSI: 0000000000000009 RDI: 00007ffd4e9e6100
RBP: 00007ffd4e9e6100 R08: 00007ffd4e9e7100 R09: 00000000ffffffff
R10: 0000000000000000 R11: 0000000000000246 R12: 00007ffd4e9e7190
R13: 00007f8ead33955b R14: 0000000000079cba R15: 00007ffd4e9e71d0
 </TASK>
Modules linked in:
---[ end trace 0000000000000000 ]---
RIP: 0010:f2fs_put_super+0x145a/0x1460 fs/f2fs/super.c:2084
Code: c1 e8 03 83 e0 01 48 8b 7c 24 18 31 f6 48 c7 c2 20 54 df 8b 44 89 f9 4d 89 f0 44 8b 4c 24 28 50 e8 fb 21 fd ff 48 83 c4 08 90 <0f> 0b 0f 1f 40 00 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90
RSP: 0018:ffffc900060df8c0 EFLAGS: 00010296
RAX: fdbdcb890ea42100 RBX: dffffc0000000000 RCX: fdbdcb890ea42100
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000000
RBP: ffffc900060dfb38 R08: 0000000000000000 R09: 0000000000000000
R10: dffffc0000000000 R11: fffff52000c1bea1 R12: ffff88802a8b8084
R13: ffff88802a8b8087 R14: ffffffffffffffff R15: 0000000000000002
FS:  00005555614a9500(0000) GS:ffff8881247f8000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007f146c9d7000 CR3: 000000003c794000 CR4: 00000000003526f0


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
