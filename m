Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B44C606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 23 Dec 2026 11:31:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=U4oRmB/7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=SA6HCB1K;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=N4UwY4Ai;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oEQXPuaZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-Id:MIME-Version:Date:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ajDHWLE9HOZXgi4g2Nb6E8WzWkr0ewkHt/AN173EXao=; b=U4oRmB/73zmkkRr3UpNTsnHgea
	A39ImsZgNllnf/QXORtdglNPRaKKLanXnQd+LlaqMFIIr5oDqew+WBuPSoAQWYptQxvQvPPQJDY3g
	GDw9muymwxxFKQHpX8DUMNSbtAu8UDZPH3BxDoicbVvCq/OEbQySoep9wS7fyE6KfPDU=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xgKZK-000000001vz-1zn5;
	Wed, 23 Dec 2026 11:31:42 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <devnull+daejun7.park.samsung.com@kernel.org>)
 id 1xgKZF-000000001vT-0dSF
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 11:31:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Reply-To:Cc:To:Message-Id
 :Content-Type:MIME-Version:Subject:Date:From:Sender:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wb/XZ0030dhlzXe4HPEb7h3fbd/3ILNq/7HNyIcYx4w=; b=SA6HCB1KNoS+CuLcqDXpqEP1io
 35C78PVnCG1Mba2LU6zOOtX2OO6V1VI6qp8aWhGOVnS8/TYJQVhd3ESBry7r6MDZ93pDDzTTs+2hk
 JvKpCOI78xmYxrJuTV5wy23TdppP4O92/DSlXTtc0AAwtXhXfIw9W8KYz7/XIflZeVHY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Reply-To:Cc:To:Message-Id:Content-Type:
 MIME-Version:Subject:Date:From:Sender:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wb/XZ0030dhlzXe4HPEb7h3fbd/3ILNq/7HNyIcYx4w=; b=N4UwY4AipyDNDkveoN8Yet2YUg
 ePzgCyBhzISwdGt5W9dTjGOSdomXQJ/rSIAqs/GX5q5xAYmhcUlA/zTprQdi7EO5WjaXcUgwIQMDj
 DJngXxjlve6I7EccC/EDM++yid6VKOKnh1Uc+8oUlY4UFH5NdBsKrV2fVEujwF+RlDDY=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgKZD-0000000045m-1GgW
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 11:31:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9D45A60239;
 Wed, 23 Dec 2026 11:31:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798025489;
 b=Qr5FzIehcZg3PuEUh72fW+5vweV6Okh+xKKShjCkyjGWTZQ653EhJQuNGmk/GhplKgcl
 bNcw+h1j8wdQWqS7OggnmExdv2uTGCqLYSroppNA4SVbZ/JaRC9/OXg/SHXJE4S2NeBd4
 7r7N59SG5cMpHIt+76Y5Og5rMux+9I2N11c+B0nGUco7i1cJgzkigpXkSmMeFx0V51Bd+
 SbZpqf0tFH6HNdh5hHEnp/ZPihRfLFl5WqBrZr7yTpgz8aYsH8sdJT0HH13Ge9+E6Uy8p
 67pgtUEx7KOOo/IJVdv3mU4wR4aG1t3y4dsUei37W93KdRwF5fxzWAbEp0K4Np8zliQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798025489;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
 Content-Transfer-Encoding;
 bh=wb/XZ0030dhlzXe4HPEb7h3fbd/3ILNq/7HNyIcYx4w=;
 b=dNb0lu8Ygr3DEFs5okuKmH6vL+rLfqIjYgdyx1Z/Pmf3VX3TYOAXa6qxJ39J5JD9/wJE
 ukFD80MGf++0BizqZleq0WqHbBovihwURao5EuBgvV5yeSgKNRlaM0ZVw7GY8EVMguN2r
 1rP9j4iOy+7hNyC5q1hHjIk0K4iNQ2U2ybJduEBsNV53h9JpE+Hi93YLi8PUX3pkFllly
 DydYqGXXPZmc26fflXlix6P+ovqS8dsKUuXd54zxL+T7jOVrp2u5LGHKSVdbCYI9L8wvH
 8oeDoi0Kf+wD7ihxV5CHwjy7N6p409uLMGWW5juuQbiz9Jj8UesSJseS7RT6VhnyUOg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id D267D1F000D9;
 Wed, 23 Dec 2026 11:31:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798025489;
 bh=wb/XZ0030dhlzXe4HPEb7h3fbd/3ILNq/7HNyIcYx4w=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=oEQXPuaZxuQSmg+8PBPZEJjRM5STiODxN7/x1rIl9TTg9o/0MG3B0Y6Imq5o9q4hL
 Rrck+vU5CfrfwifRkLnloDGzQnvQ2UHluQeBkyvZALvp8edkfUgrj18/pZXEhok7Aw
 hhk0QZm5wDQMs46Ou0hU2UeB8t5nr0f0a5ezojvdiQh0fDkBRcyZxRxW6rJ0enK5A0
 fc+qjMcv8y6jmsPxnuZwr77cDb5NxDi/8yWFyrq3bl6MnKEJZ/MWqL4CwyiNFKZmId
 fXeiYSV4/LYw5wRKtud+lRIwb2kDwUMje6J5+jAmFRisjQ+AA+Nds9wgkRh/QL/tdX
 rTO9v9MTu9E5A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 2D17756F55;
 Wed, 23 Dec 2026 11:31:28 +0000 (UTC)
Date: Wed, 23 Dec 2026 20:31:28 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261223-f2fs-shrink-rotate-v1-1-10d349fe96d3@samsung.com>
X-B4-Tracking: v=1; b=H4sIAA+xK2sC/x3MzQpAUBBA4VfRrE0x/uJVZHExl0ldmpGUvLub5
 bc45wFjFTbokgeULzHZQ0SeJjCtLiyMMkcDZVTnRAV68oa2qoQNdT/dyUjt6OaqyerSVxDDQ9n
 L/U/74X0/8Vnt7WQAAAA=
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798025487; l=2159;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=9/ntBytpT7DhMV8tLqEWxWBMg3LCsjXT7GeJcJg0sq0=;
 b=pZ28JCKd7tQZXRNQJX88kEFylan958PSwciLhA37V6sAUaBP8tjKmISo/4xBxqhnDoo9/3rth
 dptE+Jih4wYBAJHLrLOeT6LmGuhX3rCLq+p/0Scuxn/9OxgsdH5ZRQ7
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgKZD-0000000045m-1GgW
Subject: [f2fs-dev] [PATCH] f2fs: cache: rotate busy entries in the shrinker
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Daejun Park via B4 Relay via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: daejun7.park@samsung.com
Cc: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, Wenjie Qi <qiwenjie@xiaomi.com>,
 pdaejun@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daejun Park <daejun7.park@samsung.com>

f2fs_do_shrink_cache() leaves dirty, writeback, locked and in-use entries
at the head of the LRU list, but counts them as scanned. A call usually
scans 128 entries. Once 128 busy entries are at the head, every call
looks at the same ones and frees nothing.

Inode blocks of regular files are normally written only by fsync or a
checkpoint. In a guest with 1.5 GiB of memory and no swap, 1000 new files
were enough. Repeated reads of a file with 280,000 direct node blocks
then grew the node cache to 1.1 GiB. A program that needed 700 MiB was
OOM-killed.

Move busy entries to the tail, as is already done for referenced entries.
The same program then completes.

Fixes: fe1c66b4a6e1 ("f2fs: cache: introduce shrinker")
Cc: stable@vger.kernel.org
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
35 seconds of reads, then the 700 MiB program, on v7.4-rc1 with the f2fs
files of the dev branch:

  1000 new files, sequential reads: OOM in 3 of 3 runs, 0 of 4 patched
   200 new files, random reads:     OOM in 3 of 3 runs, 0 of 3 patched

A checkpoint 59 to 81 seconds after the start ended the state in two
longer runs without the patch.
---
 fs/f2fs/cache.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/fs/f2fs/cache.c b/fs/f2fs/cache.c
index 5804691e3..6c0b52736 100644
--- a/fs/f2fs/cache.c
+++ b/fs/f2fs/cache.c
@@ -623,13 +623,14 @@ static unsigned long f2fs_do_shrink_cache(struct f2fs_cached_block_list *cache,
 			continue;
 		}
 
+		/* Rotate busy entries too, to reach clean ones behind them */
 		if (f2fs_cache_test_dirty(entry) ||
 		    f2fs_cache_test_writeback(entry) ||
-		    f2fs_cache_test_locked(entry))
-			continue;
-
-		if (f2fs_cache_refcount(entry) != 1)
+		    f2fs_cache_test_locked(entry) ||
+		    f2fs_cache_refcount(entry) != 1) {
+			list_move_tail(&entry->list, &cache->lru_list);
 			continue;
+		}
 
 		list_move_tail(&entry->list, &dispose_list);
 	}

---
base-commit: 7b9e3243d8c3b553e14c283d111f274308f8975a
change-id: 20261223-f2fs-shrink-rotate-29bad57064f5

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
