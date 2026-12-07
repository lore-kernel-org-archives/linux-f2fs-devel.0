Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C7C0606A685
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:37:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=JF5IFuWd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=X1zkKJRP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gCbJXtV6;
	dkim=neutral header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jm6Hbt72
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fG084U61MFx8+9OLw/LluDx7YYcrEDvGJp8EqJic48Y=; b=JF5IFuWdqe6Dpzc7iJ/sU9W42W
	N45Y/wPh7VjJkRYF3YXBfj/OtSEnNHqYdCiQ/H3X+9u9E4KulKUfjpDXnQ13LarNHINUhQlhtdO0s
	6t59MMTJYz+qCGSGRvaTLEUJpodMaorDsoJu/FwSRug5AT5S5ORyLl0FY5cicPOjfgQA=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaZps-0000000027k-3pVM;
	Mon, 07 Dec 2026 14:37:00 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1) (envelope-from
 <3g8QWawwKAMYv1364mw084wus00sxq.o0y@flex--jprusakowski.bounces.google.com>)
 id 1xaZpq-0000000027T-3PhH
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:36:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:From:Subject:Message-ID:
 References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=33HovjdKDuTNX2SfWD1lqMVwd+x5Gn/fAz2TUa5vbCw=; b=X
 1zkKJRPGk/IZ9yqeZ4c6sU0yFxx9WdYVbUZUgChYG/DIo/iW7xIO/O3dyUdzYV8PfWnonVsJHHU+z
 tfdcIEAL1u53Ey1jN1T+FYvMT/gMaPGxfD7ZV/sl1fAAqlqxv48S8d6LPYyJBNGstG95HKH9+5jhH
 uBp7pE+qabCcooH0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
 In-Reply-To:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=33HovjdKDuTNX2SfWD1lqMVwd+x5Gn/fAz2TUa5vbCw=; b=gCbJXtV6R8Khk8lPN7XPRnFD2Z
 vPy9r3VpDoeOjapEouiWMHgT5RJrb6TGnVd55dmrU8a1mAhsT7NG+8GaYx6KyZTTFlkcGQKwMl9xj
 vujnNP3MiWrGMBOriDxg+C6vu99vIuHPxAt4gxfTukugdoFdlaVh4Xr4xpUOG8PlE5d0=;
Received: from mail-ed1-f70.google.com ([209.85.208.70])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaZpq-000000005zO-17am
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:36:58 +0000
Received: by mail-ed1-f70.google.com with SMTP id
 4fb4d7f45d1cf-6b57668479aso3289321a12.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 06:36:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796654212; x=1797259012;
 darn=lists.sourceforge.net; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=33HovjdKDuTNX2SfWD1lqMVwd+x5Gn/fAz2TUa5vbCw=;
 b=Jm6Hbt72vm2sB/IQ33ot/8xACE1lUsB0zVBqT4pVys00Rj69EBTXnGqoSmVGQ+cFN0
 pR8OXe5NI1amHKSlzbamTk0zgl8ZaI5tJEFiCQdipmyXGP1yg73aDKWavruYEwh6+tdo
 BJqMqHLJWXaUArYdxJb2ptbfNMLwYh9MoWTCfMsMOBeZjg3aKSu+7sVQ7Q5tyiFt39+w
 yXaaQgp7wHI+SLd1fC+7ynuWcxseCZGL4WSIYM7z3YB+9BPEGGLCCBCzJHRD2ldLPwkq
 qewBsCi40zeyB/tfXjoWUzFCAFE82OqPuYiIkJF03cCix5+v363g01ELViBviZm0BSnt
 a/Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796654212; x=1797259012;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=33HovjdKDuTNX2SfWD1lqMVwd+x5Gn/fAz2TUa5vbCw=;
 b=wPVqH079rgArxW5cEg5bM5MyHd+FTDqK5PreCX9RWAJvUz+KuKdDUV0wGzVHpI2zR4
 bjqxrfyPjmLSIGNLUd6g2IVXmstFUubn4qlIcdFVknuxO3uZ07AIM2MTpdAzul7jJVOu
 MBt7y1wGMhgdZTBRKtdCAUEG1XLDkSckxYMEb2UAkmF7YgauLeZAuCa2nhNI8gcL5x7s
 uWXD5qtk0xeO6dVH965lP735HYQQtS26bHFvT09I41Hec0f8LmXNehKMz2qzG5kVoJwf
 Mu8a4PBBy4Fr0SpvgAWVDaBL623bv0XanRHXi8q6nsUcadWRx1K0hh8kM27CNUyAvL4T
 mAnA==
X-Forwarded-Encrypted: i=1;
 AL+hErFr8i4FzA9epkt14r17DFwmEK6aSrEF69+AH3M9D3l3qix/mtDw3V3jXeGq3BFNbBS8vLcI1R3Syb0/58xx5IFj@lists.sourceforge.net
X-Gm-Message-State: AB4q+uE9/iOxaXn1wF9dxb38N7thK0lgUAJ2QDbgqE0UXdMEXapT9TDn
 O7JE4ccauB3eHJUQ8iwhswityBXVhU77cof1MiQvPr9ZrhZV8kbhT8H9+A8bnkI4L9kv4cLP39i
 amvg66AdeEB/zdLsxzc0R65oMUTPGjg==
X-Received: from edyu2.prod.google.com ([2002:a05:6402:7c2:b0:6ba:3c21:285c])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:50d4:b0:6ba:649a:62e0 with SMTP id
 4fb4d7f45d1cf-6bcc1d1e5f8mr6039596a12.28.1796654211590; 
 Mon, 07 Dec 2026 06:36:51 -0800 (PST)
Date: Mon,  7 Dec 2026 14:34:54 +0000
In-Reply-To: <20261207143458.4107398-1-jprusakowski@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207143458.4107398-1-jprusakowski@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207143458.4107398-2-jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Spam-Score: -7.6 (-------)
X-Headers-End: 1xaZpq-000000005zO-17am
Subject: [f2fs-dev] [PATCH 1/5] f2fs: prepare GC and SEEK_DATA for writeback
 that updates the node block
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

The following patches make the writeback of a folio update the node block
when the write has completed, and not when the folio is submitted. GC and
SEEK_DATA need a change for that, which is harmless on its own:

- move_data_block() waits for the writeback of the folio while it holds
  the lock of the node block, which the I/O completion is going to need.
  Let it wait before it locks the node block, and before it checks
  whether the block to migrate is still valid, as the write that was in
  flight is going to invalidate the old block when it completes.
  ra_data_block() looks up the block address before it waits for the
  writeback: let it wait first as well.

- SEEK_DATA treats a reserved block as data if it is dirty. A block that
  is being written back is not dirty anymore, and its node block is going
  to keep NEW_ADDR until the write has completed. Treat a reserved block
  whose folio is under writeback as data as well.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/file.c |  9 +++++++++
 fs/f2fs/gc.c   | 29 +++++++++++++++++------------
 2 files changed, 26 insertions(+), 12 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index e03bdfe649b9..d98f69dbcf20 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -586,6 +586,15 @@ static bool __found_offset(struct address_space *mapping,
 				f2fs_folio_put(folio, false);
 			}
 		}
+
+		/*
+		 * The node block doesn't refer to the block that the data is
+		 * written to until the writeback has completed, while the
+		 * block is not dirty anymore.
+		 */
+		if (!dirty && xa_get_mark(&mapping->i_pages, f_index,
+						PAGECACHE_TAG_WRITEBACK))
+			dirty = true;
 	}
 
 	switch (whence) {
diff --git a/fs/f2fs/gc.c b/fs/f2fs/gc.c
index 38bb53c7f948..ea56fe84e343 100644
--- a/fs/f2fs/gc.c
+++ b/fs/f2fs/gc.c
@@ -1268,6 +1268,14 @@ static int ra_data_block(struct inode *inode, pgoff_t index)
 		goto out_iput;
 	}
 
+	/*
+	 * don't cache encrypted data into meta inode until previous dirty
+	 * data were writebacked to avoid racing between GC and flush. The
+	 * node block may only refer to the block that was written from now
+	 * on, and the I/O completion needs to lock it for that.
+	 */
+	f2fs_folio_wait_writeback(folio, true, true);
+
 	if (f2fs_lookup_read_extent_cache_block(inode, index,
 						&dn.data_blkaddr)) {
 		if (unlikely(!f2fs_is_valid_blkaddr(sbi, dn.data_blkaddr,
@@ -1298,12 +1306,6 @@ static int ra_data_block(struct inode *inode, pgoff_t index)
 	fio.folio = folio;
 	fio.new_blkaddr = fio.old_blkaddr = dn.data_blkaddr;
 
-	/*
-	 * don't cache encrypted data into meta inode until previous dirty
-	 * data were writebacked to avoid racing between GC and flush.
-	 */
-	f2fs_folio_wait_writeback(folio, true, true);
-
 	f2fs_wait_on_block_writeback(inode, dn.data_blkaddr);
 
 	entry = f2fs_grab_cache(META_CACHE(sbi), dn.data_blkaddr,
@@ -1421,6 +1423,15 @@ static int move_data_block(struct inode *inode, block_t bidx,
 		goto out_iput;
 	}
 
+	/*
+	 * don't cache encrypted data into meta inode until previous dirty
+	 * data were writebacked to avoid racing between GC and flush. The
+	 * block may only be invalidated, and the node block may only be
+	 * updated, when that write has completed, and the I/O completion
+	 * needs to lock the node block for that, so wait before it is locked.
+	 */
+	f2fs_folio_wait_writeback(folio, true, true);
+
 	if (!check_valid_map(F2FS_I_SB(inode), segno, off)) {
 		err = -ENOENT;
 		goto out;
@@ -1443,12 +1454,6 @@ static int move_data_block(struct inode *inode, block_t bidx,
 		goto put_out;
 	}
 
-	/*
-	 * don't cache encrypted data into meta inode until previous dirty
-	 * data were writebacked to avoid racing between GC and flush.
-	 */
-	f2fs_folio_wait_writeback(folio, true, true);
-
 	f2fs_wait_on_block_writeback(inode, dn.data_blkaddr);
 
 	err = f2fs_get_node_info(fio.sbi, dn.nid, &ni, false);
-- 
2.56.1.915.g69d5ec7298-goog



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
