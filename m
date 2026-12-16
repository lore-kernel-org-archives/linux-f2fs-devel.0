Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1392A606A32C
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:54:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YhnSZvHL;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JCQl9Zlc;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lOzZLTwb;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLl9zlDW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=P6j9jsoJd7mF1lBOt17oLKiLH3DBZFgKnlH0XJGgHyM=; b=YhnSZvHLOoBOWlOVQ6ZqtN3g2Y
	XzXhGXhk1aiq0y11PagtBz9dPLzsnDvdTjKAA1CFF5KwWTEnrNoCC/W4DIiaykoLIqU4ckt710fcc
	jpJLRZB0pM+nqgfg7GCLgUXMKWqmhu3lzn3mM1dOxwvxAMJm05yw7R5GixLrFtRg0W1g=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdrKb-0000000076n-2Vxz;
	Wed, 16 Dec 2026 15:54:17 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <sashal@kernel.org>) id 1xdrKa-0000000076b-1yWr
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 15:54:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=RIe6+f0WXfLNejehPC8yHKtTRG6Iszy+sRJHR3FJNm8=; b=JCQl9ZlcMgfmEOWsgzNYFzj/I2
 OV1jpgyt7WKxcf9qP0a53s+ldIXYXYj9f7j5hqGhSS16IHt9i4tuPKLJ+O9QQ//h4KJh6cRzxYyPj
 SQzdQYMcR18OBKulBWviF1A2ACj4oLerkLEqtYjZ7YimOmWFOC5szFfUTiqU1X9lcHmU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=RIe6+f0WXfLNejehPC8yHKtTRG6Iszy+sRJHR3FJNm8=; b=lOzZLTwbjN5eFuI/R7CqkszqMI
 U2XJMHmiN+f3d87hmD58ajm7d4GJIwwnjF2aZzbX4PuWRI9PLZZxUeA3OLG0istQgN5TxqKsq89Fh
 Yp+GmwZApyKp6sOIe2LXQqbhJVi7vWEWV85LTnbhnnzQYyAlyFuYmtmEov40J9NtGZWE=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdrKa-000000003QL-0UF9
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 15:54:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C3228414F3
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 16 Dec 2026 15:54:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45ECC1F01562;
 Wed, 16 Dec 2026 15:54:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797436450;
 bh=RIe6+f0WXfLNejehPC8yHKtTRG6Iszy+sRJHR3FJNm8=;
 h=From:To:Cc:Subject:Date;
 b=mLl9zlDWPXowrtb6QyXpiLlsGb8LjKTSU7Laa8YUEJHXyIasR30FZqMkcjW+WA5GX
 3J34iD1PFjadei4SAkrRQT0RQQ+cjS8ayucG1aWnzivlodznqBKy3Ui9EhOXhSFRsH
 qdMbWodq7oUKn+WmY5eqN6glww3ZLGpxTWQeVR2hnQ/bnnBiWcjokvS3Nd5odRdWkt
 KKV/mX4UN5mkfs04Jh1pB+i6ZSFwaZCNX+GLGI2u6fOFs3QY8kFTUPlMAVEg3teRsg
 vKG0dXTETMrZYTKJoN3S4fHVo+IjAwwNVLplz5cxWiHXUe5z7+HVpzzEHz5BxrLf9C
 X7rf5ABLJYTbg==
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Date: Wed, 16 Dec 2026 10:54:09 -0500
Message-ID: <20261216155409.898157-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xdrKa-000000003QL-0UF9
Subject: [f2fs-dev] [PATCH] f2fs: do not sleep under segmap_lock in
 get_new_segment()
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Sasha Levin via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Sasha Levin <sashal@kernel.org>
Cc: linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When get_new_segment() finds that the segment it picked is already set
in free_segmap, it reports the corruption and stops checkpointing while
still holding the free_i->segmap_lock spinlock. If free_secmap marks a
section free while the first segment of that section is already set in
free_segmap, a normal block allocation, for example node writeback from
the checkpoint thread, gets there and can sleep in atomic context.

f2fs_stop_checkpoint() with end_io == false calls
f2fs_flush_merged_writes(), which takes the write io_rwsem with
down_write() and submits the pending bios, and fserror_report_metadata()
allocates its event from a mempool with GFP_NOFS. Both can sleep.

Report the error and stop checkpointing after dropping segmap_lock, the
same way the STOP_CP_REASON_NO_SEGMENT case below already does.

Found with slockdep.

Fixes: bb5eb8a5b222 ("f2fs: fix to bail out in get_new_segment()")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/f2fs/segment.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/segment.c b/fs/f2fs/segment.c
index 43f4007157666..2da39ed0e8508 100644
--- a/fs/f2fs/segment.c
+++ b/fs/f2fs/segment.c
@@ -3059,8 +3059,6 @@ static int get_new_segment(struct f2fs_sb_info *sbi,
 	/* set it as dirty segment in free segmap */
 	if (test_bit(segno, free_i->free_segmap)) {
 		ret = -EFSCORRUPTED;
-		fserror_report_metadata(sbi->sb, -EFSCORRUPTED, GFP_NOFS);
-		f2fs_stop_checkpoint(sbi, false, STOP_CP_REASON_CORRUPTED_FREE_BITMAP);
 		goto out_unlock;
 	}
 
@@ -3069,6 +3067,10 @@ static int get_new_segment(struct f2fs_sb_info *sbi,
 out_unlock:
 	spin_unlock(&free_i->segmap_lock);
 
+	if (ret == -EFSCORRUPTED) {
+		fserror_report_metadata(sbi->sb, -EFSCORRUPTED, GFP_NOFS);
+		f2fs_stop_checkpoint(sbi, false, STOP_CP_REASON_CORRUPTED_FREE_BITMAP);
+	}
 	if (ret == -ENOSPC && !pinning)
 		f2fs_stop_checkpoint(sbi, false, STOP_CP_REASON_NO_SEGMENT);
 	return ret;
-- 
2.53.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
