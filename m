Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0682606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 24 Dec 2026 10:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=J3EP+CP6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RBhZQMba;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Qiyjq8oK;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDrfGcEP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Message-Id:
	MIME-Version:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z7RWpnN7ewOULbvnQrBvNVxZ5zMlAudIIU0j4MJ0f+s=; b=J3EP+CP6GpaGum296BVo/q95Gg
	FA+M6RAc4jRLXwcSFWOs6E8RSHZTZUvYNMCuRzvrKebtUKmhbcHbUVwWRronwb0tS4WFe4XysMsxF
	2oiAhV95F8XhjaaUAsFqx7sSJKEUUk8eVxn9vK+HHvK3BIfQzRf1wPB254aTuvPuj34c=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xggNe-000000002qP-1WVs;
	Thu, 24 Dec 2026 10:49:06 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <devnull+daejun7.park.samsung.com@kernel.org>)
 id 1xggNJ-000000002pT-0aHU
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 10:48:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Reply-To:Cc:To:
 In-Reply-To:References:Message-Id:Content-Type:MIME-Version:Subject:Date:From
 :Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=basAuYdpOrf2koIPZegv9W1o+9gEtzEodIPGMnwWAKM=; b=RBhZQMbaQYyKcFEXIK4kEIMX4I
 kwUFhoSN2snDlEid06kbKtq+EuXT2OsuGUwG6dD39iboiU0CIcj3pBwYzqzuhLgUioved0gHYOnvG
 b8zMtXUnUuRi15QJRL9tv4P1uTai5UajahUStX6JViUQ5wUtwpIMbwPlpleQLE0YG9Ro=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Reply-To:Cc:To:In-Reply-To:References:
 Message-Id:Content-Type:MIME-Version:Subject:Date:From:Sender:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=basAuYdpOrf2koIPZegv9W1o+9gEtzEodIPGMnwWAKM=; b=Qiyjq8oKR9kB35BBtvB9KwUo7P
 LP3b0na1h4N76Kg9xezbUQQCRgQCXqgq6rF75qII1eVccnEWDa8r9VCkJLsrG3kODZ+bXJyCXZTEZ
 YLRvDEYnkqQKCpVxsUmlO4b9jOngcSznvbsBXL1zik0ddayZgEs6qwZdy7M5nM8avwGw=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xggNH-000000006Yg-1qxv
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 10:48:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D5B2C61249;
 Thu, 24 Dec 2026 10:48:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798109317;
 b=luT1OlZ5GEgzoC2bQYCjq//Pqc6F4RvJ6MZtTudItE6ylwzB9el5ABcqiKrKPYBSy+Q2
 VYf3gDicJ1ikrwOHOxKOGJZmY30urcey79ExhWCf+rd2idCa/RGkscHzMSmd93PGB5t+H
 BW6Dsg9Y3Kw4QM9jaByxeMPlG4stbTZJwYcKkvG+4SxFgIf9sLV/5j3CabSO9ImFODTKL
 V3jbdEj0rDX2oEfNhVsoibzXA3biLKcZYKWtkI7p485c3r/Z9okarRdoCGPsoQMUZBhWu
 1FA8f7oBAQkp3p3kchFQcXZLUjntnauCFknZ+nXCo/9KS8P+S6edYDPNa6KP/IujE+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798109317;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=basAuYdpOrf2koIPZegv9W1o+9gEtzEodIPGMnwWAKM=;
 b=mdCdNeCKHD6a9mf3RZn8OooW8/uKeMmn9+97ZYsjyGnP1zlSHZsLf6flOirBX5SUoylM
 Z6Ualx4vY9YxUyl7XqX+2OHDUCD8AUX1hcEWnqedge4laFo9wkLB8C9YXsp1otflNvNd+
 aQb80wUzbm8SfqNVUnBgIHXG8vVQBayiAaljDqfdbBAgNGdCQyhJ60xSH/FzFhmL+R6Ue
 rmYiAOVcqQ0Lmzge52fe2IWBJwJTPoS/rNuL0RdU63OFsqPJ5hqWj6kOgjUUjsZXB17cQ
 G6SNr5bB2TrDNKhajzW9DhONFM3MM6uKJ9cIYYcXxcrpjZV+dxeTF51RC/5TxttL8Iw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id E3F5F1F000DB;
 Thu, 24 Dec 2026 10:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798109317;
 bh=basAuYdpOrf2koIPZegv9W1o+9gEtzEodIPGMnwWAKM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=aDrfGcEPMF9pPHx6dUVVgjBfBKwAkCf4kVTrVsd8w3vENMZL/dfnNVFhC4ddb6fC9
 /yggbZiJSdDQwHROYDgYACVMRNPeiE4lTWZTpKPlKIoFGAT1fEJ4Dlx8dbxNwI1s3k
 jiV7lm2EmkIhiYTU7I/eVb6r4a6EMgOVNRCjritfVH2xuanN6K3SIA1hLq9jOG8gad
 aGgZYmCUlpR/4osaz+QMyagh/XzJ3DHd9K90YHF6IQV2AzU71VXJte846bd3hI1XeN
 UpFgwHg8YkrwEJhBfA/zco8zxAfhJesV0LWJN3KCtjV/ozJeYWxpg4Kx3z1oUqWGyM
 cde7YGxxZ4IRw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 6F3AB574CD;
 Thu, 24 Dec 2026 10:48:36 +0000 (UTC)
Date: Thu, 24 Dec 2026 19:48:36 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261224-f2fs-flush-devices-v1-2-f3429df74774@samsung.com>
References: <20261224-f2fs-flush-devices-v1-0-f3429df74774@samsung.com>
In-Reply-To: <20261224-f2fs-flush-devices-v1-0-f3429df74774@samsung.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798109314; l=5007;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=WuxPnnw1JmHPvNHTAOsJDv8lz9SadCoUAS7ka9eQpFs=;
 b=Ks+EMZj4efrwMovTXoHbIda4lrDn/X4iE5HsB0m+Z3QtpYIzzNjWHb2ChaKCf9D6Tb6+q6076
 DTXlEG7LbjMDWrDQE8Xk7qQlScm3nAJa4KMzH+we9gHiFpxH6TzXFVm
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xggNH-000000006Yg-1qxv
Subject: [f2fs-dev] [PATCH 2/3] f2fs: flush all devices before a strict
 fsync of new blocks
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Daejun Park via B4 Relay via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: daejun7.park@samsung.com
Cc: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, pdaejun@gmail.com,
 Jingbo Fan <fanjingbo1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daejun Park <daejun7.park@samsung.com>

On a volume with several devices, fsync() with fsync_mode=strict can lose
new blocks after it returned. REQ_PREFLUSH | REQ_FUA on its last node
block only reaches the device of that block.

Flush all devices before the node blocks are written, to keep the data
ahead of them. Then wait for the node blocks and flush all devices again,
as the last one can be on another device than the ones before it.

This needs "f2fs: flush all devices before an atomic commit".

Fixes: 278799151646 ("f2fs: fix to force keeping write barrier for strict fsync mode")
Cc: stable@vger.kernel.org
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
32 blocks appended on the second of two null_blk devices, power cut 1 s
after fsync() returned: all 32 read as zeros before in 3 of 3 runs, and all
were kept in 3 of 3 runs with this patch. The fsync() sent 1 and 0
flushes to the two devices before, 3 and 2 after.

In a QEMU guest, with both devices on one NVMe SSD, the median fsync() of
one new block took 0.07 ms before and 2.4 ms after with 20 ms between the
calls, against 1.0 to 1.4 ms with fsync_mode=posix. Before, it returned
without waiting for its node write. Back to back, the rate stayed at about
440 per second.

8 blocks whose node blocks were split over the two devices were lost in 3
of 3 runs when only the first flush was added, and kept in 3 of 3 runs with
this patch.

Several processes that fsync() one file can still lose a block: 3 of 108
power cuts 50 ms after the last fsync() of 4 processes, 35 of 60 before. An
fsync() clears FI_APPEND_WRITE after another process has set it again. An
fsync() also does not wait for a node block that another one is still
writing. Both happen in the default mode on one device too, and need their
own patches.

From reading the code, GC can still move a flushed block of an encrypted,
verity or compressed file before the node blocks are written. fsync() does
not wait for that write. This is not new.

This touches the same lines as Jingbo Fan's "f2fs: wait for node writeback
completion under FSYNC_MODE_STRICT". That patch skips the last flush after
a node write with PREFLUSH. On several devices it must not, as earlier node
blocks can be on another device.

In stable this needs commits a9a497935abc ("f2fs: fix to use atomic write
for strict fsync on the inode update path") and 4c9dc6e8b04f ("f2fs: wait
for node writeback on the first fsync after a checkpoint") first.
---
 fs/f2fs/file.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index e2b71917f1..6cf4fec4fd 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -409,6 +409,7 @@ static int f2fs_do_sync_file(struct file *file, loff_t start, loff_t end,
 	enum cp_reason_type cp_reason = 0;
 	unsigned int seq_id = 0;
 	bool has_append;
+	bool flush_all = false;
 
 	if (unlikely(f2fs_readonly(inode->i_sb)))
 		return 0;
@@ -441,8 +442,11 @@ static int f2fs_do_sync_file(struct file *file, loff_t start, loff_t end,
 	 * avoid potential data corruption.
 	 */
 	if (!atomic && has_append &&
-	    F2FS_OPTION(sbi).fsync_mode == FSYNC_MODE_STRICT)
+	    F2FS_OPTION(sbi).fsync_mode == FSYNC_MODE_STRICT) {
 		atomic = true;
+		/* PREFLUSH on the last node block only reaches its device */
+		flush_all = f2fs_is_multi_device(sbi);
+	}
 
 	/* if the inode is dirty, let's recover all the time */
 	if (!f2fs_skip_inode_update(inode, datasync)) {
@@ -488,6 +492,13 @@ static int f2fs_do_sync_file(struct file *file, loff_t start, loff_t end,
 		clear_inode_flag(inode, FI_UPDATE_WRITE);
 		goto out;
 	}
+
+	/* the data has to be on all devices before the node blocks */
+	if (flush_all) {
+		ret = f2fs_issue_flush(sbi, 0);
+		if (ret)
+			goto out;
+	}
 sync_nodes:
 	atomic_inc(&sbi->wb_sync_req[NODE]);
 	ret = f2fs_fsync_node_caches(sbi, inode, atomic, &seq_id);
@@ -522,8 +533,10 @@ static int f2fs_do_sync_file(struct file *file, loff_t start, loff_t end,
 	 * reordered, we can see simply broken chain, resulting in stopping
 	 * roll-forward recovery. It means we'll recover all or none node blocks
 	 * given fsync mark.
+	 * A strict fsync() on several devices waits, as the flush below has to
+	 * cover the node blocks on the other devices.
 	 */
-	if (!atomic) {
+	if (!atomic || flush_all) {
 		ret = f2fs_wait_on_node_caches_writeback(sbi, seq_id);
 		if (ret)
 			goto out;
@@ -533,7 +546,9 @@ static int f2fs_do_sync_file(struct file *file, loff_t start, loff_t end,
 	f2fs_remove_ino_entry(sbi, ino, APPEND_INO);
 	clear_inode_flag(inode, FI_APPEND_WRITE);
 flush_out:
-	if (!atomic && F2FS_OPTION(sbi).fsync_mode != FSYNC_MODE_NOBARRIER)
+	if (flush_all)
+		ret = f2fs_issue_flush(sbi, 0);
+	else if (!atomic && F2FS_OPTION(sbi).fsync_mode != FSYNC_MODE_NOBARRIER)
 		ret = f2fs_issue_flush(sbi, inode->i_ino);
 	if (!ret) {
 		f2fs_remove_ino_entry(sbi, ino, UPDATE_INO);

-- 
2.43.0




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
