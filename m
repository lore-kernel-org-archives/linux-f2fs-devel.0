Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B0C606A32D
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=FnbNFF+y;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=U0Eewu5Y;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=c8F3BoFz;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPL9Fuvn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=urCPbPnWM/ZhzNcxwxj6FfQ3rg0QTfgTQCaDbs28/Bs=; b=FnbNFF+yz7kP+IkNlsNvTaDqls
	NeO5puZxyGSRfhSDa/FxlqCAUyz2DaAKoeSLXqdkdxzhGnXLNBOr8/f0QaiXph6P4xKhOvnB/+gJe
	RadnX+qiqOMtt2fWdCqr9CXQsQvkfbO+8ibnuKhFqOhFj7LGBilck4JGE1lbtqB5rlTA=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xeWz4-000000003f4-2KrZ;
	Fri, 18 Dec 2026 12:22:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xeWz3-000000003ex-0bcY
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 12:22:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=w3spo/+OpAbmURqP+XCoZv/Ybl5omV5fv1PLOIfFRwo=; b=U0Eewu5YbJC9c5v1JNd3DxhnXu
 WIzPpFgAc7t9SXG9mijyH/GPL1n2vnooGTZ9FN0GbCfic319yN05NkDFwPDv2bL5NC+h3c3wpnj+S
 hnYf9Gjdh9a3F30t0T4h7919yUeSDa/D93D5/8YgKAzgSjOZ4UjgQU7x78qzR9VkvRFE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=w3spo/+OpAbmURqP+XCoZv/Ybl5omV5fv1PLOIfFRwo=; b=c8F3BoFzewEUggh2W6vl7MG0Mq
 xM+VByjpeEUD571jZKAHlPmucS9ifJssHn8VL2oTvm3R86ja2UDHt5skC3Iik2bIfBvwNCUEuSz5/
 FRQlS5MDmyUG/bEM36L+QUC9DKQYVIOurcjb3vYsSoihppIukSKTQYEvlwfcHkUYg6J8=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xeWz1-000000003Ir-3Jm0
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 12:22:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 72E3743ABF
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 12:22:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9581F1F000D9;
 Fri, 18 Dec 2026 12:22:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797596562;
 bh=w3spo/+OpAbmURqP+XCoZv/Ybl5omV5fv1PLOIfFRwo=;
 h=From:To:Cc:Subject:Date;
 b=hPL9Fuvn/R4uFgOwXf5d6lJBZbBpq54CD0KVMf8X1dEkMDpyWbB2RtbY7pxrkPcg7
 jP6JREGrQ45KKdWB9dcKQTGchUEg26LdUYq4mJqNBFocq+8jS9hMeqJGLRbpyY5acp
 9TH81PKLoLWYxp238OSYIMHS7tcy0dJcJseJZ0Tyd5+dSEcskjBtj6zIV+TqoXAzFW
 83aLwQuzQW3jZxzM20IklNZUBPxtNgKfcUh2iooQnzaZxgOWCfs/lN3daP8swpn35m
 GeIeTMn2EIK1O6ufFjyerklspc/hmNHDM4DPUyZxKmIP4SzGg/PTRaxMDTAOdxlHz3
 zh9eH22w4+oZw==
To: jaegeuk@kernel.org
Date: Fri, 18 Dec 2026 12:22:34 +0000
Message-ID: <20261218122233.2894155-2-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xeWz1-000000003Ir-3Jm0
Subject: [f2fs-dev] [PATCH] f2fs: remove invalid error path in
 __write_node_folio()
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
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

nat.blkaddr will be NULL_ADDR in truncate path, in race condition,
before __write_node_folio(), we should have checked folio->mapping
to make sure the node folio was not truncated, replace the error
handling w/ f2fs_bug_on() to catch impossible case.

Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/node.c | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/fs/f2fs/node.c b/fs/f2fs/node.c
index 3ddf5d7adffe..960785d31fdd 100644
--- a/fs/f2fs/node.c
+++ b/fs/f2fs/node.c
@@ -1826,16 +1826,8 @@ static bool __write_node_cache(struct f2fs_cached_block *entry,
 
 	f2fs_down_read_trace(&sbi->node_write, &lc);
 
-	/* This cache is already truncated */
-	if (unlikely(ni.blk_addr == NULL_ADDR)) {
-		f2fs_cache_clear_uptodate(entry);
-		f2fs_cache_update_tag(entry, F2FS_CACHE_TAG_DIRTY,
-					F2FS_CACHE_TAG_NONE);
-		dec_cache_count(entry->cache->sbi, F2FS_DIRTY_NODES);
-		f2fs_up_read_trace(&sbi->node_write, &lc);
-		f2fs_unlock_cache(entry);
-		return true;
-	}
+	/* NAT entry should never be NULL_ADDR at here */
+	f2fs_bug_on(sbi, ni.blk_addr == NULL_ADDR);
 
 	if (__is_valid_data_blkaddr(ni.blk_addr) &&
 		!f2fs_is_valid_blkaddr(sbi, ni.blk_addr,
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
