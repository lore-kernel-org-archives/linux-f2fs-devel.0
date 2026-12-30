Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7630C606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 30 Dec 2026 09:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KuSj2Pst;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VvVIFv8p;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=DErTUfWB;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAE8pOhu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VUgo+edfEw46h8EN3r4+qbOjkwLhWE+tNOiopfaBLJM=; b=KuSj2PstKNOi3Z0aEtpPJqN6cQ
	R/61oOAKKUpxynApclJ5utjJE+IB5rAmQkw1FQSgtirp0yItHR6graoxdf7Qgt25RvK3qsbcapP05
	uXa9WEixTiuN4S2Y2VEcOv9jfD1ZO8FXw4js/YF1bgwCssc9+3lS2VMnQCdeRqCkvMks=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xipi0-000000004cJ-2S7N;
	Wed, 30 Dec 2026 09:11:00 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xiphz-000000004cB-43ub
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 09:10:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BaHPEFoUuyuffAlBL73R9Pm6xVwIVxSHdVxzSGVgO+I=; b=VvVIFv8pZZ9XFmfxUvFbl3FyAP
 1vTc2ohdkfoWZIC3LGrrtEWR1o0n5/823+XM8GHAigpm7XFZeaNnuASaDLBtCI7xAJGHr8CIQVLuE
 89yL4nxDQDmZoM8/IdEWqy5gu2vmiVor/ego4hzRlA1ueoPkeN1tD3UOpeTzdOZ1rnlo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BaHPEFoUuyuffAlBL73R9Pm6xVwIVxSHdVxzSGVgO+I=; b=DErTUfWBcbns13aL/2AcF22Chp
 mBs3v0dfrQ9fnmQ682h9RDzZVnarfWEo7cWz18cOd+Dt/4RInjlU3rUOXnoXukTHd7JatSRXVXypS
 NXF5wegp4Gn8srZtkeNkO3ENNd5+fVJwdjhsCsVuyITpXn90uNYcoOo3mdBSPSQ6nXFc=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiphy-000000003V2-2WsU
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 09:10:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3803D43A6B
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 09:10:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C0EF1F000D9;
 Wed, 30 Dec 2026 09:10:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798621853;
 bh=BaHPEFoUuyuffAlBL73R9Pm6xVwIVxSHdVxzSGVgO+I=;
 h=From:To:Cc:Subject:Date;
 b=cAE8pOhu2rPU0PcgzRxLWZ/P/h+XHAR7tcF+VwrtVOzdGNA8952aRWAaJS+fgneFQ
 7cjkTh8NO7BkG9yBNMmIU0Yw484ZdUJcvwTetzSy1fYGUyU1knTOyx9rV7PYkmtWGM
 j5o08KXhahVAwQIVwxUaZJghDEZhy5k8myTEUTqwTPagIfC9fOxJ4QOL90ZgjO4opm
 lUih/mH9VP90pw2dUGcmo1kyr5QlBNrRMOcRaiHgTu4TVNs+1Hk2RN9S9nM5GGdVeJ
 x449cJ9u+Om/p1k+jGuledFDOkz99v8lrlCGAwOflOcqiLJG3TpIv2x9Vy9GKY0cCQ
 gIoouORcG0Eyw==
To: jaegeuk@kernel.org
Date: Wed, 30 Dec 2026 09:10:45 +0000
Message-ID: <20261230091044.3116306-2-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xiphy-000000003V2-2WsU
Subject: [f2fs-dev] [PATCH] f2fs: truncate cached xattr node in
 f2fs_recover_xattr_data()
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

During roll-forward recovery, f2fs_recover_xattr_data() invalidates
prev_xnid by setting its NAT block address to NULL_ADDR, but never
drops its cached node entry from NODE_CACHE(sbi) or clears
i_xattr_nid.

If the same inode has multiple fsynced xattr node blocks to recover
after sudden power-off, the first f2fs_recover_xattr_data() call
allocates X1 and marks its node cache dirty, and the second call sets
NAT[X1] to NULL_ADDR while leaving the dirty entry in NODE_CACHE(sbi):

  - f2fs_recover_fsync_data
   - recover_data
    - do_recover_data            (xattr dnode #1)
     - f2fs_recover_xattr_data
      - f2fs_new_node_cache      (alloc X1, i_xattr_nid = X1)
      - f2fs_mark_cache_dirty    (X1 dirty in NODE_CACHE)
    - do_recover_data            (xattr dnode #2, same inode)
     - f2fs_recover_xattr_data   (prev_xnid = X1)
      - set_node_addr            (NAT[X1] = NULL_ADDR)
      : X1 stays dirty in NODE_CACHE
   - f2fs_write_checkpoint
    - block_operations
     - f2fs_writeback_node_caches
      - __write_node_cache(X1)   (sees ni.blk_addr == NULL_ADDR)

Drop the old xattr node cache entry with f2fs_truncate_node_caches()
and clear i_xattr_nid via f2fs_i_xnid_write(inode, 0) after
invalidating its NAT entry, matching f2fs_recover_inline_xattr().

Cc: stable@vger.kernel.org
Fixes: d260081ccf37 ("f2fs: change recovery policy of xattr node block")
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/node.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/f2fs/node.c b/fs/f2fs/node.c
index d49ea1fbb326..3559244ce2f8 100644
--- a/fs/f2fs/node.c
+++ b/fs/f2fs/node.c
@@ -2909,6 +2909,9 @@ int f2fs_recover_xattr_data(struct inode *inode, struct f2fs_cached_block *entry
 	f2fs_invalidate_blocks(sbi, ni.blk_addr, 1);
 	dec_valid_node_count(sbi, inode, false);
 	set_node_addr(sbi, &ni, NULL_ADDR, false);
+	/* drop the cached xattr node, which may be dirty */
+	f2fs_truncate_node_caches(sbi, prev_xnid, 1);
+	f2fs_i_xnid_write(inode, 0);
 
 recover_xnid:
 	/* 2: update xattr nid in inode */
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
