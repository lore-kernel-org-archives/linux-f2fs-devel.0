Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D7F606A324
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=VoYXcwcd;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fs03M6Xk;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=D1IBkIM0;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gEdadAtF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4BOLxejQQJ0o5Lu09muPeaTUzS66hCJIf8vvEJb/SFU=; b=VoYXcwcd+v0UU25wP11Z9TJSRR
	o9UXa7QMUe2K2IUdKaRZ8InXa1A8xGOSNKuE2jXnnMJFKoBF/weRgVrb4xnQHzfQ/iJ5LoVOpqjFo
	OBa8eE3k+7mR0b9F7vKx+u2UMI6pYv4FeVyxyuak2cCVhtXCtfpGkpCr8rafvF0Oyaz0=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdNFs-000000005Ru-2tb8;
	Tue, 15 Dec 2026 07:47:24 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xdNFq-000000005Rm-3Mdf
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 07:47:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=u6lYjvOpUlbf5jhne8+EwjUGkkdX+cjOQI7Wzf+Hs04=; b=fs03M6XkEkJ19PxmN3CpBl4VE/
 rHmYUjlMKC0fo7w5PfsuQVf1jHgGAN/kFGPKUSWgKgOGIG6ZbODG+UnJ7UOCZMbQfeSfKWk8iQmnE
 DPVR514gsqTfY6mBLtKwu65HfSJD5G286NxehIMey4Enygn3iWDYDn3Hc0d4L45rt/C4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=u6lYjvOpUlbf5jhne8+EwjUGkkdX+cjOQI7Wzf+Hs04=; b=D1IBkIM0AvJi+OoiHLsFpP/FK+
 UWTtA/mMRVfsx4YClbEwMJBTRCEeEOP3lFHmPOCzKZkwekzTns3gBLxQzmHchlCuKIY842NAVHiBI
 QI2UzOS4xk6uq6TT6lDwRIHGMTutT2H/494KN8yV5+g9+K0wIzR9vw11K2rV5jYC6dkI=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdNFp-0000000071z-0fME
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 07:47:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 802406014B
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 07:47:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 071621F00936;
 Tue, 15 Dec 2026 07:47:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797320835;
 bh=u6lYjvOpUlbf5jhne8+EwjUGkkdX+cjOQI7Wzf+Hs04=;
 h=From:To:Cc:Subject:Date;
 b=gEdadAtFsBxrMwkXYTjEe6o/d7W/8JRCWPfNsBGTga5DWSJfKhRXh+mwiQUYEDKlx
 I33li7lzFhaceu97yQuJd/zYpOLOHe/u1NH/RBrjceQgOQme0F5nmi0QRKKJoOX0Kb
 0c4ipw3jdKzUBHm1pshJ/vYddPLaycU9JK3pncdLVVupD7xpxRyw9Ks9bUDutNTGq1
 /U9Vto1lc6skpz8ALu4oLaBtsrZMAZopN9sNlYT3EdlyWWVvCjDDEhxr+6w7xtLqCJ
 bPGvzC5wQmaHV1wHzdWfBYqTYNbBetdvKllX7YVzOhUelYiLd/MOYho+bSaM3Bu5YC
 XEpSX9sb26xwA==
To: jaegeuk@kernel.org
Date: Tue, 15 Dec 2026 15:47:04 +0800
Message-ID: <20261215074704.252194-1-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdNFp-0000000071z-0fME
Subject: [f2fs-dev] [PATCH] f2fs: fix to check curseg w/ sentry_lock in
 do_garbage_collect()
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Chao Yu via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Chao Yu <chao@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

BG GC hit the f2fs_bug_on() in do_garbage_collect() during a
consistency test w/ atomic write workload and fault injection:

 F2FS-fs (vdd): do_garbage_collect: segment 236 is used by log
 kernel BUG at fs/f2fs/gc.c:1974!
 RIP: 0010:do_garbage_collect+0x431e/0x4bc0
 Call Trace:
  f2fs_gc+0xa00/0x28f0
  gc_thread_func+0x199e/0x2a50
  kthread+0x363/0x460

__get_victim() selects the victim w/ sentry_lock held, and
f2fs_get_victim() skips sections used by curseg. However,
do_garbage_collect() checks is_cursec() after sentry_lock is released,
w/o any lock, while f2fs_do_replace_block() w/ recover_curseg = true
switches a curseg to the segment of new_blkaddr, updates its summary
entry, then switches the curseg back, all w/ sentry_lock held. So GC
may see the transient curseg, and trigger the f2fs_bug_on():

f2fs_gc (BG)                      atomic commit
- f2fs_gc
 - __get_victim     (sentry_lock)
 : segno is not used by curseg
                    (unlock)
                                  - f2fs_commit_atomic_write
                                   - __f2fs_commit_atomic_write
                                    - __replace_atomic_write_block
                                     - f2fs_replace_block
                                      - f2fs_do_replace_block
                                                   (sentry_lock)
                                       - change_curseg
                                       : curseg -> segno
 - do_garbage_collect
  - is_cursec(segno)  (no lock)
  : true, f2fs_bug_on()
                                       - change_curseg
                                       : curseg -> old segno
                                                   (unlock)

The same can happen w/ atomic write revoke, and w/
__exchange_data_block() (move_range, collapse/insert range).

Since all curseg switches are done w/ sentry_lock held for write, let's
check is_cursec() w/ sentry_lock held for read in do_garbage_collect(),
so GC won't see the transient curseg. The summary entry is not locked
at this point, and check_valid_map() takes sentry_lock in the same
loop, so it won't introduce a new lock dependency.

Cc: stable@vger.kernel.org
Fixes: d625a2b08c08 ("f2fs: fix to avoid migrating empty section")
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/gc.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/gc.c b/fs/f2fs/gc.c
index b18836661596..a3e1b4146cce 100644
--- a/fs/f2fs/gc.c
+++ b/fs/f2fs/gc.c
@@ -1951,6 +1951,7 @@ static int do_garbage_collect(struct f2fs_sb_info *sbi,
 	while (segno < end_segno) {
 		unsigned int cur_segno;
 		unsigned int block_end_segno;
+		bool is_log;
 
 		/* find segment summary of victim */
 		struct f2fs_cached_block *sum_entry =
@@ -1968,7 +1969,16 @@ static int do_garbage_collect(struct f2fs_sb_info *sbi,
 		if (unlikely(freezing(current)))
 			goto next_block;
 
-		if (is_cursec(sbi, GET_SEC_FROM_SEG(sbi, segno))) {
+		/*
+		 * f2fs_do_replace_block() may switch a curseg to this segment
+		 * and back under sentry_lock, so check curseg w/ it held to
+		 * avoid seeing the transient state.
+		 */
+		down_read(&SIT_I(sbi)->sentry_lock);
+		is_log = is_cursec(sbi, GET_SEC_FROM_SEG(sbi, segno));
+		up_read(&SIT_I(sbi)->sentry_lock);
+
+		if (is_log) {
 			f2fs_err(sbi, "%s: segment %u is used by log",
 							__func__, segno);
 			f2fs_bug_on(sbi, 1);
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
