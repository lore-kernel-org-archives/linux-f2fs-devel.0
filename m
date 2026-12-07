Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27625606A321
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:27:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZzXn4z2r;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DOj+GQOl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=D6yHdKve;
	dkim=neutral header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=blSTcG0+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QJafOphK6o6CFu7HiZqebzQAEVO3wKMlcPD1OVALy5M=; b=ZzXn4z2rh2b5RwAS+6LVUwSfBM
	TG/9W53VyG5l+bCylEqbRukJYKgaCErRIgmlY1vQc5F5E+6wrIOqeJXciUiz14i6VUECnWiq9P5nW
	95n4mjzlN9zRB5e/LPw5DYyErRgoKMuAJSLlRdxPqf7SXT9fuXyDVoaB+Wn/3nevSuSA=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaZgv-000000004Cj-3f5M;
	Mon, 07 Dec 2026 14:27:45 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1) (envelope-from
 <3VcIWawwKAJQ7DFIGy8CKG864CC492.0CA@flex--jprusakowski.bounces.google.com>)
 id 1xaZgu-000000004Ca-2mto
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:27:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:From:Subject:Message-ID:
 References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=A6bvZ51HdU8AXB+p2bfvKM7mJpUuDSwAF4//T2OUkIg=; b=D
 Oj+GQOlZV8RPyDhjo/vcaCRk1NZfbw8e9zn6TEn35yvMGAiVfrNfGLbAoWBEYLg7myHYVYoOGiqRC
 yuhdSsPyj4bpB4BDmccidrFYJoVLokQLc1FQ6UiS1iPtnv6CJAiy+zh/s0iFJ5BAuyY+LEX2fzR11
 wHGu4a11NXAa30lc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
 In-Reply-To:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=A6bvZ51HdU8AXB+p2bfvKM7mJpUuDSwAF4//T2OUkIg=; b=D6yHdKveudVmHAijMogGhFnj8f
 VluxAjg0CGIZlJUHIvknk8ZiR+/TBEczXGRBQmJ4er/L1TylGviBDgTlVadIqIvCvs2a2xzl3Exmw
 pJNzDuE9wZFFeA8U79RJiOpdywb68NknXuH1imrtU3+i6fmXcnWrX5xwte667kRIi4kQ=;
Received: from mail-wr1-f69.google.com ([209.85.221.69])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaZgq-000000005jZ-26cB
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:27:44 +0000
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-48e0ef019a4so2534233f8f.3
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 06:27:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796653654; x=1797258454;
 darn=lists.sourceforge.net; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=A6bvZ51HdU8AXB+p2bfvKM7mJpUuDSwAF4//T2OUkIg=;
 b=blSTcG0+uBeZPXOGvnRPWZaN2FGbXXWjN8M88ayukF2C0J1lvBMM/iGANRV0k8utGa
 K9y9xRA3GpskOs37Br9pegYjCfiegD2Ug1ByzzMudsv3gCHWY21GBq0SCNFcm9BHGMzW
 SYXHHHzmDDc+oeG0WmGn364VdDKmsyw7GtNEOAxxjrODclti9zAwK/BVouMQPmtq2hB5
 oQnnsDMx6xqY13ED/SeLhB6HGkFkErexHDcBLZgdFth4FAl+4/JuhbyWqh9dvtoYlQ8J
 XcBhw9Dc9k0eDgVdTLNaDQCaupF/3XKd64rlX7U5O9ele/3sNZV2JGc/f8qqc55eQ9pO
 bHkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796653654; x=1797258454;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=A6bvZ51HdU8AXB+p2bfvKM7mJpUuDSwAF4//T2OUkIg=;
 b=xb3JSccHuDbEocnxhvGLZmXEkZPDdCq4B9cE3DCywieKZrwUP1qXM8SIBKQ72vKA69
 6jlvzUkJbV9f5inzCxPzugfvyfoAbX8PxF2frUEd4rIrcDKoTB1TGy8Es81C2PCd8Axu
 moytCfUBzPulNSTma7dGQXZ6cQUrGt4gFdtKViceM1PGAKtVmKlSoZyxGABHIrctUpvD
 MFffgwRnZC2u6JU8G1bmpWIXuCKizaxEHEiFUctiBg94pdDJyKkdvud+s0sVNyIMVKjc
 1qszobnXsx7vQnuOp4LanU14o26Uypd+fTEEuhw6a+tAe+0NZDahtRXj4Gghom6rALF9
 oEJg==
X-Forwarded-Encrypted: i=1;
 AL+hErHQvkl8X51U3BTz2RzLn3ZVwyYOh3s0wYryGo5TNn0bPyKgJJ/w+RIZOSKN3rVd8AGZpCOZCQssl2MTvBa9jGQY@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFbeE9SyNlaT+k1098qvW7K+ls9oeR18gQW1hAZLo0J1ocReNyh
 zZiE7lZlqA1xUcg5R607S2inqeKKjRq+lUqEdnqNQcDjnC1MJZmIsYJvZ7LlK/V85hUn+xooEg2
 pQhFSvUvjFfzrfVANXcNCDlweXx0jqA==
X-Received: from wrbfk13.prod.google.com
 ([2002:a05:6000:270d:b0:4ac:edb9:f05b])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:adf:ea86:0:b0:48d:f996:1814 with SMTP id
 ffacd0b85a97d-4d1ec81dedfmr18445950f8f.57.1796653653685; 
 Mon, 07 Dec 2026 06:27:33 -0800 (PST)
Date: Mon,  7 Dec 2026 14:27:22 +0000
In-Reply-To: <20261207142723.4099745-1-jprusakowski@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207142723.4099745-1-jprusakowski@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207142723.4099745-5-jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Spam-Score: -7.6 (-------)
X-Headers-End: 1xaZgq-000000005jZ-26cB
Subject: [f2fs-dev] [PATCH 4/5] f2fs: only reserve blocks when preallocating
 for a direct write
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Jan Prusakowski via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Jan Prusakowski <jprusakowski@google.com>
Cc: Christoph Hellwig <hch@infradead.org>,
 linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org,
 Eric Biggers <ebiggers@google.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For a direct write that appends to the file, f2fs_preallocate_blocks()
allocates the blocks in advance, and makes the node blocks refer to them,
before any data is written.

The blocks of a direct write are going to be allocated when they are
mapped for the I/O, so that the node blocks can be updated when it has
completed. f2fs_iomap_begin() already does that for the blocks that were
not preallocated, e.g. for the holes inside the file, and for all blocks
in LFS mode. Let f2fs_preallocate_blocks() only reserve the blocks, like
it does for a buffered write: the space for the whole write is still
reserved before it starts. As before, the blocks past EOF that the write
doesn't reach are truncated.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/file.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 17749b6c0384..813601e25f9a 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -5742,7 +5742,6 @@ static int f2fs_preallocate_blocks(struct kiocb *iocb, struct iov_iter *iter,
 	const loff_t pos = iocb->ki_pos;
 	const size_t count = iov_iter_count(iter);
 	struct f2fs_map_blocks map = {};
-	int flag;
 	int ret;
 
 	/* If it will be an out-of-place direct write, don't bother. */
@@ -5796,21 +5795,22 @@ static int f2fs_preallocate_blocks(struct kiocb *iocb, struct iov_iter *iter,
 
 	if (!IS_DEVICE_ALIASING(inode))
 		map.m_may_create = true;
-	if (dio) {
-		map.m_seg_type = f2fs_rw_hint_to_seg_type(sbi,
-						inode->i_write_hint);
-		flag = F2FS_GET_BLOCK_PRE_DIO;
-	} else {
-		map.m_seg_type = NO_CHECK_TYPE;
-		flag = F2FS_GET_BLOCK_PRE_AIO;
-	}
+	map.m_seg_type = NO_CHECK_TYPE;
 
-	ret = f2fs_map_blocks(inode, &map, flag);
+	/*
+	 * The blocks are only reserved, also for a direct write: the blocks it
+	 * writes to are allocated by f2fs_iomap_begin(), and the node blocks
+	 * refer to them once they were written.
+	 */
+	ret = f2fs_map_blocks(inode, &map, F2FS_GET_BLOCK_PRE_AIO);
 	/* -ENOSPC|-EDQUOT are fine to report the number of allocated blocks. */
 	if (ret < 0 && !((ret == -ENOSPC || ret == -EDQUOT) && map.m_len > 0))
 		return ret;
 	if (ret == 0)
 		set_inode_flag(inode, FI_PREALLOCATED_ALL);
+	/* Truncate the blocks that the direct write doesn't reach. */
+	if (dio && map.m_len > 0)
+		file_need_truncate(inode);
 	return map.m_len;
 }
 
-- 
2.56.1.915.g69d5ec7298-goog



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
