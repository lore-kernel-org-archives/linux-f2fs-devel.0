Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E374606A697
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=GUlSjyMy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CRsIq9Pq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=P2p+1djm;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Opi7MRHc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pOtcLaf5A8s1QbbvAhpB8NJtzdJrt8+RM4tzSjz1yCQ=; b=GUlSjyMy2FVFt66xxhKayZkUxA
	YZCsgSRm+JDVPY8itE2iZH+ptbtDn5tZc0vMkbUyWVnSFr4oxXBrHSFj9Cm6+I3dGVYYjDa1QEKpd
	/xCW3E5SFScDqjmvJu2uXAybaR3MXgQOyhPNSU4RQ+/4NlhLCPZW0i9SU3a44b3LvxlI=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcABx-000000006UM-0xHf;
	Fri, 11 Dec 2026 23:38:21 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xcABb-000000006Ry-3oM9
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 23:37:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=n19FJYGKihcUE1j+YI5+2pMUyJG+kj+VA+8IezoUXX0=; b=CRsIq9PqFb6xgCAOsg/sW2v5Pp
 LVBm/tvfRnu6EBVVoEEywKmhk6EHHlK+NM5FRAWFLriu/IK66jDc6Z+eM/FVdtt8IigjcTGzn7AmG
 8zelEH08KDZCjJB+O4wlh4qbw60xptq3uvygW1BEryvROJhvT4PuZM2SwyW6PjvSkjZo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=n19FJYGKihcUE1j+YI5+2pMUyJG+kj+VA+8IezoUXX0=; b=P2p+1djm/GCohJREQvNdhCx1pD
 gMBG/ie0/MzZvSZyP05bjXV/OgOdUzKI4CGf0WNzl5jxD/HrpulqyTL4enqrixXqyLhNS7p1/N5rQ
 jUZqruexEzR7kZdNbHfPI40quQczBdP+OWlEQkn/+PV05JXeDLePwOT6dsYDjUKLfNm8=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcABW-000000005Vi-1Vga
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 23:37:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C812D61F81;
 Fri, 11 Dec 2026 23:37:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA3D41F0156B;
 Fri, 11 Dec 2026 23:37:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797032268;
 bh=n19FJYGKihcUE1j+YI5+2pMUyJG+kj+VA+8IezoUXX0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Opi7MRHckJgzrtdtueSNHlW2tnxJfkzd9PHt/Uicqw1iOjRUpQ1D+O4pDqsa6ncV5
 qSawOkph7NOgt23QjICcsijBIPGtKEbBbY49k79Q6QiIbrp8M/vlImXQthjBzZEXCq
 AccCdjYgw6KVS59Yku0BEMl3MBN8HlVjZQL2DRT7mpFg1vh6gWSHu+U+rj9iayxEfA
 9gD+lJ8VqZvd8DJodlNqFfEStWXRSo+WZiGjzKdvx1BkBSDwbBKUHWHKslZ54wOwDX
 nrLf/9aqxcqzlV1ezo5YKPEpWKdIRph+wCCuKkSZatOwsOKYKlu/SU5mfhYH+RRpkV
 itmmERtuc/Aow==
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
 "linux-ext4" <linux-ext4@vger.kernel.org>,
 "linux-btrfs" <linux-btrfs@vger.kernel.org>,
 "linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
 "Eric Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Carlos Maiolino" <cem@kernel.org>, "fsverity" <fsverity@lists.linux.dev>,
 "linux-xfs" <linux-xfs@vger.kernel.org>
Date: Sat, 12 Dec 2026 00:32:15 +0100
Message-ID: <20261211233232.76047-10-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211233232.76047-1-aalbersh@kernel.org>
References: <20261211233232.76047-1-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcABW-000000005Vi-1Vga
Subject: [f2fs-dev] [PATCH v22 09/26] iomap: zero uninitialized region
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
