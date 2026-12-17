Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43908606A32D
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=km4f9VxJ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=P5ibp4zc;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=C/7COW6C;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h69xX/Gv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2H3E3XRJihNHpiJb+GvLav01IDhaKhR5rssmBQ5SLWs=; b=km4f9VxJx1AE+A5rSnDl4ZbVr+
	AzQrM3ZV5fb+/RzqOKz7vXs7xaIH58jEYALBh84r8RKDU5BItlEHgcqAx/rD7pLOoLEo5Otu1ucfK
	NrocNKuCR1lxt2F4ryNTWCxGU4U43hT624uyfR+YYKPu09p2rAkNr8eeNghBvvSGIRtI=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xe9az-0000000043e-07Cm;
	Thu, 17 Dec 2026 11:24:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xe9ay-0000000043W-0Z9g
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 11:24:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wNT92vSImrLdUe+7WIGo2yfxhX7rd7VGHBdMihzYYW8=; b=P5ibp4zcKV+K7J79ixJGKcq4AC
 65Nir/H2Feg1SXo8p7yIKoYhxfN2Y6JJXtQNWHg4F8PRyOXIGAL5JyJEpuw3plgTICHx5R4ITQScX
 UGVE32LjWymyTKkY74yBn20DiG2rvMuB40e3as8GjdyLmF9a3325wUyJod8dXS7iNK7g=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wNT92vSImrLdUe+7WIGo2yfxhX7rd7VGHBdMihzYYW8=; b=C/7COW6C6dysKluYmk2NevnR+Y
 EsWn7rchcLiWSvI7++66gITTL8oWguvJiwRPxujdlbLTuVkBBl+Rm5vakcb0oCjKhR3HHXga8nI8+
 KNp5qErcNCwtmaopfNAIvKh8NWtaFKM/WiBd2nqnTABd1DoYm1nlKdyS/dsx0IpP3hjA=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xe9ax-0000000078v-2kJN
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 11:24:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0A38B6214D
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 17 Dec 2026 11:24:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 033E21F01568;
 Thu, 17 Dec 2026 11:24:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797506657;
 bh=wNT92vSImrLdUe+7WIGo2yfxhX7rd7VGHBdMihzYYW8=;
 h=From:To:Cc:Subject:Date;
 b=h69xX/Gv/0jasrGH1UFhV5IEYFWnGHMvf9xYGMUTq4aj01ZqBIg0iGmD0r1m6N8CR
 ilOkfzwBleu7Vly2YNnUypRLo39EeDEiQ5v9NUW7DL77UdxIqE7QtE92G+sWmkPMdr
 WEMu6U6meGL+qFJKkW7FtM+WN6WJ2ZzYnKn8QOfg2tVxPeJhBXIeR3lgD6TnR9BNhB
 skUlDxkkqXWi0tZiSu0rYDczTnULdjTDxcSKXR7OgYHd6yXQcBFqAucYuQh8OUKoMu
 aJLPQktgT+HSSO/Ylu1LKoxb96aJSIH1Do76uDOR3y+6prpkjE+XooR/uguJ3diGLT
 adASf5mrymSPw==
To: jaegeuk@kernel.org
Date: Thu, 17 Dec 2026 11:24:11 +0000
Message-ID: <20261217112410.3621073-2-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xe9ax-0000000078v-2kJN
Subject: [f2fs-dev] [PATCH] f2fs: drop data area in folio.private layout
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

After we use metadata cache to cache compressed block data, we
no long reuse folio.private to store compressed inode number,
instead we use struct f2fs_cached_block.ino to store it, let's
drop comments on folio.private layout.

Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/f2fs.h | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index 8d5ecee0ee86..cdc603ff8c0a 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -1638,12 +1638,11 @@ static inline void f2fs_clear_bit(unsigned int nr, char *addr);
  * Layout of f2fs folio->private:
  *
  * Layout A: lowest bit should be 1
- * | bit0 = 1 | bit1 | bit2 | ... | bit MAX | private data .... |
+ * | bit0 = 1 | bit1 | bit2 | ... | bit MAX-1 |
  * bit 0	F2FS_FOLIO_PRIVATE_NOT_POINTER
  * bit 1	F2FS_FOLIO_PRIVATE_ONGOING_MIGRATION
  * bit 2	F2FS_FOLIO_PRIVATE_REF_RESOURCE
  * bit 3	F2FS_FOLIO_PRIVATE_ATOMIC_WRITE
- * bit 4-	f2fs private data
  *
  * Layout B: lowest bit should be 0
  * folio->private is a wrapped pointer.
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
