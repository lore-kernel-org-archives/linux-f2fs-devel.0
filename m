Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD03E606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 22:32:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PI9bHFeg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=atnIb4G4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=SjdtAk8U;
	dkim=neutral header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GGPeMXio
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-ID:Mime-Version:Date:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xiu7myIz4b6aM4UzWIBTTvby5/fWZoLoyaOgCsAaRAM=; b=PI9bHFeg/EsenL9jBVsts1OHu5
	RWkc91HcYHHnF9mgyMm4uyPcfqiHjlkjv/ppGl4tCTR0TjEBehDUIrfS0VN+iZCkYjzu6xG20OT2i
	xaPZsE9JLcDC4TiXB8ZtbtLTw6FY/Dw9pjsR1OmjLtXRK0+NYSv5j3P/tIm3HN5If8LQ=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbmgC-0000000061E-2jfH;
	Thu, 10 Dec 2026 22:32:00 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1) (envelope-from
 <3ZRobawsKAGYdLERKOIPZMRKSSKPI.GSQ@flex--zhangkelvin.bounces.google.com>)
 id 1xbmgA-00000000617-3MXx
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 22:31:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:From:Subject:Message-ID:
 Mime-Version:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gkK1+W+Z5nhjVAAYadynAOy9e4NR71SkSILUDIYxpG0=; b=atnIb4G4xkemwuu07q2dbj53BS
 VvCtCRO2goRfCJDMiuOYr+nEyg9VtuYcK0Bv17rLMB2lrHa2Rm6C3MdUrdqgkuzXHYR3bFvOHG6Fo
 dDXnFI7l/Fu9BGkrgczJbftV2304lz4xFtEK395ookITgcazMFOWf2e67VUzFVW9HImQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:From:Subject:Message-ID:Mime-Version:Date:Sender:
 Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
 :Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gkK1+W+Z5nhjVAAYadynAOy9e4NR71SkSILUDIYxpG0=; b=SjdtAk8UybG92gCqdxoTxep/jh
 Xyh8h1wp3cHJnEqdDBCmY1DfpNmd8Sbdz6vpyyDK+FisMwrbZlc4JWabqJrz0UAMg2SZPeEsCQ7WT
 JRQrA2luOWB+ho/tG1lY9iVCnufB6U+rYNGGfcgsEZgh0neiRSK/L79feEPGmkWbuRmo=;
Received: from mail-ua1-f71.google.com ([209.85.222.71])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbmgA-0000000008O-1j1R
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 22:31:58 +0000
Received: by mail-ua1-f71.google.com with SMTP id
 a1e0cc1a2514c-9806756ea40so173112241.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 14:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796941912; x=1797546712;
 darn=lists.sourceforge.net; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gkK1+W+Z5nhjVAAYadynAOy9e4NR71SkSILUDIYxpG0=;
 b=GGPeMXioOYWZlSB5camVXcTuyx4Lpeh28ksiK9aZI8tNn0Xoi5bffjfWUWmIPawX7s
 X5T92ASIzKqy53unc7aFW9EKIgWvKqnu1429ACB4KLQzHgJWSyBs55AT5dvo13feXsYL
 mmDqWZegl84tCsDh70W5wr0OmZNU+SAqW/q8Acg+HtgFQGL5jVZ5tcx8yBOSNISkGjtS
 AROD3+8OJMF8IsEGeSAFF1tHi5xg7VWzEJYuGEkJyu9YdeqDu7ghKa05KHX1qRY8yQSB
 C0HjyzKkrO0kbnE7krTuBscExWzZrb9qfuFsT6+R+ses1d4CuLGmABkPHdeGd35NCVFu
 Q1Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796941912; x=1797546712;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gkK1+W+Z5nhjVAAYadynAOy9e4NR71SkSILUDIYxpG0=;
 b=HZ4DICvgrFNSqYPrsuCJHKSfH0QzKlVmaYHsDSOunlK14HqaLXEHU12zm/2hbA6WWn
 YtOvd2F7N4ZZx1mBxvKUh4VWQ6hYOfW61NheYjqpyzsYAEXp6q9YXnP36d7sXgkE8baq
 K+8CEwfnJTDXtqGjHH4bneKBmqAegnBM8BdjNBrcuEYAggg73zohfXYv72puoQyDqzFA
 JlNKpxDu2E1wtVnseitTjpN2wX0EadddsBVuahuaJhDCICuhI92cs+i2aRBVGznLCO2P
 kVxoVXLBR3v4fcSav3Etpgx/0tVD3w4uV1QHd4aJQkLyyHalb9up5qpbE76h10l7ij2D
 BfHw==
X-Forwarded-Encrypted: i=1;
 AL+hErHaZN3ubQc10kwE3QQzSlM67iHAr8NBnr2aNNLJPqDLIA6g6cOD1D3TqOdvrrQ7twP4Q7eQP4HZ/9Y+IE8aB8VX@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHp5J7lZFyjp781Pv+c3ItkufpoOra50ziAF0mcIN3+SeF6BS6g
 N9jWOcsu+VV1ZrT63QAf2lAf2vHDFgIToyZGuJ9mMoyHnbPYKbYPMX2pvmU2ElNLj4MhxIJo1wg
 NnptqQ9IMIHAfLczco4wjt64PCw==
X-Received: from dycmo5.prod.google.com ([2002:a05:693c:26c5:b0:36a:1f25:64f4])
 (user=zhangkelvin job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:4312:b0:389:cb97:4b9b with SMTP id
 5a478bee46e88-389e34ca821mr471148eec.5.1796938341753; 
 Thu, 10 Dec 2026 13:32:21 -0800 (PST)
Date: Thu, 10 Dec 2026 13:32:19 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210213219.489972-1-zhangkelvin@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Spam-Score: -7.6 (-------)
X-Headers-End: 1xbmgA-0000000008O-1j1R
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
