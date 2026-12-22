Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01CE606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:38:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=OF/gkk7H;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=h7HIp8BD;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Nl6+aXFZ;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qkQeNIRe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=tgldtSCvqtlMCwXbjt3P8Av8jWu9b3uirMWo0NYIVCU=; b=OF/gkk7Hc9bxs9yPH4Ei2ZYmAQ
	oT8u916C2cjnaLwQn/z1p2Hb8nPCj5BffNE3pJKsgNsdL3rU/1uBV1cMnMRyTW95Rkl/6aASPodsv
	cZPtbJ/2XB1EgV/cgmJNQPSt3DT70TZLVFlSs1C/mPO4sPQOoRUBS9FY1tBnd1ZGJ9WU=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfopZ-000000004hW-1l92;
	Tue, 22 Dec 2026 01:38:21 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <discodization@gmail.com>) id 1xfopL-000000004hG-3Iuc
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 01:38:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NoNaIsYprdxFCMtSe/OxxmWtSGdOJkH+fvFv9L0etkM=; b=h7HIp8BD3KK8tocpWP9BYrtvDr
 /mCS/Sa4QZCQBTXNLNS4a5L6qeTKA1a8IyxQCvLWTEOiiOhAmU321qkutsnzlbKDT4UriKn/jF+ip
 jaIn0hfdSul8obrQ4Ueh9oC1iimAqwsHv4qu82Ghqc11a3lLOPGV189+p1tl8FYswy7k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NoNaIsYprdxFCMtSe/OxxmWtSGdOJkH+fvFv9L0etkM=; b=Nl6+aXFZqjQ8tXtAPWTqex3iEa
 j7+BEgobkWv9As2WrB5DezBVx1ZfFBaJGqeP/QykHzMm1MAsMd8TL9tl7g+49DMSHD6IOgCK0yfoP
 MUbN8xbgJJYwQmU2n5EpgR4bHV8Nv26RbIIlXyZnltJCLp2L/tQxM1qOlJ1bI9Ptrirk=;
Received: from mail-dy1-f173.google.com ([74.125.82.173])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfopK-000000003D9-0qzP
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 01:38:07 +0000
Received: by mail-dy1-f173.google.com with SMTP id
 5a478bee46e88-38a456f1491so827377eec.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 17:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797903480; x=1798508280; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NoNaIsYprdxFCMtSe/OxxmWtSGdOJkH+fvFv9L0etkM=;
 b=qkQeNIReHw1Fd2uvtQDRtwksAaqX2J9ODVvKXsNVch7GIVVWQVbv/1PSNOEAqQHqNM
 YTSXuw2gEM32IAGu54UBeWFotwZSs3OLPbpxQrA9l/fdtZQNPkA4ekxK4puu72gJ67GI
 3k1ksBg57qT0oRxg+H4zxQKet1Zud7HuSkWwwvtMrrMpr9T34on72FxRGMoSmPa7vd9Y
 MMpIgABHf3Pi7d/raQEA3zmhYDM+LRAn+ktFgnrhOpehEK/Q14MBC4mu2pClGtRwJZCk
 GX85sJnmbWm7sC8IFF6VEXqSR+i/eszSHP82a1DV10OWR6g/9V5MfqG950+uQZ+HFF4u
 kUew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797903481; x=1798508281;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NoNaIsYprdxFCMtSe/OxxmWtSGdOJkH+fvFv9L0etkM=;
 b=L541NAWaClA7pjltR8aDBbHf5W6lgpNlwXOofAiUSglscW9qHXUyotoQkmUzh5jhMc
 q++WgiWbwemu7e3Icp+UGmhV61g2XypCpdBbCipgDXxw8KQWTLox5zry/8dymGXTJUcx
 My86HWXsbtJJZToHtnIT0sGzep7UvMw0RQKu2+eIZFyGUeVuQGQUeMaF0oxSe9Id5NXc
 6jcK67gyp2DyG+HFizpMOO3Oqx99NbIiOSa4zTEmpIXGxSZ01VdTWgGXtIQEXD07trsS
 NXpkkRSjvmxK7B8mh9IoI0boO6rNK/B/oahjiNYQTOLk5bHs5CJZRB3sOdUl7gV63XJT
 zAtA==
X-Gm-Message-State: AB4q+uGDy5A8U83SNZR++MHh04sJ6BLdqrQ5bEE6Wjl2Z+U946uFI70d
 054R3RhNtY3EnaJkpgEPBLfZYl9oJarUhws6ONB1aA2HgXdzzuBPakvsPPDRy1pMklvTcw==
X-Gm-Gg: AZFdTZfMoWNFmO12q9zFkn7bJKch2Y8xm/Rfbyur9DVWM2RvlhggVuYbUMefXdDQQUC
 ML+CT4v0cCgTMQ0jAxCLno8ew9CxjuCvNIUcWUkRnlBZ7nHg8YPeBOdkGr0e9wZj+xbP2l6DjPe
 c6Gsfvrt/+/JZf22GdP+i4UehLOrcW0n+jyg9Egk1D+MfWLCu+M7vdLm7h33SuHpKtpyHCrq27p
 M8I6IHWxUt1uigJaZMla+ZPR6HBp3rRxerBjksVYCdceraflhvfTY1IPnVq3wAhyXBaQk6o/sad
 VQacq5yyXhSl3EfUvowu5DUTkCU57vc1LmnWgL/j9hHx62OtF2ky4+3bqODAC1Yzw27xMqeG7Xm
 hNho0F7L6Nx6BR+1yRmAfdpkeMtTmMAqpj6iQyMTGhjqPSjspu3wZQbxPxtVqg32/txLqwoVujY
 6W6gzGg1NFMRsLZStHC3aO5UOr7o/sc03ws/V5ehN7AgGPBHolNLXuS0Joa4cmZlucfrj1xd1BW
 1ywtMuc4cpf2l6fBtf+vOdvUrdZjpbGMpjWDtgHaiHv3AI87KRPklaXaJ3gNeGLyN5ZoiqjYZxb
 N4GZstYIMewXDTOkIEEdLEiFeIUwImGoHovvM1K+YnjkvA==
X-Received: by 2002:a05:7300:5383:b0:38a:cbdb:36a2 with SMTP id
 5a478bee46e88-38b277cf0c5mr565429eec.24.1797903480464; 
 Mon, 21 Dec 2026 17:38:00 -0800 (PST)
Received: from ksxx.zopyr.us ([23.122.133.223])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm27827418eec.22.2026.12.21.17.37.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 17:38:00 -0800 (PST)
From: Yufei Pan <discodization@gmail.com>
X-Google-Original-From: Yufei Pan <pan@zopyr.us>
To: jaegeuk@kernel.org,
	chao@kernel.org
Date: Mon, 21 Dec 2026 17:37:57 -0800
Message-ID: <20261222013758.1251744-1-pan@zopyr.us>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221173748.1248029.f2fs-symlink@zopyr.us>
References: <20261221173748.1248029.f2fs-symlink@zopyr.us>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfopK-000000003D9-0qzP
Subject: [f2fs-dev] [PATCH] f2fs: don't checkpoint a new symlink without its
 inline target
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

f2fs_symlink() adds the entry and the inode under f2fs_lock_op(), drops
the lock, and only then writes the target with page_symlink() and
flushes it.  A checkpoint in that window (sync(2), syncfs(2), an fsync
that needs one, or the background and GC checkpoints) commits the entry
and the inode without the target.  If the power goes before the next
checkpoint, the symlink is left with i_size 0, or with i_size set and no
data: lstat() works, and readlink() fails with ENOENT from the "broken
symlink" check in f2fs_get_link().  (By the code, an encrypted link
fails with EUCLEAN from fscrypt_get_symlink() instead; only unencrypted
links were run.)  Of two such links kept for the check, a 38-byte target
left with i_size 0 and a 4000-byte one left with i_size 4000, fsck.f2fs
1.16.0 reported nothing for either, and its repair left both
unreadable.  The caller can't avoid it: the window is inside one system
call, which leaves no descriptor to fsync.  Commit d0cae97cb600 ("f2fs:
flush symlink path to avoid broken symlink after POR") made the window
shorter and noted that "there is still a hole to produce broken
symlink".

A target that fits inline needs no data page.  Write it straight into
the inode's inline data, with FI_DATA_EXIST and i_size, before
f2fs_unlock_op(), so that a checkpoint commits the entry and the target
together or neither.  fscrypt_encrypt_symlink() moves under the lock
with it; it is meant to be called inside a transaction and allocates
with GFP_NOFS.  A failure of either still takes the same rollback.

Longer targets, and all targets on a noinline_data mount, still go
through page_symlink() after the lock is dropped and keep the window:
their data block is written by writeback, which may call
f2fs_balance_fs() and so cannot run under f2fs_lock_op().

The helper uses the node cache interface (f2fs_get_inode_cache() and its
companions), which first appears in v7.4-rc1, with
commit 4e80250bcfbc ("f2fs: cache: implement metadata cache") and
commit 493b9dc8b52c ("f2fs: cache: use node cache").  Kernels before 7.4
need the helper written against their own node page interface.

With a reproducer that loops symlink() against syncfs() and stops the
filesystem with F2FS_IOC_SHUTDOWN (F2FS_GOING_DOWN_NOSYNC), 1203 of the
23256 38-byte links found after the cuts had no target before this
patch, and none of 25054 after it.

The problem was found by the power-loss tests of a backup tool, run by
an AI coding assistant.  The assistant was asked to find why those tests
saw links with no target on f2fs, then to reproduce the bug, fix it, test
the fix and report it as Documentation/process/coding-assistants.rst
asks.  The analysis, this patch and its tests were done with Claude Opus
5.5 in Claude Code, and reviewed by the submitter.

Fixes: 57397d86c62d ("f2fs: add inode operations for special inodes")
Cc: <stable@vger.kernel.org> # see patch description, needs adjustments for <= 7.3
Signed-off-by: Yufei Pan <pan@zopyr.us>
---
Notes, not for the changelog:

- Base: the f2fs tree's dev branch at 772e8b2754c2 ("f2fs: fix LFS
  remount failure with ipu_policy=NOCACHE"), the T: entry in
  MAINTAINERS.  The patch also applies as it is to mainline at
  426c963dc351 (7.4-rc7 by its Makefile), and before or after Yifei
  Chu's pending "[PATCH v3] f2fs: log a failed symlink rollback",
  which touches the rollback further down.
- The report, with the reproducer, is the message this one replies to.
- Tested in a 16-vCPU x86_64 KVM guest (Debian 13, f2fs-tools 1.16.0)
  on kernels built from that base with and without this patch, both
  with CONFIG_PROVE_LOCKING and CONFIG_DEBUG_ATOMIC_SLEEP:
  * reproducer, 8 copies for 360 s, images on tmpfs, 38-byte target:
    before, 114125 cuts, 23256 links found after the cuts, 1203 of them
    with no target; after, 103203 cuts, 25054 links found, none with no
    target (an earlier run after the patch: 110867 cuts, none).
  * 4000-byte target, which this patch leaves open, 6 copies for 150 s:
    before, 2009 of 8973 links found had no target; after, 1639 of 7640.
  * symlinks of 1 to 4095 bytes, read back at once and after a remount,
    on default, noinline_data, dirsync, extra_attr with
    flexible_inline_xattr, and fscrypt v2 (AES-256-XTS/CTS)
    filesystems: the same routes and results before and after, and
    "fsck.f2fs --dry-run -f" was clean on each afterwards.
  * lockdep stayed on and reported nothing in any run; no WARN or BUG.
  * no new warnings from a full build, make W=1 fs/f2fs/, or sparse
    (git 56b9aef); checkpatch --strict is clean apart from the sign-off.
- Not done: a power cut on real hardware (every cut here was the
  shutdown ioctl; in November the same loss also showed on 7.0.14 with
  dmsetup suspend --noflush and no shutdown ioctl, not repeated on these
  kernels); xfstests; builds for other architectures, allmodconfig and
  allnoconfig; fault injection on the new error path; a backport to
  kernels before 7.4 (the Cc: stable tag says it needs one); a search of
  lore.kernel.org for earlier reports (its bot check stopped the
  assistant's client; patchwork's f2fs project was searched).

 fs/f2fs/f2fs.h   |  2 ++
 fs/f2fs/inline.c | 28 ++++++++++++++++++++++++++++
 fs/f2fs/namei.c  | 19 +++++++++++++------
 3 files changed, 43 insertions(+), 6 deletions(-)

diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index 8d5ecee0ee86..e3da9a7672d6 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -4872,6 +4872,8 @@ int f2fs_convert_inline_folio(struct dnode_of_data *dn, struct folio *folio);
 int f2fs_convert_inline_inode(struct inode *inode);
 int f2fs_try_convert_inline_dir(struct inode *dir, struct dentry *dentry);
 int f2fs_write_inline_data(struct inode *inode, struct folio *folio);
+int f2fs_write_inline_symlink(struct inode *inode, const char *path,
+			      unsigned int len);
 int f2fs_recover_inline_data(struct inode *inode, struct f2fs_cached_block *entry);
 struct f2fs_dir_entry *f2fs_find_in_inline_dir(struct inode *dir,
 		const struct f2fs_filename *fname, void **dentry_block,
diff --git a/fs/f2fs/inline.c b/fs/f2fs/inline.c
index 2c50a72580af..a18f0eb9686b 100644
--- a/fs/f2fs/inline.c
+++ b/fs/f2fs/inline.c
@@ -308,6 +308,34 @@ int f2fs_write_inline_data(struct inode *inode, struct folio *folio)
 	return 0;
 }
 
+/*
+ * Write the path of a new symlink to its inline data, as page_symlink() would
+ * store it: @len counts a trailing NUL, which is not written.  The caller holds
+ * f2fs_lock_op() from adding the entry on, so that a checkpoint commits the
+ * entry and the path together.  Return -EAGAIN if the path doesn't fit inline.
+ */
+int f2fs_write_inline_symlink(struct inode *inode, const char *path,
+			      unsigned int len)
+{
+	struct f2fs_cached_block *ientry;
+
+	if (!f2fs_has_inline_data(inode) || len - 1 > MAX_INLINE_DATA(inode))
+		return -EAGAIN;
+
+	ientry = f2fs_get_inode_cache(F2FS_I_SB(inode), inode->i_ino);
+	if (IS_ERR(ientry))
+		return PTR_ERR(ientry);
+
+	f2fs_cache_wait_writeback(ientry);
+	memcpy(inline_data_addr(inode, ientry), path, len - 1);
+	f2fs_mark_cache_dirty(ientry);
+	f2fs_put_cache(ientry, true);
+
+	set_inode_flag(inode, FI_DATA_EXIST);
+	f2fs_i_size_write(inode, len - 1);
+	return 0;
+}
+
 int f2fs_recover_inline_data(struct inode *inode, struct f2fs_cached_block *entry)
 {
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
index aaf5d988e08d..e9c7606f0bee 100644
--- a/fs/f2fs/namei.c
+++ b/fs/f2fs/namei.c
@@ -705,15 +705,22 @@ static int f2fs_symlink(const struct mnt_idmap *idmap, struct inode *dir,
 	err = f2fs_add_link(dentry, inode);
 	if (err)
 		goto free_inode;
-	f2fs_unlock_op(sbi, &lc);
-	f2fs_alloc_nid_done(sbi, inode->i_ino);
 
-	/* Write the symlink path to the new inode. */
+	/*
+	 * Write the symlink path to the new inode.  A path that fits inline is
+	 * written before f2fs_unlock_op(), so that no checkpoint can commit the
+	 * new entry without it: after a power cut, such an entry would remain
+	 * as a symlink that can't be read.
+	 */
 	err = fscrypt_encrypt_symlink(inode, symname, len, &disk_link);
-	if (err)
-		goto unlink_free_inode;
+	if (!err)
+		err = f2fs_write_inline_symlink(inode, disk_link.name,
+						disk_link.len);
+	f2fs_unlock_op(sbi, &lc);
+	f2fs_alloc_nid_done(sbi, inode->i_ino);
 
-	err = page_symlink(inode, disk_link.name, disk_link.len);
+	if (err == -EAGAIN)
+		err = page_symlink(inode, disk_link.name, disk_link.len);
 	if (err)
 		goto unlink_free_inode;
 

base-commit: 772e8b2754c2db930cf4036e049096ccd3928378
-- 
2.47.3



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
