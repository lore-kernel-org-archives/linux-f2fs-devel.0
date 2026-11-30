Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8860B606A31C
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 30 Nov 2026 03:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jELyUH9q;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VdHPycsT;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fJVK279z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:From:Message-ID:In-Reply-To:Date:MIME-Version:Sender:Reply-To:Cc:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:References:List-Unsubscribe-Post:
	List-Owner; bh=7ump9T0YMA2aecYsjKkD1ZNxtIFYfZFYDtLnQmdYNhs=; b=jELyUH9qUpOpK/
	C+LIQsEcdf2SLCafEwG6jHCoBFYHf8lEkLVjXN7023de6B4gAV0X/HPhyof7l7v4TDWIBdZYDlK7K
	/UwgMYH6zMY04JexGlZbr7YHUJdbXqQn1leWOp3+CLBHcJ2MFf3fI+wvznnq2J9NIxlfUnj95F5PD
	nIU=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xXsD5-000000000ai-0rTR;
	Mon, 30 Nov 2026 03:37:47 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1) (envelope-from
 <3g-8MawkbAPQouvgWhhanWlleZ.ckkchaqoanYkjpajp.Yki@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com>)
 id 1xXsD3-000000000ab-3XZ4
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 03:37:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:To:From:Subject:Message-ID:In-Reply-To
 :Date:MIME-Version:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rEB/SvnEikyewY/98mQIEPHdWi6wbH0+SaEsBi0HiNM=; b=VdHPycsT9SxcGB2ZzVyqUHqff2
 G6Mw25YmG0IXU7hpepvachanNP/zMNsj8NvQXF1zyRROvtIfTxn4QxvRLkEOCmuvq59nXuZ5cApAc
 3OgpJY1yxFkXotiMdSL/8Srf9bzBj9tECLuyBaeLXSO4BR63+XYLN3eQcpltxVrzBEE8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:To:From:Subject:Message-ID:In-Reply-To:Date:MIME-Version:
 Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rEB/SvnEikyewY/98mQIEPHdWi6wbH0+SaEsBi0HiNM=; b=fJVK279zuU9LVQ1WxJcyPS8E03
 eeNLR794u4rws2p6htg4myclFDaXNXMe19dBfwtNMYf4wKtRgzYSmFL7WcYZZ+/B6VLynEg2w89EW
 fMQbJznEJ6VY2IRxCsZpu6+3tBtZ1AV3qOr1sZrQOTgxVfpDVeik4H4n0vNAVUyG8RWE=;
Received: from mail-ot1-f69.google.com ([209.85.210.69])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXsD3-000000008Ar-0MHi
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 03:37:45 +0000
Received: by mail-ot1-f69.google.com with SMTP id
 46e09a7af769-863a494dddaso1971923a34.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sun, 29 Nov 2026 19:37:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796009859; x=1796614659;
 h=content-type:to:from:subject:message-id:in-reply-to:date
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=rEB/SvnEikyewY/98mQIEPHdWi6wbH0+SaEsBi0HiNM=;
 b=MyAc0uPYQF4XD8nw8Pl1GEtgyweQfy+iR9WE5RUxP6ProbGJbd5EiufUwBuyNy7/2Q
 ywDN3k7frAn8qO64QhmwHiG5MbwYXBSw7ywagMtpvVk/u3fwdxXMbBO6Ks1Gi7D6oJwu
 vmKQ9+kHjHnLrm96GJu3gEyo8DE5bo9OJU66Sp2rLnHq0s4fnH0QaH7KHgLrGtoA62p6
 +dRmHjLEi/OSaHmVJjT49h09IM8baUsJRja/Qglnyqn4CKYjWXYAB2K9TrfFO9iqcHXM
 1cd9ztHfLPuaYn3cw3iJC35zKBL+EbIqt3LXYpN2pNtybnuYLNOmMKogbe7vDRejN8+g
 M6xQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHILXanY9sW4Joo2SzD4aXrurOeprX1iJt6fgeT1zbQ9xFyqCok4i3QELLhXbPI+6krI+WhU82E2uPzvHSN/ORJ@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+Zb2yW73eocMbFQxIOys48TwNUG7YSryBe/mH2ombUsXdT5q64
 PyPcvyilTS8Cey4YsyBAPgNfI5Dn4xFyac9U7cnLe2EBgehDnijQWPoE8/zyTz933tgFOq3+3TP
 Gw35QDZTgDY5QK/vqlRqzD721b9+unXIddIuHq7GTnyy4K2UmHjSWO8+bnUY=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2447:b0:4b8:4703:db90 with SMTP id
 5614622812f47-5797cabc79emr25216711b6e.25.1796009859502; Sun, 29 Nov 2026
 19:37:39 -0800 (PST)
Date: Sun, 29 Nov 2026 19:37:39 -0800
In-Reply-To: <6b0bce4f.417e6985.1597c7.009f.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0cef83.3ba11d86.1c9c77.0006.GAE@google.com>
From: syzbot <syzbot+467d56faa7809a907f05@syzkaller.appspotmail.com>
To: chao@kernel.org, jaegeuk@kernel.org, 
 linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
 syzkaller-bugs@googlegroups.com
X-Spam-Score: 0.6 (/)
X-Headers-End: 1xXsD3-000000008Ar-0MHi
Subject: Re: [f2fs-dev] [syzbot] [f2fs?] kernel BUG in f2fs_put_super (6)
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

syzbot has found a reproducer for the following issue on:

HEAD commit:    4f069ab1ec24 Merge tag 'scsi-fixes' of git://git.kernel.or..
git tree:       upstream
console+strace: https://syzkaller.appspot.com/x/log.txt?x=1141707e580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=fc1834b4a2e3ba54
dashboard link: https://syzkaller.appspot.com/bug?extid=467d56faa7809a907f05
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=13f858cd580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=17f858cd580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/66ff8e791620/disk-4f069ab1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/35a2aede79e4/vmlinux-4f069ab1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/408f236d215b/bzImage-4f069ab1.xz
mounted in repro: https://storage.googleapis.com/syzbot-assets/d914a2a47804/mount_0.gz
  fsck result: failed (log: https://syzkaller.appspot.com/x/fsck.log?x=11f858cd580000)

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

F2FS-fs (loop3): detect filesystem reference count leak during umount, type: 2, count: -1, err: -5, cp_err: 1
------------[ cut here ]------------
kernel BUG at fs/f2fs/super.c:2084!
Oops: invalid opcode: 0000 [#1] SMP KASAN PTI
CPU: 1 UID: 0 PID: 5626 Comm: syz-executor204 Not tainted syzkaller #0 PREEMPT_{RT,(full)} 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
RIP: 0010:f2fs_put_super+0x145a/0x1460 fs/f2fs/super.c:2084
Code: c1 e8 03 83 e0 01 48 8b 7c 24 18 31 f6 48 c7 c2 60 54 df 8b 44 89 f9 4d 89 f0 44 8b 4c 24 28 50 e8 fb 21 fd ff 48 83 c4 08 90 <0f> 0b 0f 1f 40 00 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90
RSP: 0018:ffffc90004ce7800 EFLAGS: 00010296
RAX: 4b622689e1bfa200 RBX: dffffc0000000000 RCX: 4b622689e1bfa200
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000000
RBP: ffffc90004ce7a78 R08: 0000000000000000 R09: 0000000000000000
R10: dffffc0000000000 R11: fffff5200099ce89 R12: ffff88803621c084
R13: ffff88803621c087 R14: ffffffffffffffff R15: 0000000000000002
FS:  000055558cad3400(0000) GS:ffff8881247fa000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007ffd8e1178fc CR3: 000000004635a000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 generic_shutdown_super+0x140/0x2d0 fs/super.c:723
 kill_block_super+0x44/0xa0 fs/super.c:1852
 kill_f2fs_super+0x3b5/0x700 fs/f2fs/super.c:5788
 deactivate_locked_super+0xbe/0x110 fs/super.c:558
 cleanup_mnt+0x204/0x2a0 fs/namespace.c:1396
 task_work_run+0x1d9/0x260 kernel/task_work.c:233
 ptrace_notify+0x258/0x290 kernel/signal.c:2598
 ptrace_report_syscall include/linux/ptrace.h:416 [inline]
 ptrace_report_syscall_exit+0x2d/0x50 include/linux/ptrace.h:477
 arch_ptrace_report_syscall_exit include/linux/entry-common.h:240 [inline]
 syscall_exit_work include/linux/entry-common.h:273 [inline]
 syscall_exit_to_user_mode_work include/linux/entry-common.h:304 [inline]
 syscall_exit_to_user_mode include/linux/entry-common.h:341 [inline]
 do_syscall_64+0x4c4/0x540 arch/x86/entry/syscall_64.c:107
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f13496c5717
Code: bf 41 4d 56 53 b8 9d 00 00 00 0f 05 83 f8 ea 75 a2 c7 05 b8 a3 0a 00 00 00 00 00 eb 96 e8 31 06 00 00 90 b8 a6 00 00 00 0f 05 <48> 3d 00 f0 ff ff 77 01 c3 48 c7 c2 d0 ff ff ff f7 d8 64 89 02 b8
RSP: 002b:00007ffd8e1178e8 EFLAGS: 00000206 ORIG_RAX: 00000000000000a6
RAX: 0000000000000000 RBX: 0000000000018830 RCX: 00007f13496c5717
RDX: 0000000000000000 RSI: 0000000000000009 RDI: 00007ffd8e1179a0
RBP: 00007ffd8e1179a0 R08: 00007ffd8e1189a0 R09: 00000000ffffffff
R10: 0000000000000000 R11: 0000000000000206 R12: 00007ffd8e118a50
R13: 000055558cad4760 R14: 431bde82d7b634db R15: 00007ffd8e1189f4
 </TASK>
Modules linked in:
---[ end trace 0000000000000000 ]---
RIP: 0010:f2fs_put_super+0x145a/0x1460 fs/f2fs/super.c:2084
Code: c1 e8 03 83 e0 01 48 8b 7c 24 18 31 f6 48 c7 c2 60 54 df 8b 44 89 f9 4d 89 f0 44 8b 4c 24 28 50 e8 fb 21 fd ff 48 83 c4 08 90 <0f> 0b 0f 1f 40 00 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90
RSP: 0018:ffffc90004ce7800 EFLAGS: 00010296
RAX: 4b622689e1bfa200 RBX: dffffc0000000000 RCX: 4b622689e1bfa200
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000000
RBP: ffffc90004ce7a78 R08: 0000000000000000 R09: 0000000000000000
R10: dffffc0000000000 R11: fffff5200099ce89 R12: ffff88803621c084
R13: ffff88803621c087 R14: ffffffffffffffff R15: 0000000000000002
FS:  000055558cad3400(0000) GS:ffff8881246fa000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 000055558cadc798 CR3: 000000004635a000 CR4: 00000000003526f0


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
