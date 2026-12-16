Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89552606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DWEPZJrs;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=LArib7+f;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WKeCcGmv;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXvj21eP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-Id:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=HPWACKLJdRSP3pywJ9XSBSJWC4Xr/GhNLffCsSFb1MQ=; b=DWEPZJrsV7jaXWXWMrU5tKtELM
	yzNWzOInZz5XrKLJD48Two3JvipLm/F37+8snGAUzupuZoiBnfqcHV+NLBIx0J4D8wjrsTLODPVfJ
	eTf9Nf6RZWJsBpvTV1YnQgUFP9rL/AaG901Vx6LrHAmxn7ObxxVgs3x9OJvFOCh21mTI=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdk9B-000000001qo-0uoz;
	Wed, 16 Dec 2026 08:14:01 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <fanjingbo1@gmail.com>) id 1xdk99-000000001qh-39XF
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 08:13:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-Id:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7MmzZdEqSWKPPCYC9W/kXoOZhGq+wUeOnEHFpAwd678=; b=LArib7+fEhTghTErQtRgiYR+Jp
 ZbfLM8smZtn0aWI/RQBf+hc916D0kUP4Zny785PdyhfvGv3fffpnDBIJngsZ92Q65DDquadwDlCC+
 t4Qk61+aysULSOdCzDhxIKJShI/X5ChD8pqPyknzjhi2C1HBUW5l4UgUlCKHf/HpLRec=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7MmzZdEqSWKPPCYC9W/kXoOZhGq+wUeOnEHFpAwd678=; b=WKeCcGmvdyU97zaI0IArmjaQeI
 B/azMFvgNp5/hAJrPaNo42imqUYxT8EnACUiNWhXKuGZoEngdOQLc2/LdCy+artdKyeaynYdvHGg+
 p32XvuOg3ZV8KhBlGy8CL0rsb9PBL40g5in3sFsg6GJpIPGSbj4TVZaEqZqanJ+wd9A0=;
Received: from mail-lf1-f53.google.com ([209.85.167.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdk97-0000000050B-0tMu
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 08:13:59 +0000
Received: by mail-lf1-f53.google.com with SMTP id
 2adb3069b0e04-5c3a2d841cdso1497351e87.2
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 16 Dec 2026 00:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797408830; x=1798013630; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=7MmzZdEqSWKPPCYC9W/kXoOZhGq+wUeOnEHFpAwd678=;
 b=vXvj21ePL/pvj+Hlo3SZ6S3xDhje5ppR3ej/UuOFyFrR4cxOidizzDTWQD5wKIAMwh
 1f7adGu7mhxJRY1RNOG9zi3mf3ltRBD4ZhKRTBvdUhnEs1qYLycpplw98B1VNV08CqNg
 JVx80myYFrcoI4yk2Hknp7JkhDpyogaw00XPwX5pCW2iRc92kX+KgBVBgsNdHvb6zZS4
 Pzn6qnNuPi1DGUwRUbSOQ3T+LKbpuVBJq8eEUcLj9YRdmfCeLj+4K+IKTo+fTmK/UB2B
 oZY7Qqf4GrkCQvsdhDIxf0o2lYrQyevXKNTtv8MiMPSZqZaZ7rrZwny4ehQHSTbQt+zQ
 7ZpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797408830; x=1798013630;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7MmzZdEqSWKPPCYC9W/kXoOZhGq+wUeOnEHFpAwd678=;
 b=K9ZVVOi39JUmreyo3wGYINbBIF2mf6pLziW47wrEH3IqjyiL3bqSB0uYTBCaYl2OQr
 4HWvPs9HgMP2VGmo8F+XEnco8Ag4ANFv5JE0sDEQngumZ7VueVW/ON9/ApcsGVcCbGiT
 ysWtHEwYaeCOJJhyQr6eNOoLOfBOrArFNMjT22iIAQlpslUZzoCy95l9TvIvfA5w5Zvi
 sfukM8z55VHSa2TaILiyEUvcTEbHQaZ4MfXTBoddYoJ4e31hrGBoJ8wJQRdlAcpD1hh2
 o2KPvkqYg2ZEJNxX1l0l5F+7sA+uUvJhNKRZo+mScZdbevuos5L3ZgLigRWun5Sn7+d7
 D/mg==
X-Forwarded-Encrypted: i=1;
 AL+hErENbW6rgjjY2jAL/pAn+BFld+SB7FmBGbCn1vkd/khujrinKFJhtF2pXWs6kiEaKReF1D3B6JUZ+B15YYowGZ4z@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEvGs1V4PRwA5AVGHq5I1cjNq6qxo8MCpzDbMzEvh4xGU9cVIkJ
 WXg8JKKzZGIXdBom9xY1LnH2GAU5UnhZK5KS7l7wIpsGTci7yzWpDvl3
X-Gm-Gg: AZFdTZfsF1/wDs8BtjwstHq6J2fZSf8uHm+bg39b0dR2oszMkygEkIDgbmEAe7jSbp+
 Ub2egDpKDKA0hRxG5PRpCT6rDAiKhuvz1ohv1BeLShOOo8nYBU9X+hMK3toVK0kVhyVZkDUpoxn
 YmV1xlHB7BFNxokpm5CNi6ycn3zdgRnAmRxeDd87IdH5DoufNgvq9ehCGvNcEC403OMLS23M9ey
 Sv/Pq0HQzN+6/cDmY1T/NB6ZTFaBxqM/43rqACj3LLRML/8FwgGKrjV4pTw2OcbmBRmlpok+jB8
 SWLQF4863kHQeIGdyXtoghVWGJDxYW2ggKjiYRyQHhR9oxrZoetA4ZY1rQuYaxaOp8Jf5b20LOb
 OTzm5EH/17TA6/os8byom2q5wmwkCZiCq2VJ86Bo6fPeSEzb0Dk9Msjf4G7bAdSh1G33eRaU7mS
 aWiaRxidHX/DN9ixsj7hB419HAbo1tbUiSq0vIkhHIl8R0q4GyYbv6nAdom6GqkwFBTS0N2hSqq
 9qLRcYDTjBOR7FMycx3SaTVGaMtEpwWYuEl4zpBREYrUr1vsf9dr2YLad/aoXwq0hjz4JvrVLXW
 JO2IOy5l8T7l5wmSuPH0t3Jo9jlHFZitjaAUZ/mWUTbrUQvA/lSXXA3Qx3+8iFcBo4y+STaL/Yb
 iCVD6GSJo1nKMJJwK70qThgrMT4mO
X-Received: by 2002:a05:6512:684:b0:5c3:b24a:1e34 with SMTP id
 2adb3069b0e04-5c54bee48cemr511527e87.35.1797408830184; 
 Wed, 16 Dec 2026 00:13:50 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net.
 [66.253.46.181]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c5403f2580sm1067638e87.25.2026.12.16.00.13.46
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 00:13:49 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Date: Wed, 16 Dec 2026 16:13:36 +0800
Message-Id: <20261216081336.21537-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xdk97-0000000050B-0tMu
Subject: [f2fs-dev] [PATCH] f2fs: wait for node writeback completion under
 FSYNC_MODE_STRICT
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: stable@kernel.org, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 278799151646 ("f2fs: fix to force keeping write barrier for strict
fsync mode") and commit a9a497935abc ("f2fs: fix to use atomic write for
strict fsync on the inode update path") overwrite the local `atomic`
parameter to `true` inside f2fs_do_sync_file() so that
f2fs_fsync_node_caches() submits the last dnode bio with
REQ_PREFLUSH | REQ_FUA.

However, mutating `atomic` for regular fsync()/fdatasync() calls also
causes f2fs_do_sync_file() to skip two required steps later in the same
function:

1. `if (!atomic)` skips f2fs_wait_on_node_caches_writeback(sbi, seq_id).
   Because f2fs_fsync_node_caches() submits the node bio asynchronously,
   fsync()/fdatasync() returns 0 to userspace before the
   REQ_PREFLUSH | REQ_FUA node bio (or its emulated PREFLUSH -> WRITE ->
   POSTFLUSH sequence on devices without native FUA such as virtio-blk)
   completes on media. A sudden power loss right after fsync() returns 0
   silently loses the acknowledged append, and any -EIO writeback error
   surfaced upon bio completion via f2fs_cp_error() in
   f2fs_wait_on_node_caches_writeback() is never reported.

2. At `flush_out:`, `if (!atomic && ...)` skips f2fs_issue_flush() even
   when last_fsync_dnode() returned NULL (seq_id unchanged, e.g.
   background writeback already flushed the dirty node page without
   REQ_FUA, including on a `goto sync_nodes;` retry pass after
   f2fs_need_inode_block_update()).

This can be reproduced on QEMU microvm with an asynchronous throttled
virtio-blk device (`cache=none,aio=threads,throttling.iops-write=5`)
mounted with `-o fsync_mode=strict`:
- Before this patch (with a9a497935abc): fsync() after a 16 KiB append
  returns 0 in ~200 ms (data writeback only, 0 ms wait for the node bio).
  An immediate hard power-cut (SIGKILL) right after fsync() returns 0
  leaves the file at 64 bytes instead of 16448 bytes after remount.
- After this patch: fsync() blocks ~400 ms until the node bio completes,
  and an immediate hard power-cut preserves all 16448 bytes while keeping
  strict OPU write-barrier ordering intact.

Keep `atomic` untouched for regular fsync()/fdatasync() and pass a
separate `bool atomic_node = atomic` to f2fs_fsync_node_caches(), so
f2fs_wait_on_node_caches_writeback() always executes. Track
`fua_submitted = atomic_node && seq_id != prev_seq_id` per `sync_nodes:`
pass so `flush_out:` elides f2fs_issue_flush() only when the final pass
actually submitted a REQ_PREFLUSH | REQ_FUA node bio.

Fixes: 278799151646 ("f2fs: fix to force keeping write barrier for strict fsync mode")
Fixes: a9a497935abc ("f2fs: fix to use atomic write for strict fsync on the inode update path")
Cc: stable@kernel.org
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
Notes for maintainers / stable backports (not part of commit message):

- Base tree: jaegeuk/f2fs.git `dev` (0d74b4b56758, 2026-12-16).
- Empirical testbed: QEMU latency & SIGKILL verification ran on Linux
  6.12.122 with a9a497935abc and 4c9dc6e8b04f applied; the identical
  control flow in f2fs_do_sync_file() was verified against
  jaegeuk/f2fs.git `dev` (0d74b4b56758).
- Stable 6.12.y note: backporting a9a497935abc together with this fix
  also requires commit 4c9dc6e8b04f ("f2fs: wait for node writeback on
  the first fsync after a checkpoint", changing `sbi->fsync_seg_id++` to
  `++sbi->fsync_seg_id`) so the very first strict fsync after a
  checkpoint receives a non-zero `seq_id` and is waited on.

 fs/f2fs/file.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 6993c30..e3901f3 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -408,7 +408,10 @@ static int f2fs_do_sync_file(struct file *file, loff_t start, loff_t end,
 	int ret = 0;
 	enum cp_reason_type cp_reason = 0;
 	unsigned int seq_id = 0;
+	unsigned int prev_seq_id;
 	bool has_append;
+	bool atomic_node = atomic;
+	bool fua_submitted = false;
 
 	if (unlikely(f2fs_readonly(inode->i_sb)))
 		return 0;
@@ -442,7 +445,7 @@ static int f2fs_do_sync_file(struct file *file, loff_t start, loff_t end,
 	 */
 	if (!atomic && has_append &&
 	    F2FS_OPTION(sbi).fsync_mode == FSYNC_MODE_STRICT)
-		atomic = true;
+		atomic_node = true;
 
 	/* if the inode is dirty, let's recover all the time */
 	if (!f2fs_skip_inode_update(inode, datasync)) {
@@ -489,11 +492,13 @@ go_write:
 		goto out;
 	}
 sync_nodes:
+	prev_seq_id = seq_id;
 	atomic_inc(&sbi->wb_sync_req[NODE]);
-	ret = f2fs_fsync_node_caches(sbi, inode, atomic, &seq_id);
+	ret = f2fs_fsync_node_caches(sbi, inode, atomic_node, &seq_id);
 	atomic_dec(&sbi->wb_sync_req[NODE]);
 	if (ret)
 		goto out;
+	fua_submitted = atomic_node && seq_id != prev_seq_id;
 
 	/* if cp_error was enabled, we should avoid infinite loop */
 	if (unlikely(f2fs_cp_error(sbi))) {
@@ -533,7 +538,8 @@ sync_nodes:
 	f2fs_remove_ino_entry(sbi, ino, APPEND_INO);
 	clear_inode_flag(inode, FI_APPEND_WRITE);
 flush_out:
-	if (!atomic && F2FS_OPTION(sbi).fsync_mode != FSYNC_MODE_NOBARRIER)
+	if (!atomic && !fua_submitted &&
+	    F2FS_OPTION(sbi).fsync_mode != FSYNC_MODE_NOBARRIER)
 		ret = f2fs_issue_flush(sbi, inode->i_ino);
 	if (!ret) {
 		f2fs_remove_ino_entry(sbi, ino, UPDATE_INO);
-- 
2.40.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
