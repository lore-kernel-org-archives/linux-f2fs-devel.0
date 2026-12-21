Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF6F606AB2C
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:47:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ECK2+o8Q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hI1agmJY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fLdG43bJ;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEVGNTFQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6h8yvZY7VMdRNiJpeRgPbvEJ/PsglttwHcSLkJT9h1g=; b=ECK2+o8QXlZVOWlnsM1SkOL2In
	9zI9KcCEeY18jjeBSJfZNwlxHlFyW4F64pxoDzHgPUgBR7wxKoLrxyopbAxCPIAZnaBluthejNzBT
	RfCER8oOur4twbl0wjLwe/WPVPG8lTjlbmkXK/Jo052Eq3kEQXasC4x7Q/NkdAikkCZ4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfhTr-0000000080g-2aHs;
	Mon, 21 Dec 2026 17:47:27 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xfhTq-0000000080X-1yYb
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:47:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=stOIXlkgJel2gcu5JlatnsG9KGhugg4wh78NjWkYWdw=; b=hI1agmJYAT8L7dcVUDYS/9aJc+
 ZzqBTYtYAbyCNwtkx/VQJpq653bdh14B5TQe1EGgzM8XZAtj7+jXNBEZB048CO5mm6cA38YH6TG7C
 SS1fENQHsgQULtRDvDaDDp4v/aIJbozCK4JS9fqJoJAtSXX6/56dp+jk6Z8vtwy/588U=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=stOIXlkgJel2gcu5JlatnsG9KGhugg4wh78NjWkYWdw=; b=fLdG43bJzVMehdPCRfz46Tta30
 YJI2WxYJCoFK750xF4aqT+YojJ/noDl9P+TtI9TkESbY3ohiymfcxtIoV40M3tCRWnJzrISAqtDTe
 bWoIfPE/OPpmoC0Yt0IZtuBNBo19W+pI7gGIHmcRoogJxxqrw1/FhKNiGpinz92WeBXM=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfhTp-000000000Uq-0lME
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:47:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9979362778;
 Mon, 21 Dec 2026 17:47:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD0D61F008B3;
 Mon, 21 Dec 2026 17:47:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797875239;
 bh=stOIXlkgJel2gcu5JlatnsG9KGhugg4wh78NjWkYWdw=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=dEVGNTFQuMBaSAM2ywR1bdU65zlsn+9aJEiYl6u8ow5BMGkEwLSaSBpW9GKkXh6qB
 z/uXMq9lWFWY4yoZBRVCCMy6GDaXrgImJShTU28tkfLSblB5IqRlw7P8w6VtOcfxaI
 I8y3o1g/AraRbqfAhpuuxph0OKVL3e543ffmAZqUGoVevIIVxCgJmLqBbxZV436eNb
 IaB6SbtLoeUjcDqXp2eP5rbGVyigGOXv3/HeCIO9H/fwSF8pd91UdHQepwjf/OoLy9
 E387vHhEWKORAMQMf867SEUIE8t8qrtG/VpAgjSdWILPOL9z5TG7sivmh04+A42cl8
 mIOdTYsmqEymQ==
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
 "linux-ext4" <linux-ext4@vger.kernel.org>,
 "linux-btrfs" <linux-btrfs@vger.kernel.org>,
 "linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
 "Eric Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Carlos Maiolino" <cem@kernel.org>, "fsverity" <fsverity@lists.linux.dev>,
 "linux-xfs" <linux-xfs@vger.kernel.org>
Date: Mon, 21 Dec 2026 18:46:26 +0100
Message-ID: <20261221174645.47242-9-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221174645.47242-1-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfhTp-000000000Uq-0lME
Subject: [f2fs-dev] [PATCH v23 08/27] iomap: zero uninitialized region
 marked uptodate
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Andrey Albershteyn via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: david@fromorbit.com, Christian Brauner <brauner@kernel.org>,
 Andrey Albershteyn <aalbersh@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The hole after fsverity descriptor indicates end of the fsverity
metadata region. The hole could land in the same folio if filesystem
block size is smaller than the PAGE_SIZE. The folios containing
descriptor are not exposed to the userspace, only merkle tree could be
copied with FS_VERITY_METADATA_TYPE_MERKLE_TREE ioctl().

However, these folios could be read by ioctl() to provide user with
merkle tree and fsverity descriptor. Let's always zero this region in
case it is accidentally exposed. It doesn't make much sense to mark
uninitialized memory as uptodate anyway.

Fixes: 1d140731753a ("iomap: teach iomap to read files with fsverity")
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/iomap/buffered-io.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index 9fb75bb025e3..469f66bec1bd 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -606,6 +606,8 @@ static int iomap_read_folio_iter(struct iomap_iter *iter,
 			if (ctx->vi)
 				fsverity_fill_zerohash(folio, poff, plen,
 						       ctx->vi);
+			else
+				folio_zero_range(folio, poff, plen);
 			iomap_set_range_uptodate(folio, poff, plen);
 		} else if (iomap_block_needs_zeroing(iter, pos)) {
 			/* zero post-eof blocks as the page may be mapped */
-- 
2.54.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
