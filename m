Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A86C6606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 07:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=mle1VL0E;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=K3ubU4SI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=UgeTezGs;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ypv6dPgQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PprwFzXLQL9ZcRSHBNhtOi4l0EL2eEAuNDo8tV2f1kY=; b=mle1VL0EUi6dB/aWIlsmo/Zhmq
	C9KvGHBSjnqAZUfLXYffRHfVEqDN7AaspenLt5wGT6bi6FbXKCp4CpKN06LKsAYIv9sxd9GbKzCTt
	0GUKYJiZ8DDXD/bZChqN6lfuE9HY7crvxqgayzRK7CBKrDmodvWlmj9mDPLajZpI4xUo=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaSsd-000000007kY-3rBW;
	Mon, 07 Dec 2026 07:11:23 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xaSsd-000000007kS-06oR
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 07:11:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qqeXMi80X9wcVetVnLFlwuBMQWveWyRVDBZcftG52hs=; b=K3ubU4SIYoOZQutLEdLQZBNTaH
 HDeyn/9mpVj9ufbPOcZpQ9wk72pCw8lpI/xWj2kHQawMdTCEvSSY7CpzysIyVENelt2scata99WbY
 YtIIynXJESAfWihS1N4yzV/RZd/p4v8Cb3dpyemiJwxWdh5iCyze2KAH0JJFpB/ue49A=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qqeXMi80X9wcVetVnLFlwuBMQWveWyRVDBZcftG52hs=; b=UgeTezGs5DtpmWOjnLtS/kqF3N
 12n9MEEU+wHIrZLvkJP5LwLPUIxiOyOyVAbZX/nkKPpgGHp+ewFTcEJLMjGNXDAGT5P5UUz9sAEwr
 wCz47D4WTWPUXw2LxO1FHenv9MI9OL7Y5CPFBdSVcWrnSc18AvytLdBcKcqtoSiVL9xg=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaSsb-0000000012D-1ZyS
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 07:11:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AB5D0601EF;
 Mon,  7 Dec 2026 07:11:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55D6E1F00A07;
 Mon,  7 Dec 2026 07:11:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796627475;
 bh=qqeXMi80X9wcVetVnLFlwuBMQWveWyRVDBZcftG52hs=;
 h=From:To:Cc:Subject:Date;
 b=Ypv6dPgQy+joGjoZcLMWGaSdwiQ2qQZnQuB7N8idwGdwYnIVpn752s0pR41iwu6L8
 ui1kqO9q1F9881GoZiGfeNT6S/MX6OR7me8QBUPGYRpvzpGU+TecXXQ6lQocSHxlqY
 M+PAvyZ0qPsjYD9k3vtC2aXcrUNI3lCtZB/ZCW9BrlqPGX6ROwUC9wl/YgLCn7vHvs
 /sa49tn5YcktBNFr9dI0Le3nIKJ1O50qYACSiacAHZ5KNmgZszAmfO86kxF0BK69kk
 t97xNdrZAoRHIXM9UB+4i35LWSQWZeU2tnAWZczMZRVFVKtnphW6p0CPETQMpW5rlE
 SiXHqnC9kwX9g==
To: jaegeuk@kernel.org
Date: Mon,  7 Dec 2026 07:11:05 +0000
Message-ID: <20261207071104.3790955-2-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xaSsb-0000000012D-1ZyS
Subject: [f2fs-dev] [PATCH] f2fs: log the inline-data inode before dropping
 its reference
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
Cc: Wentao Liang <vulab@iscas.ac.cn>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wentao Liang <vulab@iscas.ac.cn>

gc_data_segment() calls iput() and then formats inode->i_ino into the
error message.  If that was the last reference, the inode has been
evicted and the inode number is read from freed memory.

Move the message ahead of iput() so it is emitted while the inode is
still pinned.

Fixes: fc01008c92f4 ("f2fs: fix to do sanity check on F2FS_INLINE_DATA flag in inode during GC")
Cc: stable@vger.kernel.org
Assisted-by: DeepSeek-V4.1-Flash and OpenAI Codex
Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
Reviewed-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/gc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/f2fs/gc.c b/fs/f2fs/gc.c
index efa62c733e02..eaecad5e63e8 100644
--- a/fs/f2fs/gc.c
+++ b/fs/f2fs/gc.c
@@ -1743,12 +1743,12 @@ static int gc_data_segment(struct f2fs_sb_info *sbi, struct f2fs_summary *sum,
 			}
 
 			if (f2fs_has_inline_data(inode)) {
-				iput(inode);
 				set_sbi_flag(sbi, SBI_NEED_FSCK);
 				f2fs_err_ratelimited(sbi,
 					"inode %llu has both inline_data flag and "
 					"data block, nid=%u, ofs_in_node=%u",
 					inode->i_ino, dni.nid, ofs_in_node);
+				iput(inode);
 				continue;
 			}
 
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
