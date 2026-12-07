Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98372606A321
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:11:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=NK1HBZKA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=g64NF6n7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=LZ/DcvnT;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DTbf/6NI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ShJdNsmKjEIyVY77mVdTz0rbbUsfoGnB/mPkuhoW9Ec=; b=NK1HBZKA7tGqS1ZT9C+R7/BDKQ
	vfJLjHamfweR29olKwc8HWrudbmURF5QFMQ7DoZTUyyzHX4VyKtirb12j9uLPPcf4G++vifPYguy1
	DQCup8/W2dCHjXprkGSXy6Rgi/hZU4dvX4RYgB1i2diBeESgy40RzndrqkFMLvd9ozDQ=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xacFA-000000004ZS-1OX2;
	Mon, 07 Dec 2026 17:11:16 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xacF8-000000004ZI-2cFf
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 17:11:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=S7hzN1/P/YHSbbG8pQDQ9kwI4886OHkL9gaBtWgxyQg=; b=g64NF6n73H2yzocXjKSjL0X3Ah
 do2MGhZvK5rvHyPEahHCdpXwNAvp0pMhD10ZKoUfM4XLfnlR+blYMvUFIuUWtMpsccCG7zdIx8ZcG
 x+MQTfgy9Ucx9YnVK2uvOWrOAwRymP89wBEHC+iis3SugsQe2dK0YpLhvCWKaTmGb8pc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=S7hzN1/P/YHSbbG8pQDQ9kwI4886OHkL9gaBtWgxyQg=; b=LZ/DcvnTdDeVj8U/ke9ns2wftn
 dAb3zHPmk23ILxy8/yAtWImZqon2yuugWfnf1jJXjReubs+3e3QWVgV3NuPpdP3cqSgadMTfuAUFN
 RWjrq4f3SjwbgnVyweq0E1lwSU0aQr/q7VuxCGk6YomcL3m9KURavfTEPWOMkG7AYoR4=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xacF7-000000001yW-0D4a
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 17:11:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BC34143D2B;
 Mon,  7 Dec 2026 17:11:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E4831F00936;
 Mon,  7 Dec 2026 17:11:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796663467;
 bh=S7hzN1/P/YHSbbG8pQDQ9kwI4886OHkL9gaBtWgxyQg=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=DTbf/6NIyB5SYraFhDUh6elXkuX9N9RFA5hx1sKtAbGVLWdhTeVKQAKBkaAte68k9
 BA9z+659I4rZzR4WwjIqTC0j0kpGQyXBisRej+70WLJzVZm4lwGawL3vvR5FwScYDv
 h7/Ctsh8H3/AOdsQyV/ULS/QtRakyqeCNQ2Msrg+X3UTDm+7WtcBJZXkvDmo2bvqiY
 hAhRinLNzhx37OEYP4m7II9FkWJqz7SBPPZKv8945hxAZCXznagi95vSKhNjsnHgxf
 UeACBzA+Vco9qOlBao1ub8FnA7EKGggz0S+m1Aj/6v7xtNStvGUvHL7SUhtw3qMOp9
 8X/xZrbdmZDMA==
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
 "linux-ext4" <linux-ext4@vger.kernel.org>,
 "linux-btrfs" <linux-btrfs@vger.kernel.org>,
 "linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
 "Eric Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Carlos Maiolino" <cem@kernel.org>, "fsverity" <fsverity@lists.linux.dev>,
 "linux-xfs" <linux-xfs@vger.kernel.org>
Date: Mon,  7 Dec 2026 18:10:11 +0100
Message-ID: <20261207171031.147822-5-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207171031.147822-1-aalbersh@kernel.org>
References: <20261207171031.147822-1-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xacF7-000000001yW-0D4a
Subject: [f2fs-dev] [PATCH v21 04/23] iomap: use fsverity_is_building() to
 check for fsverity IO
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

Recently, inode gained new I_VERITY_BUILDING flag. This flag indicates
that inode is undergoing fsverity metadata construction. Previously, it
was indicated by stale iomap flag on the IO, now we can check the inode
instead.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 fs/iomap/buffered-io.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index 5d789655b860..9fb75bb025e3 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -1951,16 +1951,13 @@ static int iomap_writeback_range(struct iomap_writepage_ctx *wpc,
  * i_size, adjust end_pos and zero all data beyond i_size. Don't skip fsverity
  * folios as those are beyond i_size.
  */
-static bool iomap_writeback_handle_eof(struct folio *folio,
-		struct iomap_writepage_ctx *wpc, u64 *end_pos)
+static bool iomap_writeback_handle_eof(struct folio *folio, struct inode *inode,
+		u64 *end_pos)
 {
-	struct inode *inode = wpc->inode;
 	u64 isize = i_size_read(inode);
 
-	if (wpc->iomap.flags & IOMAP_F_FSVERITY) {
-		WARN_ON_ONCE(folio_pos(folio) < isize);
+	if (fsverity_is_building(inode) && folio_pos(folio) >= isize)
 		return true;
-	}
 
 	if (*end_pos > isize) {
 		size_t poff = offset_in_folio(folio, isize);
@@ -2027,7 +2024,7 @@ int iomap_writeback_folio(struct iomap_writepage_ctx *wpc, struct folio *folio)
 
 	trace_iomap_writeback_folio(inode, pos, folio_size(folio));
 
-	if (!iomap_writeback_handle_eof(folio, wpc, &end_pos))
+	if (!iomap_writeback_handle_eof(folio, inode, &end_pos))
 		return 0;
 	WARN_ON_ONCE(end_pos <= pos);
 
-- 
2.54.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
