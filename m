Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B76606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 12 Dec 2026 10:23:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lbLDvy6s;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=YkzHWNKu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Qc8lQAZ1;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnTgk72f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MaxsAiRhUbR95kE1b6yLtOdZJfuN/jOPE3XZLFwyK1k=; b=lbLDvy6sdpk9Ms86JWDRJdf/hu
	96/EWQlAKM8kSU8tgymuxyKZMQ/Qt5T+IUNcYbgppuTp1gmXUkpzHxbiiZys5y0Thkc4FbdUnkinx
	TN97wfqMq+W2+3iBvMs3eCtMrxdIjPurTuSTMRCY0LD81sLU/eQ10KtrM9dbeD/qm4p0=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcKGG-000000002rw-2lg1;
	Sat, 12 Dec 2026 10:23:28 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xcKGG-000000002ro-1RYg
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 10:23:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AhoDVssUlpoCZRBjM/ReP44EPb4wqtQAZv6SgGlMhq4=; b=YkzHWNKuFEo2kZlCY4sm6Xciql
 y5pbUyX1KVZMWSbAhYRWjMXjgvQZVVrmJcxxdIF8NhTYyCHhu8wATQGX3bcF64JpOu9NFIPJEBDgL
 0m+XXH6AZRZOgYCd9boNuGRz2f3HqoZ+8F3ov51Ja0nsQwTRh/esZ/iaTVlpQXkRV1hE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AhoDVssUlpoCZRBjM/ReP44EPb4wqtQAZv6SgGlMhq4=; b=Qc8lQAZ1aUB0LdK2Zm3SRiFgxk
 N+e/4PuKiqLGiqq7aOK/aj6UrI5PrQPFN5m+ltlySLB6dmJSa+GPqyLkJq91IUQfVEANztTA3br0P
 xmCkgDn3XhKtTD0fNxQApNe2M6c2psv0iNDWh0MdkWSU2tgTCNiX2ut6kNydcbWwZY+U=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcKGF-000000005oo-3nMf
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 10:23:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3BBFB60126
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sat, 12 Dec 2026 10:23:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7C031F01562;
 Sat, 12 Dec 2026 10:23:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797071001;
 bh=AhoDVssUlpoCZRBjM/ReP44EPb4wqtQAZv6SgGlMhq4=;
 h=From:To:Cc:Subject:Date;
 b=mnTgk72fCy4tG8I4+8TU34WmjXEEVpOkvMrqNqgCQpqfaWcefVV41uFWKxlKHb3Oa
 R2IfxBMM+VpJYtG7guxh2zmBt10YAqkrrNTf5gFndZzAq+ZpsG+xNqDdgooa3cxz+D
 nFLGHxw0nW0fhpkOz2ZNBmObyThtD/NEycbO/AktZ5ouBRIyTtDvcFSNDoSEMU3Va1
 aFN0BtPP+N+I+j3KDP99mhQkiuoWwAWh9dmd45njqpK2jqBjjd7hXu8gYbqwUNTfJ9
 C9oTrczFmuAYHLq4xeY6QJ23CghS5szARZkmpzThZfzu5Nxd8HF/bwM3E9Jj2QG7lC
 QyLTF+f4LSnXg==
To: jaegeuk@kernel.org
Date: Sat, 12 Dec 2026 18:22:55 +0800
Message-ID: <20261212102255.1236734-1-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcKGF-000000005oo-3nMf
Subject: [f2fs-dev] [PATCH] f2fs: fix to add missing trace_f2fs_writepage()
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
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

We missed to add trace_f2fs_writepage() in f2fs_write_cache_folios(), fix
to add it.

Cc: stable@vger.kernel.org
Fixes: ea3356a5f783 ("f2fs: support large folio writeback")
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/data.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index 9e929ed1a04b..4044e05f1ee5 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -4875,6 +4875,8 @@ static int f2fs_write_cache_folios(struct address_space *mapping,
 				goto retry_out;
 		}
 
+		trace_f2fs_writepage(folio, DATA);
+
 		/*
 		 * Checked after the retry block, so that it also covers cp_error
 		 * being set while the folio lock was dropped for f2fs_balance_fs()
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
