Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF7FB606A689
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 30 Dec 2026 14:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Ke38Og75;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=TIg6RlxI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=abJ3Cbsm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:From:Message-ID:In-Reply-To:Date:MIME-Version:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:References:List-Unsubscribe-Post:
	List-Owner; bh=qlAoSC4CXc10EilTC/8GtackGQ+P9zu0sNeQpJz44Uo=; b=Ke38Og752G1a1o
	RXwp2SCBbVCrFDTFcUt5F8ynUA2dY+oU5oiod4BrAW4SElKTccvC4jLlnSZhmUIA9axhk+Z93qHbq
	7t2Xr7FzHbkvHNUyYCNCsuMI1j289m/3/L7onFxE7339Q1JCCGrgpdidNfH3La3hRkSp6skQ0fXkl
	UzU=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiuyH-000000002s9-3dSk;
	Wed, 30 Dec 2026 14:48:09 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1) (envelope-from
 <3oRk1awkbAAo289ukvvo1kzzsn.qyyqvo42o1myx3ox3.myw@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com>)
 id 1xiuyG-000000002s3-41Cd
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 14:48:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:From:Subject:Message-ID:
 In-Reply-To:Date:MIME-Version:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:References:List-Id:List-Help:
 List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
 List-Archive; bh=jYxwmk7tKnB2Gt9n0z42HzlFQqeyrUxWnjh2AOwEpgs=; b=TIg6RlxIwG5Q
 ua7YyQ2ySy8SYHx/zO3n7tCfA7VuyqB2z4PkGeuPOqUHEhk+Yi3ldlS9zyfuJvksj6FCa8bwqYEfl
 +JHDytTVz7SUM0VQgP8pk2ImNB8jQAKB8G0XZhUL5gowZhr2+Rxy/7a1YDMLZxsZ3qIG38njq9eEd
 GvLS0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:From:Subject:Message-ID:In-Reply-To:Date:MIME-Version:
 Sender:Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jYxwmk7tKnB2Gt9n0z42HzlFQqeyrUxWnjh2AOwEpgs=; b=abJ3CbsmZRJ/qGver3inWnUu06
 qgfzM9FCFyvOq7Xy2tr04YR/a+v/p80/CyptiqKQmo/pMBif7GTD9IPTKGMSz+LJNTyKrGaSNgU3Y
 J8sUAJBj9sS7SULiCvXaLSDKIkB0Gzwq97M/fUZ1pIEYE8SBY0GQ40ok6anssAvg8Dyc=;
Received: from mail-oi1-f199.google.com ([209.85.167.199])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiuyF-000000004Ve-2B83
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 14:48:08 +0000
Received: by mail-oi1-f199.google.com with SMTP id
 5614622812f47-4ea2c058e67so7955929b6e.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 06:48:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798642082; x=1799246882;
 h=content-type:cc:to:from:subject:message-id:in-reply-to:date
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=jYxwmk7tKnB2Gt9n0z42HzlFQqeyrUxWnjh2AOwEpgs=;
 b=Ms6pcfL/482hOQ0zloB4wFImjfKCe9LTOSahGaghzjgjW5MBsZGJcyCqFLagGQRSC3
 aDxwW2IMBJmsNFrHSc5XD3VRCMsY1TRuv5aygzbY6yCu9emdCrOzKsdTm2edKOVH4XYb
 oZLsy1yRxlQLCksMYC5DtP+1aVA/LhekcwQfZpZ2oi3W7kTalEF1tMSKcMJssh0lmJ5S
 EMCxa8BE4nzaDtPy9fr7QdcoJjRYJZQ32bQukPCn9b1FEV1cuyLTsB9DB0zmlyETY7/n
 aibvmchtgsLxr6pF+oLDzDisIKrbtWPO3agO5agnSDpLF7yboLEj14dKSRcw+rgO3nqB
 KSzg==
X-Forwarded-Encrypted: i=1;
 AL+hErFWA1hKr7jSl75rJFS6kQbk/fPB83+3pBI2L87Jj8+2GkR/Vqdpf6110QP3kwmWUuDd49fPA0h2i+9hyV50BtZx@lists.sourceforge.net
X-Gm-Message-State: AB4q+uE6AKudWWFEpfSJYjPL+LXoIU4SwtWQiOiKBs0aeRm2JJWeeAxK
 T7rwMztjg/YdtvEVFcKAltJXkYAWhn5bUHmElxejrHUIGb0UnWo7owKTb5ZLq/sIzpgh9Dq6Vmr
 Ucf7Io1e0N9GKZ4s/a7rMA4o+lNxihh4T8RhdizuDJ3d1yn8n/RwUjRl6ZlQ=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: by 2002:a05:6808:670d:b0:586:59a8:f47d with SMTP id
 5614622812f47-5899d3b1b44mr22307687b6e.39.1798642081858; Wed, 30 Dec 2026
 06:48:01 -0800 (PST)
Date: Wed, 30 Dec 2026 06:48:01 -0800
In-Reply-To: <20261223115636.275396-1-yebin@huaweicloud.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b3519a1.00b9346b.be1cf.0774.GAE@google.com>
From: syzbot ci <syzbot+cif7de03378082d3a2@syzkaller.appspotmail.com>
To: adilger.kernel@dilger.ca, akpm@linux-foundation.org, 
 baolin.wang@linux.alibaba.com, chao@kernel.org, david@kernel.org, 
 hch@infradead.org, heming.zhao@suse.com, hughd@google.com, jack@suse.cz, 
 jaegeuk@kernel.org, jfs-discussion@lists.sourceforge.net, jlbec@evilplan.org, 
 joseph.qi@linux.alibaba.com, linux-ext4@vger.kernel.org, 
 linux-f2fs-devel@lists.sourceforge.net, linux-fsdevel@vger.kernel.org, 
 linux-mm@kvack.org, mark@fasheh.com, ocfs2-devel@lists.linux.dev, 
 ojaswin@linux.ibm.com, ritesh.list@gmail.com, shaggy@kernel.org, 
 tytso@mit.edu, viro@zeniv.linux.org.uk, yebin@huaweicloud.com
X-Spam-Score: 0.4 (/)
X-Headers-End: 1xiuyF-000000004Ve-2B83
Subject: [f2fs-dev] [syzbot ci] Re: quota: fix dquot lookup and acquisition
 against freezing
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

syzbot ci has tested the following series

[v4] quota: fix dquot lookup and acquisition against freezing
https://lore.kernel.org/all/20261223115636.275396-1-yebin@huaweicloud.com
* [PATCH v4 01/12] quota: pass read-only flag to ->acquire_dquot()
* [PATCH v4 02/12] shmem: support read-only dquot lookup
* [PATCH v4 03/12] ext4: use read-only dquot lookup in ext4_statfs_project()
* [PATCH v4 04/12] f2fs: use read-only dquot lookup in f2fs_statfs_project()
* [PATCH v4 05/12] f2fs: protect dquot acquisition against freezing
* [PATCH v4 06/12] quota: serialize dq_dqb initialization in qtree_read_dquot()
* [PATCH v4 07/12] ocfs2: support read-only dquot lookup in ->acquire_dquot()
* [PATCH v4 08/12] jfs: protect dquot acquisition against freezing
* [PATCH v4 09/12] ext2: protect dquot acquisition against freezing
* [PATCH v4 10/12] quota: use read-only dquot lookup for quota queries
* [PATCH v4 11/12] quota: wait for thaw for Q_SYNC
* [PATCH v4 12/12] ext4: protect ext4_acquire_dquot against freezing

and found the following issue:
possible deadlock in jbd2_log_wait_commit

Full report is available here:
https://ci.syzbot.org/series/326f28fa-0a33-4d4f-a4ff-646f89fb3fda

***

possible deadlock in jbd2_log_wait_commit

tree:      mm-new
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/akpm/mm.git
base:      1d13ac1521613f14596217d28de93389b3cd2924
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/858c866c-95f8-4bdb-8439-9866d36ec28a/config

loop5: detected capacity change from 0 to 4096
EXT4-fs warning (device sda1): verify_group_input:180: Cannot read last block (266218)
======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Not tainted
------------------------------------------------------
syz.5.3996/6913 is trying to acquire lock:
ffff88810f858950 (jbd2_handle){++++}-{0:0}, at: jbd2_log_wait_commit+0x16c/0x4d0

but task is already holding lock:
ffff88810f858168 (&journal->j_barrier){+.+.}-{4:4}, at: jbd2_journal_lock_updates+0x2cc/0x370

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #5 (&journal->j_barrier){+.+.}-{4:4}:
       __mutex_lock+0x197/0x15a0
       jbd2_journal_lock_updates+0x2cc/0x370
       __ocfs2_flush_truncate_log+0x2b3/0x1230
       ocfs2_flush_truncate_log+0x4f/0x70
       ocfs2_sync_fs+0x11c/0x340
       sync_filesystem+0x21c/0x280
       generic_shutdown_super+0x7a/0x2d0
       kill_block_super+0x44/0xa0
       deactivate_locked_super+0xbe/0x110
       cleanup_mnt+0x204/0x2a0
       task_work_run+0x1d9/0x260
       exit_to_user_mode_loop+0x204/0x770
       do_syscall_64+0x336/0x540
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #4 (&ocfs2_sysfile_lock_key[TRUNCATE_LOG_SYSTEM_INODE]){+.+.}-{4:4}:
       down_write+0x91/0x200
       ocfs2_xattr_set+0xc96/0x13f0
       __vfs_setxattr+0x507/0x560
       __vfs_setxattr_noperm+0x12a/0x660
       vfs_setxattr+0x151/0x370
       ovl_get_workdir+0xd29/0x1ac0
       ovl_fill_super+0x1a89/0x4d60
       get_tree_nodev+0xbe/0x150
       vfs_get_tree+0x92/0x2a0
       do_new_mount+0x319/0xc10
       __se_sys_mount+0x31d/0x420
       do_syscall_64+0x171/0x540
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #3 (&ocfs2_quota_ip_alloc_sem_key){++++}-{4:4}:
       down_read+0x45/0x320
       ocfs2_lock_global_qf+0x260/0x400
       ocfs2_acquire_dquot+0x2ad/0xd80
       __dqget+0x7a9/0xcd0
       dquot_get_next_dqblk+0xb7/0x150
       quota_getnextquota+0x2d7/0x4e0
       __se_sys_quotactl+0x703/0x820
       do_syscall_64+0x171/0x540
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #2 (&dquot->dq_lock){+.+.}-{4:4}:
       __mutex_lock+0x197/0x15a0
       __dqget+0x706/0xcd0
       dquot_transfer+0x446/0x660
       ext4_setattr+0x8be/0x1550
       notify_change+0xd76/0x10a0
       chown_common+0x45e/0x6e0
       ksys_fchown+0xe9/0x160
       __x64_sys_fchown+0x7a/0x90
       do_syscall_64+0x171/0x540
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #1 (&ei->xattr_sem){++++}-{4:4}:
       down_write+0x91/0x200
       ext4_xattr_set_handle+0x198/0x15f0
       ext4_xattr_set+0x257/0x340
       __vfs_setxattr+0x507/0x560
       __vfs_setxattr_noperm+0x12a/0x660
       vfs_setxattr+0x151/0x370
       file_setxattr+0x1d9/0x2b0
       __se_sys_fsetxattr+0x331/0x370
       do_syscall_64+0x171/0x540
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #0 (jbd2_handle){++++}-{0:0}:
       __lock_acquire+0x164c/0x2de0
       lock_acquire+0x115/0x350
       jbd2_log_wait_commit+0x182/0x4d0
       jbd2_journal_flush+0x224/0xd40
       ext4_ioctl_group_add+0x231/0x430
       ext4_ioctl+0x2286/0x4ba0
       __se_sys_ioctl+0xfc/0x170
       do_syscall_64+0x171/0x540
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

other info that might help us debug this:

Chain exists of:
  jbd2_handle --> &ocfs2_sysfile_lock_key[TRUNCATE_LOG_SYSTEM_INODE] --> &journal->j_barrier

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  lock(&journal->j_barrier);
                               lock(&ocfs2_sysfile_lock_key[TRUNCATE_LOG_SYSTEM_INODE]);
                               lock(&journal->j_barrier);
  lock(jbd2_handle);

 *** DEADLOCK ***

locks held by syz.5.3996/6913: 2, on CPU#0:
 #0: ffff88810f842478 (sb_writers#4){.+.+}-{0:0}, at: mnt_want_write_file+0x60/0x250
 #1: ffff88810f858168 (&journal->j_barrier){+.+.}-{4:4}, at: jbd2_journal_lock_updates+0x2cc/0x370

stack backtrace:
CPU: 0 UID: 0 PID: 6913 Comm: syz.5.3996 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 print_circular_bug+0x2e2/0x300
 check_noncircular+0x12f/0x150
 __lock_acquire+0x164c/0x2de0
 lock_acquire+0x115/0x350
 jbd2_log_wait_commit+0x182/0x4d0
 jbd2_journal_flush+0x224/0xd40
 ext4_ioctl_group_add+0x231/0x430
 ext4_ioctl+0x2286/0x4ba0
 __se_sys_ioctl+0xfc/0x170
 do_syscall_64+0x171/0x540
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7ff1af5a9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007ff1b0464028 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
RAX: ffffffffffffffda RBX: 00007ff1af835fa0 RCX: 00007ff1af5a9c99
RDX: 0000200000000300 RSI: 0000000040286608 RDI: 0000000000000003
RBP: 00007ff1af63b203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007ff1af836038 R14: 00007ff1af835fa0 R15: 00007ffed5d56418
 </TASK>
kcov: kcov_task_exit: t = ffff88810e3d9e40, kcov->t = ffff88810e3d9e40


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
