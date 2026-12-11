Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44619606A68C
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=P/PrEIIu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=eXvKJr3R;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=OMmUhZZl;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EjgP4hGs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=igLcTt6bbpv4Aab2SP07TwI0bEpKcDVP4e3LBlTnGnk=; b=P/PrEIIuoBikQjFlZ/oaKjN4GY
	BmR1wnEFsYOKj8hzc1wGjwoOvjv5NWEe91mwFe896x4icBbLyhK8xIk1I//5vuA1Qzw0SfMTRG/Ni
	/M157UGz9qKH1tLc8O9f8KrKvdGxW2LkutPGVOJipnBVzOtQ+x6x3/y6N/27GqWtRTbk=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcABL-000000003ma-03Tk;
	Fri, 11 Dec 2026 23:37:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xcABJ-000000003mP-2ERb
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 23:37:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0lU6YofXcD86i0BlT5kt/jzqKKIy0emRASB1FSLjy+A=; b=eXvKJr3RPMnKPKkzNdLiUuvRij
 l8ZYkXSwhi54nxxWvPjr8uMmqsNoddfwIzDYTTN8lWZdIjYhW+ZMXjAVFcQNI77ljIDGPwom4D73G
 BMYMZqlJvIlnFocDiOC1xfhhjTiez46BndR59FmT9sYdx1ZuluUgoMgDprs4MxNSRmjw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0lU6YofXcD86i0BlT5kt/jzqKKIy0emRASB1FSLjy+A=; b=OMmUhZZliVrDaUPb41EW1lZYn2
 wx8mvOU/9MrDMeKj+eIyfCeRS/UG7YAT4kEHwJSZzJgoYOF1U6qETAvUmZNyX5xbrYHOVpN9T75SZ
 V/uKPK+lWFwb5d9l5+voV8e+SpGH21TkHfcBi9/Q9DC6vDCfyD7wwsz0o1GodPu8OleQ=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcABJ-000000005Up-0an8
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 23:37:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D22CA41426;
 Fri, 11 Dec 2026 23:37:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15E5D1F01562;
 Fri, 11 Dec 2026 23:37:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797032255;
 bh=0lU6YofXcD86i0BlT5kt/jzqKKIy0emRASB1FSLjy+A=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=EjgP4hGsLQ193d5tfeke+XgUbF0mwxr5KshBq7mmubUFrli0iu/aGinWCtI8Kr+37
 DqXAINxKvlaeNfBZ7QRT0VDnZyhrgjDFpE9UvekMON0rYsG0JhjYyEjCskVtpvTRib
 aiEDGIHODYJuF49ITCht7NUMquhRt5QxF+5M66Dbvq0XuRqWaBDjURV1xeJBHzS0R1
 uWSmHsvJk3hZWEON7zSSI0l5EjJan4q4iG3kHCHmSEtlulEPO8g+GkrqkQk/lbwI9z
 yH2ShOkvBATAHPhsKhl4iiwNsdIWcZHV2t8jrSamlHn1LZHAX7S++EvMrFDPXDkAJV
 VAWNsCvXN/umA==
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
 "linux-ext4" <linux-ext4@vger.kernel.org>,
 "linux-btrfs" <linux-btrfs@vger.kernel.org>,
 "linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
 "Eric Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Carlos Maiolino" <cem@kernel.org>, "fsverity" <fsverity@lists.linux.dev>,
 "linux-xfs" <linux-xfs@vger.kernel.org>
Date: Sat, 12 Dec 2026 00:32:11 +0100
Message-ID: <20261211233232.76047-6-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211233232.76047-1-aalbersh@kernel.org>
References: <20261211233232.76047-1-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xcABJ-000000005Up-0an8
Subject: [f2fs-dev] [PATCH v22 05/26] iomap: use fsverity_is_building() to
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

Fixes: 63e242afa466 ("iomap: introduce IOMAP_F_FSVERITY and teach writeback to handle fsverity")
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
