Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C1A8606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 21:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=RJPkM2cc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QLF+2VoI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=dupi7VfW;
	dkim=neutral header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bULu2RSe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-ID:Mime-Version:Date:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xiu7myIz4b6aM4UzWIBTTvby5/fWZoLoyaOgCsAaRAM=; b=RJPkM2ccekxds5wDngzn5r0oQG
	7Mr/Fj7wJQ/q49/RXkQP1muxwkGB/FPwYR+/pQ49Uvu2UgTjMsTRmAlLvw2XdB+2Ffn7llZpMyqeQ
	gRD1KkYDM7rHNpbwLN/ww7XjtkQvc8XK2iIyOaPgu9KqNlgvZFoS8/wK79F2UrZnaXeU=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbm6q-000000005AP-3WCo;
	Thu, 10 Dec 2026 21:55:28 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1) (envelope-from
 <3fBgbawsKAHkweXkdhbisfkdlldib.Zlj@flex--zhangkelvin.bounces.google.com>)
 id 1xbm6d-000000005AD-3tao
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 21:55:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:From:Subject:Message-ID:
 Mime-Version:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gkK1+W+Z5nhjVAAYadynAOy9e4NR71SkSILUDIYxpG0=; b=QLF+2VoISZyZA7hO5sx/iv7T1B
 ihGBjok4V1u1s/AX/r4jsCJoF6VQGkzoYbjK/iDJFioHf64jEdeL2am5E7b8hQEfSiBcxtxXBaJLt
 OQIUiiQ+SUg+CmV4mYS0UiIY+zRpiyH4nHsoQ/a4nIGC6W6tGEI4W6YtSQ5/EIskOiKg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:From:Subject:Message-ID:Mime-Version:Date:Sender:
 Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
 :Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gkK1+W+Z5nhjVAAYadynAOy9e4NR71SkSILUDIYxpG0=; b=dupi7VfWWskiG7i+sPCojJP2I1
 0FPFu2X/ppxKK9wwaSca5AyiiIbN9JR+kwK/R4R7dCXyX4aJBKfVBt63gWMBP9sbTTeNJecVlA3c+
 Vtl9EFTbRtyLss7I8KGuLxuJifUlRvheRQkP0xijqPoZvspYNdseFaewIvlpqNg06cRw=;
Received: from mail-dy1-f199.google.com ([74.125.82.199])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbm6b-000000006xi-1Vjp
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 21:55:15 +0000
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-38751f8cc15so65088eec.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 13:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796939708; x=1797544508;
 darn=lists.sourceforge.net; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gkK1+W+Z5nhjVAAYadynAOy9e4NR71SkSILUDIYxpG0=;
 b=bULu2RSe60qTPdT5boWh3VAlj1yHqQkJ1EdyFr56CxuZierByIkhQ9YjW+5E1oBt2U
 Idk9fkKR8dVG9mlTUlhlaAzjBQGZWkO1UPZLbaEavSb1A/xs06NXGKfPzyjEf68d9Zen
 Szz4xXcwcjy2Xd+uCYEmfdU3dOQ88aq9DJNHu+gL7i8jYEH/VQz69cCwXoc6/gecBtNe
 qkTkTXgPm8f3NgUsZMeY6z7AkmdX10I+jZkQ896uGUW4wiUVhtUloLV0RCXWNaDBgSuC
 BgjISeEEa0CbrGc+O+E1yPdDQ/dfY1zD8K/5JH5sg26OxRF8bJUcC+lawbtM1Zw/l6T9
 sbjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796939708; x=1797544508;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gkK1+W+Z5nhjVAAYadynAOy9e4NR71SkSILUDIYxpG0=;
 b=Sj5M0Bbq8e7I47QEJbD7+ZEtpaXb7s9JwE+KhgNWxUPlPHtOU1o3fCAChFYFqbYnV9
 7I5VMsRdGiIKazjhAvkg0uy0KXdV73hKiajl3jMhAuK0jQcKXOPWCdhSehsMqtUHs1K+
 hytfUTvPZ8m8dwi0raKkMxpg4j3ONKQdpRpwtgsGhFpYUFl1jQavwEFFFSXUgF8xlHNc
 qOsrPppf93cDBDfgLIFIqmA+tr33nO3Vh/x8PKiKVkqP+BBm6s2HXSoyDvpYUG5EJEvA
 KOGzVqpEfNTsq7BXE9mbL6Y5nf1Ts5Ab/LTB59axVus9AC/vlo/QJa0r9tqy9fxo9mma
 eFyQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG7iKvK51d+GvBT4Ee9tesZf99T1VX/9DdK80vaEzEQhPxP0nydT9rFy8dQ5qzUnTxksZHRmbu4tO+Hv+r21mld@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHd/5iF+KgjDim75E7oKuVwq671N5W+nq9Xa5ZOx1RV62xB32Dj
 jP4eIIbE9/lEa6OPoJNdahSA1ofjwZnjjuliWcUuVILzV5bQf6HBetDYtptRU670aVfZnRcHdoU
 snk4+94prSnxGEkgSISv3iBq1gw==
X-Received: from dlgj28-n2.prod.google.com
 ([2002:a05:7023:e5c:20b0:1b6:14b1:ede])
 (user=zhangkelvin job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:4313:b0:387:4975:eb1a with SMTP id
 5a478bee46e88-389e36722d4mr478940eec.29.1796937852246; 
 Thu, 10 Dec 2026 13:24:12 -0800 (PST)
Date: Thu, 10 Dec 2026 13:24:07 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210212407.443691-1-zhangkelvin@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Spam-Score: -7.6 (-------)
X-Headers-End: 1xbm6b-000000006xi-1Vjp
Subject: [f2fs-dev] [PATCH] f2fs: cache: mark cached block allocations as
 __GFP_RECLAIMABLE
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Kelvin Zhang via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Kelvin Zhang <zhangkelvin@google.com>
Cc: Kelvin Zhang <zhangkelvin@google.com>, Daeho Jeong <daehojeong@google.com>,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

f2fs_create_cache() allocates struct f2fs_cached_block and its block
data buffer with GFP_NOFS, placing them in unreclaimable kmalloc slabs
(such as kmalloc-16k on 16KB-block filesystems). Because cached blocks
are already reclaimed on demand by f2fs_shrink_cache() via
f2fs_shrink_scan(), omitting __GFP_RECLAIMABLE mixes reclaimable cache
objects into unmovable slabs and pageblocks, inflates SUnreclaim, and
undercounts MemAvailable.

Pass __GFP_RECLAIMABLE in f2fs_create_cache() (and use gfp_t for flags)
so both allocations are served from kmalloc-rcl-* caches and accounted
under SReclaimable, matching the SLAB_RECLAIM_ACCOUNT slabs used by
f2fs_kmem_cache_create().

On an arm64 Android device with 16KB pages and 16KB F2FS blocks, this
moves >98% of 16KB kmalloc allocations (~423 MiB, ~27k objects) from
kmalloc-16k to kmalloc-rcl-16k, shifting them from SUnreclaim to
SReclaimable.

Fixes: 4e80250bcfbc ("f2fs: cache: implement metadata cache")
Assisted-by: Gemini
Signed-off-by: Kelvin Zhang <zhangkelvin@google.com>
---
 fs/f2fs/cache.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/f2fs/cache.c b/fs/f2fs/cache.c
index 6cac7662fc1a..e53cd95979f5 100644
--- a/fs/f2fs/cache.c
+++ b/fs/f2fs/cache.c
@@ -197,7 +197,7 @@ static struct f2fs_cached_block *f2fs_create_cache(
 {
 	struct f2fs_sb_info *sbi = cache->sbi;
 	struct f2fs_cached_block *entry;
-	unsigned int flags = GFP_NOFS;
+	gfp_t flags = GFP_NOFS | __GFP_RECLAIMABLE;
 
 	if (index == ULONG_MAX)
 		return ERR_PTR(-ERANGE);

base-commit: 029b14ff22f28fddba992d58a216d30bda45586a
-- 
2.56.1.987.g2ec0ab4260-goog



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
