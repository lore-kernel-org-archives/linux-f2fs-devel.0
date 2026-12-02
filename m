Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3180606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MFWPUU1J;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=G8Wsu39z;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YoPT1Ft4;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aSGIJuLK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:MIME-Version:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=thUB3tdBPDKEbJAycUDYE36A+WpqB801YuHQAEI6H7E=; b=MFWPUU1J+7GG9VNS4KpejOAU3F
	W06peFhQAdMvom1BW4eJeEonUSXpMbmlp+PWcQVLN57L1e2y7FddXrox8WzbSZwWeyUOG2nbHA8Hd
	xwfUum6k15egQ2ynIVdt65/77s6OkSw8+ecrNmzcBlBXoWTi59tXt81a+dhW8yJHGRus=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xYl81-0000000068K-0cii;
	Wed, 02 Dec 2026 14:16:13 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <m9.akhlaghpoor@gmail.com>) id 1xYl7z-0000000068E-0Jwg
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 14:16:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:Subject:Message-ID:Date:
 MIME-Version:From:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ueA7AoLedaIWAjAg18HM9vw3vfye/YziRnFmX4T7dx4=; b=G8Wsu39zkQ5p0RGtnnPms4nqOT
 eOsEnE8Gg7nlZ4NOcQwDJad8pKkb3ykWeQRUY8UcD1wplfh9ZlyjVwYYPfehXpP3s0mTUK5Qi2UUw
 sLEymkiAz9L+3vV+lGrUT3VVFKF0lOjBsyS/BsMQkEPKS3hdmwDk0JsWXDihaePlXpNg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:Subject:Message-ID:Date:MIME-Version:From:Sender:
 Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
 :Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ueA7AoLedaIWAjAg18HM9vw3vfye/YziRnFmX4T7dx4=; b=YoPT1Ft4m5ZhkLN9iVNpCwGzPZ
 l0dCaHPJgfijMiVEeR4L4wYV1eACl0VEXGq0ymegaD0grVylWH/itPDQdctyQ6paSxfQJeIbHFvIn
 jE4VWbVU8YLYpeNr7k1s1zu4c5OzytgpjvWAaUp5vv/Pm4vRxOHIcCPaO1mbCIXVElq8=;
Received: from mail-ed1-f52.google.com ([209.85.208.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYl7w-000000000K3-1tgT
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 14:16:11 +0000
Received: by mail-ed1-f52.google.com with SMTP id
 4fb4d7f45d1cf-6b86fcbd647so19763910a12.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 06:16:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796220962; cv=none;
 d=google.com; s=arc-20260327;
 b=Gm1RQd2QcU0LfDXeBA66iBIZfZKOmwIfikNTewxkyS/MTZJ0n9r+BPIDOUxuLk35cB
 M9MTM7e299/Lo26ShjiVgsHooQ2OhOqZ42Obyq+KvUpuERbg4YZOOMmmSOZwjn79OOZf
 LYYg/sBk9UG1HmZdCrrn6JgIozyt1SE4pPnmm3zZMR6daSfzH6Dje0tc52Ls7fVeISjo
 VdxjfApFK+dSuo1mY00geq8D0GhhwIX0F0qb53ILCpAl+DGeTgr+QeJnQPnxvAGQ3FTn
 5Ymrt9zoYFgAkLEEa0GVqqqGm4YUCy8bubvY9GPcAd4N07CU6aYeFm4/1Q/QJ6q9P45t
 fsQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=ueA7AoLedaIWAjAg18HM9vw3vfye/YziRnFmX4T7dx4=;
 fh=Niin9j0E8Ll3UdqP2bvvWkPTrY5N0ubFRP8/l3a1kXA=;
 b=HCwslDAGvNloAZJlBql3wVeKGN2TBU8eOdw94cQfh6AM4PNisf7aLD6tyGa7YNX4dB
 eq01shPNFG8TJXP/1WmPlasB/nQhRwWirMouM+JIcbg1KfAFpoO/fHKB9ERQFvX2f+Ax
 o/a3F7/9Uer4Ct0a87y4tLu8HEbR+a+WMWlzYmRj7SDmxCysuQ4vDp7FLkTIDv4IDreC
 iv4UAroZdUfuwzC6XyqOS+x/wKtpgsl13KE7s2BdDuplX9vrWT/PPCQQFQI7/WapuXzq
 L3ogpyOscaoT0INrNj8JDt1YW1XkpL6LxLSbrOa2STFbwDKl92eBM4nBzmmfTnqutkIB
 gGpQ==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796220962; x=1796825762; darn=lists.sourceforge.net;
 h=content-type:cc:to:subject:message-id:date:mime-version:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ueA7AoLedaIWAjAg18HM9vw3vfye/YziRnFmX4T7dx4=;
 b=aSGIJuLKfU1qbIb8RsDZKWvvixjEqs+5EdJe9sn+tzBUkDOUHwbhN676uJfEw9DN0C
 fNnIYrEIKIwDnUJqJuwwx/nGsTSz3lCtrhb2+CZ8625dxyloLeQu0JQRoCqGk35IoFT7
 2edt1+57cJ1qnZbPnvp7UlXytpk6nxtNN2HLX7CpPmekjEtZZ998C8ml9CAt5Bbicyyg
 UDzdOt/MkVm83HlD5dAULTytdXZp7Fg3BO51oy4J+Fc5cGipqduI2Ho4xTKdUFs16erq
 NMJDu8GAi1fai2wn7LUZaMxWyFJIxqKTzu9CR82jKQS9SyhNZDS/DvqT8rGePvoVdAPM
 Rdbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796220962; x=1796825762;
 h=content-type:cc:to:subject:message-id:date:mime-version:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ueA7AoLedaIWAjAg18HM9vw3vfye/YziRnFmX4T7dx4=;
 b=kFXRPMlMnhjL197TxTNBR9BAqrELqG5WmzOF7Nx/jTEfT0vFP4cz54BFXI+4RUyat3
 vH5s1f3KQWcAbeK7nmDbmsw1af39BGnOCihDQWEVFvNVQdhyShTzYkGN9lzVj3cYHiYB
 n3qp00Q0MtjSFq2j3X3ibmNu/b9Lu7UJIrZHbechSF2xLfsBtULKCTW7AGHT8MVQ+IR3
 4Q+LXoTfB1Yrl8gd4k8bZDmZhiWr+rqMJIZTWfocyRZvVc5D3cYb0GJ/grZUdDhlCUVb
 BTPpniEF3xFFgSthXBY9RovbFjh3UvtHy0rvszYRO0uSg/dDBNGPDT11qrBeeAiZXeNJ
 6+Tw==
X-Gm-Message-State: APuU4Z/59aujSw3JGoD2Tp+WnOSkOXyUr4TAnpIM2WFerYw4kUoPlTKa
 2OOAlKcRK//TtaQUWxZFw3mxu5nXsKBdNkZgwCaWHwgRkZO/5m8n+WJzP8R9Sagm79LVlkz5ncd
 Yz5Frp7UyAjrwsT7J2iWQG4Byv7EjrtVSkUpa
X-Gm-Gg: AZFdTZcGlY0auYAE25rGqmfr9AWSWFs/PqQQ77xGX+Kro85ey+FsxCdL8jcLvmyQQG8
 uiJGQVZnNTSHFOBfRglXqYR2aDRK0ywNUxPb73N0l7fgdgiyKsv67VffJFv+ydIdsdQHsx5BsgP
 nyQEtW9dCR+nOvMoZPTfnC72xl15LglyW2JC0hTUBF2IcxsJm9ellwmIhVDJbzRYrnELWweW95s
 LKBpvSlChrKFWhpwfYLUf7en1XAum7sN9wi7pMAjLgunldr0gTu9CbUQ/hi5olCT818m7my/bb0
 8b1dWd+gyRlF+KF4HyQ7f8CTyYrVudfedMyT6h3P88YAFsN2T3SHJhnwHrvGTcyYEeU15sUlafc
 Q5CtIKczopSfmAfGEDtYCiS37OOghkr4u2WsSlL3e1bQ2ska92QoUjUiNq/9tvmwA/+xXTElWrg
 6QI6Y=
X-Received: by 2002:a05:6402:a541:10b0:6b4:8b1e:2866 with SMTP id
 4fb4d7f45d1cf-6ba1fc1e505mr23328399a12.16.1796220961593; Wed, 02 Dec 2026
 06:16:01 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Wed, 2 Dec 2026 06:16:01 -0800
From: m9.akhlaghpoor@gmail.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 2 Dec 2026 06:16:00 -0800
X-Gm-Features: Aa3M54qpXuO8PJm4z1DlCTIRttiFXHJXXLYy2e1Tumy9u70jEEkdV5nqc6tQUs8
Message-ID: <CAFWAxQ-cz1AFdfV1bHYUjfHYZAT=21HrQRkep019qaXsNWiDCQ@mail.gmail.com>
To: jaegeuk@kernel.org, chao@kernel.org
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYl7w-000000000K3-1tgT
Subject: [f2fs-dev] [PATCH] f2fs: fix dirty quota page accounting during
 quota transitions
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

F2FS_DIRTY_QDATA relies on S_NOQUOTA to decide whether a dirty page
should be counted. The problem is that this flag can change while a page
is still dirty.

During quota activation, a page can become dirty before S_NOQUOTA is
set and then be cleaned after it changes. We end up decrementing
F2FS_DIRTY_QDATA without a matching increment, which can leave the
counter negative and trigger a BUG in f2fs_put_super().

Fix this by tracking how many dirty quota pages each inode has
contributed to the counter. Updates are serialized with a per-inode
lock, and the count is reconciled when the quota state changes.
The exceptional quota-off paths are handled as well.

I tested this with the syzbot reproducer on a kernel built with LOCKDEP.
The run completed 206 F2FS mounts, exercised the quota-on path 205
times, and reached f2fs_put_super() 206 times without any observed
kernel warnings or BUGs.

Fixes: 2c8a4a282334 ("f2fs: expose quota information in debugfs")
Reported-by: syzbot+467d56faa7809a907f05@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=467d56faa7809a907f05
Signed-off-by: Amirhossein Akhlaghpour <m9.akhlaghpoor@gmail.com>
---

diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index 6941891..3cb995e 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -959,6 +959,9 @@ struct f2fs_inode_info {
 	unsigned int ioprio_hint;	/* hint for IO priority */
 	struct f2fs_rwsem i_sem;	/* protect fi info */
 	atomic_t dirty_pages;		/* # of dirty pages */
+	spinlock_t qdata_lock;		/* protects quota data accounting */
+	int qdata_pages;		/* pages reflected in DIRTY_QDATA */
+	bool qdata_transition;	/* quota state is changing */
 	f2fs_hash_t chash;		/* hash value of given file name */
 	unsigned int clevel;		/* maximum level of given file name */
 	struct task_struct *task;	/* lookup and create consistency */
@@ -2866,13 +2869,48 @@ static inline void inc_cache_count(struct
f2fs_sb_info *sbi, int count_type)
 		set_sbi_flag(sbi, SBI_IS_DIRTY);
 }

+
+static inline void f2fs_reconcile_qdata_pages(struct inode *inode)
+{
+	struct f2fs_inode_info *fi = F2FS_I(inode);
+	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
+	int desired = (fi->qdata_transition || IS_NOQUOTA(inode)) ?
+			atomic_read(&fi->dirty_pages) : 0;
+	int delta = desired - fi->qdata_pages;
+
+	/* Caller holds fi->qdata_lock. */
+	if (!delta)
+		return;
+
+	atomic_add(delta, &sbi->nr_caches[F2FS_DIRTY_QDATA]);
+	fi->qdata_pages = desired;
+
+	if (delta > 0)
+		set_sbi_flag(sbi, SBI_IS_DIRTY);
+}
+
+static inline void f2fs_set_qdata_transition(struct inode *inode,
+					      bool enabled)
+{
+	struct f2fs_inode_info *fi = F2FS_I(inode);
+
+	spin_lock(&fi->qdata_lock);
+	fi->qdata_transition = enabled;
+	f2fs_reconcile_qdata_pages(inode);
+	spin_unlock(&fi->qdata_lock);
+}
+
 static inline void inode_inc_dirty_pages(struct inode *inode)
 {
-	atomic_inc(&F2FS_I(inode)->dirty_pages);
-	inc_cache_count(F2FS_I_SB(inode), S_ISDIR(inode->i_mode) ?
-				F2FS_DIRTY_DENTS : F2FS_DIRTY_DATA);
-	if (IS_NOQUOTA(inode))
-		inc_cache_count(F2FS_I_SB(inode), F2FS_DIRTY_QDATA);
+	struct f2fs_inode_info *fi = F2FS_I(inode);
+	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
+
+	spin_lock(&fi->qdata_lock);
+	atomic_inc(&fi->dirty_pages);
+	inc_cache_count(sbi, S_ISDIR(inode->i_mode) ?
+			F2FS_DIRTY_DENTS : F2FS_DIRTY_DATA);
+	f2fs_reconcile_qdata_pages(inode);
+	spin_unlock(&fi->qdata_lock);
 }

 static inline void dec_cache_count(struct f2fs_sb_info *sbi, int count_type)
@@ -2882,15 +2920,19 @@ static inline void dec_cache_count(struct
f2fs_sb_info *sbi, int count_type)

 static inline void inode_dec_dirty_pages(struct inode *inode)
 {
+	struct f2fs_inode_info *fi = F2FS_I(inode);
+	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
+
 	if (!S_ISDIR(inode->i_mode) && !S_ISREG(inode->i_mode) &&
-			!S_ISLNK(inode->i_mode))
+	    !S_ISLNK(inode->i_mode))
 		return;

-	atomic_dec(&F2FS_I(inode)->dirty_pages);
-	dec_cache_count(F2FS_I_SB(inode), S_ISDIR(inode->i_mode) ?
-				F2FS_DIRTY_DENTS : F2FS_DIRTY_DATA);
-	if (IS_NOQUOTA(inode))
-		dec_cache_count(F2FS_I_SB(inode), F2FS_DIRTY_QDATA);
+	spin_lock(&fi->qdata_lock);
+	atomic_dec(&fi->dirty_pages);
+	dec_cache_count(sbi, S_ISDIR(inode->i_mode) ?
+			F2FS_DIRTY_DENTS : F2FS_DIRTY_DATA);
+	f2fs_reconcile_qdata_pages(inode);
+	spin_unlock(&fi->qdata_lock);
 }

 static inline void inc_atomic_write_cnt(struct inode *inode)
diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index 1071059..8c4d17f 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -1853,6 +1853,9 @@ static struct inode *f2fs_alloc_inode(struct
super_block *sb)

 	/* Initialize f2fs-specific inode info */
 	atomic_set(&fi->dirty_pages, 0);
+	spin_lock_init(&fi->qdata_lock);
+	fi->qdata_pages = 0;
+	fi->qdata_transition = false;
 	atomic_set(&fi->i_compr_blocks, 0);
 	atomic_set(&fi->open_count, 0);
 	atomic_set(&fi->writeback, 0);
@@ -3359,6 +3362,21 @@ static int f2fs_quota_convert_inline(struct inode *inode)
 	return err;
 }

+static int f2fs_dquot_quota_off(struct super_block *sb, int type)
+{
+	struct inode *inode = sb_dqopt(sb)->files[type];
+	int err;
+
+	if (!inode || !igrab(inode))
+		return dquot_quota_off(sb, type);
+
+	f2fs_set_qdata_transition(inode, true);
+	err = dquot_quota_off(sb, type);
+	f2fs_set_qdata_transition(inode, false);
+	iput(inode);
+	return err;
+}
+
 static int f2fs_quota_on_mount(struct f2fs_sb_info *sbi, int type)
 {
 	int err;
@@ -3375,7 +3393,7 @@ static int f2fs_quota_on_mount(struct
f2fs_sb_info *sbi, int type)

 	err = f2fs_quota_convert_inline(sb_dqopt(sbi->sb)->files[type]);
 	if (err)
-		dquot_quota_off(sbi->sb, type);
+		f2fs_dquot_quota_off(sbi->sb, type);
 	return err;
 }

@@ -3422,7 +3440,10 @@ static int f2fs_quota_enable(struct super_block
*sb, int type, int format_id,

 	/* Don't account quota for quota files to avoid recursion */
 	inode_lock(qf_inode);
+	f2fs_set_qdata_transition(qf_inode, true);
 	qf_inode->i_flags |= S_NOQUOTA;
+	f2fs_set_qdata_transition(qf_inode, false);
+

 	if ((F2FS_I(qf_inode)->i_flags & qf_flag) != qf_flag) {
 		F2FS_I(qf_inode)->i_flags |= qf_flag;
@@ -3463,7 +3484,7 @@ static int f2fs_enable_quotas(struct super_block *sb)
 				f2fs_err(sbi, "Failed to enable quota tracking (type=%d, err=%d).
Please run fsck to fix.",
 					 type, err);
 				for (type--; type >= 0; type--)
-					dquot_quota_off(sb, type);
+					f2fs_dquot_quota_off(sb, type);
 				set_sbi_flag(sbi, SBI_QUOTA_NEED_REPAIR);
 				return err;
 			}
@@ -3593,7 +3614,9 @@ static int f2fs_quota_on(struct super_block *sb,
int type, int format_id,
 	if (err)
 		goto out;

+	f2fs_set_qdata_transition(inode, true);
 	err = dquot_quota_on(sb, type, format_id, path);
+	f2fs_set_qdata_transition(inode, false);
 	if (err)
 		goto out;

@@ -3613,13 +3636,15 @@ static int __f2fs_quota_off(struct super_block
*sb, int type)
 	int err;

 	if (!inode || !igrab(inode))
-		return dquot_quota_off(sb, type);
+		return f2fs_dquot_quota_off(sb, type);

 	err = f2fs_do_quota_sync(sb, type);
 	if (err)
 		goto out_put;

+	f2fs_set_qdata_transition(inode, true);
 	err = dquot_quota_off(sb, type);
+	f2fs_set_qdata_transition(inode, false);
 	if (err || f2fs_sb_has_quota_ino(F2FS_SB(sb)))
 		goto out_put;

@@ -3663,7 +3688,7 @@ void f2fs_quota_off_umount(struct super_block *sb)
 	for (type = 0; type < MAXQUOTAS; type++) {
 		err = __f2fs_quota_off(sb, type);
 		if (err) {
-			int ret = dquot_quota_off(sb, type);
+			int ret = f2fs_dquot_quota_off(sb, type);

 			f2fs_err(F2FS_SB(sb), "Fail to turn off disk quota (type: %d, err:
%d, ret:%d), Please run fsck to fix it.",
 				 type, err, ret);


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
