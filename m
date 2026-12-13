Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1861E606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Sun, 13 Dec 2026 17:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=NvdlCyB5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hLiGwB4U;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JsAPmeao;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVL6978U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Message-Id:
	MIME-Version:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QDmFCPtWrNQRq8vJ8mP55gd9wa10qn2KkK0feaAArbc=; b=NvdlCyB5/i7BuAHGi9cXHtnc0m
	3F87IuecJNNDUiw9FTBjDVROa/LAY8pfHIiHfI3Ck4C/ks7qHaAj67ZTTB60MtUF95Us5bh3zrh5k
	3KYrCq2XokUZr2/PhL1rH8Kt3xFoybP+UsTstuS8B3Cyx13GKkwEtM3QMcjPmIAz0oXs=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcnjg-000000006SN-3Qvz;
	Sun, 13 Dec 2026 17:51:48 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <asj@kernel.org>) id 1xcnje-000000006S7-3Hnd
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 17:51:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Message-Id:
 Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Xpz/T0+R5cyPBkbM0FzNF6a9tlyoLPJHTChCT3pvXwo=; b=hLiGwB4UUXMbrlG0h1RJnc3ZU7
 susQB3xhliNrMY1G0S2nHZ/QpgsQufOJHD/5Mju3j639SuegYZVkdiEzPJLCr4C9WCsNjvZOv9gOU
 qJu7Xs8mM3DLGh1WF3w4HWIgZ0465Bd+1b0AYRiYBK6Z1YEf37UA0z226A3Ygrb8XY20=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
 Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Xpz/T0+R5cyPBkbM0FzNF6a9tlyoLPJHTChCT3pvXwo=; b=JsAPmeaoqS5pcOz+Z5r82DU4cP
 r1nUzsld6Uw3gUjmpZilTqNKGOsoCUaG47ZnKvyR61NQodOzJxk46nA9KR7lG6Ubq1WcfqyCUox4D
 1guWvtFFum0sBIJaTi+vbUzJVQ1dsDF8gcnvsrwHsNE5WD2mSyQTDOcQV3gh3v3hYTtY=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcnjP-000000003bJ-1sDF
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 17:51:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 182B845187
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sun, 13 Dec 2026 17:51:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A4851F01577;
 Sun, 13 Dec 2026 17:51:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797184286;
 bh=Xpz/T0+R5cyPBkbM0FzNF6a9tlyoLPJHTChCT3pvXwo=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=MVL6978UYYbgPqMkP/uQuYzKN9U6/NHjzeUcCZLGqkrrlYpSn4H73vQsGnFvtTjBI
 2R3CN6w/J4A3dtPUmMty/ONZ8ay97q7KDMBYbZLNUGqBW/dJ9EsFb887XM9+HcWUVM
 N/MTCEWCXBsquy4eH9XZ9M5GVecfHT3nECgavcsBZ3DPNBr/XtWc82ZMVr409z7LX8
 fRVb+RaQ45PEdNmNB7fuXS+UzbjtlzmaeL5gLl4YxHP1hjDbT1X7XeMW7MFFSCDNLR
 f3ANvv2PeoIlej5DLth2e2goQdki4cKZu0kAoqWxlusJ617sA3TLhv1kMI/da0lWQq
 U804eqd0YNY9A==
Date: Sun, 13 Dec 2026 23:20:22 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261213-f_fsid-v3-19-528f214bf54b@kernel.org>
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
In-Reply-To: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
To: fstests@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=449; i=asj@kernel.org;
 h=from:subject:message-id; bh=EZVqzRFlhgSbJIZfbZOb0BQ4tSSjABqwlanvjt8+IaA=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLLlbr0Vvlx0UHk6b2KnTXXVIpf+Y+Wi4gc01Mu2nmfhz
 1v8YmNjRykLgxgXg6yYIsvcj8bx73pmNFqdn3gDZg4rE8gQBi5OAZiIfAEjw2b+K1qcm7b9sLJ4
 9eZii1X0ivSaZc8ijlxT9zp6Oys+9yMjwz2RzjY3P8VHF/ZsYpgmsvNVuNpGyQDdHr4jUx3PXH8
 lxgcA
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xcnjP-000000003bJ-1sDF
Subject: [f2fs-dev] [PATCH v3 19/20] fstests:
 _create_loop_device_like_bdev() remove unused variable
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Anand Jain via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Anand Jain <asj@kernel.org>
Cc: linux-xfs@vger.kernel.org, linux-ext4@vger.kernel.org, zlang@kernel.org,
 linux-btrfs@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove unused local dev.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc | 1 -
 1 file changed, 1 deletion(-)

diff --git a/common/rc b/common/rc
index 93c61ebfa0cf..0ce19e89cc80 100644
--- a/common/rc
+++ b/common/rc
@@ -4829,7 +4829,6 @@ _create_loop_device_like_bdev()
 {
 	local file=$1
 	local bdev=$2
-	local dev
 	local blksize
 
 	test -b "$bdev" || \

-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
