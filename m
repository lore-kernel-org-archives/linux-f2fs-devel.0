Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33CC760D3360
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Vlbfmtgi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Fxmj7ewB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=IbD2/ldP;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QFnddxhz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mqvfCggENguIle943BMBjX8OsdGyLdYx0GvYFbjsx9c=; b=VlbfmtgitCssEADOgJDEXSDid2
	KQczjNhmjcpyjhbnYPRhgsym2sNC8AYozpboIL7JEfM9lO6T4nTbULoWZStDPwnwuX2JCFOF8IV3T
	ptWhwHf/mCqsvXbeO4Yw4oXgHmcKoZ4rGuFKjaFzkPdVfHuNDEH9gdhEUElWCijbxI6Q=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfhTy-000000007NW-3s9j;
	Mon, 21 Dec 2026 17:47:34 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xfhTw-000000007N2-3ifl
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:47:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=C2bpIvZZhRU1sN92Gr5GzGvSTRkECjyygYf2xiQ+CQo=; b=Fxmj7ewBE2cwtQDmw/dnHEXVii
 IpaE3RfOutb1bnbkzpjXD1Wex+g10xhW0Ye/6SyaXOIbTzET5eFy+VAracDn29UApP5TOQe518dj+
 dnGB7rvHu2Oe4qo+479eViBwcR1xg5TTRZE1lYzxJBmmEFvaC0FU85kjqUu9Ur3FvtD8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=C2bpIvZZhRU1sN92Gr5GzGvSTRkECjyygYf2xiQ+CQo=; b=IbD2/ldPrGjbmWx1CwUKgbAP4x
 50J3WrC39+mrvGGiljXv57b3K+GQvP/rq2jq8oFKgKhMl7njQk8SA9keucUvzqA2sVUBDF+JcqkMV
 z95tUan5Z4vf72xamye2Cw1uC4FOxXo48IPXYpmfXgm53gjXhfJYWRI5gbD6d1ba4u+8=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfhTv-000000000pT-1Pcj
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:47:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C13AE62784;
 Mon, 21 Dec 2026 17:47:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D90661F008B4;
 Mon, 21 Dec 2026 17:47:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797875245;
 bh=C2bpIvZZhRU1sN92Gr5GzGvSTRkECjyygYf2xiQ+CQo=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=QFnddxhzqdgJTrPykSw6Aq1Dv8gfYFR7XXfXj6mWqccTsFbuZf0sfAxoXRt1zCgmb
 Ji0NADAe34qNCWqQoUflFyfo9356II7KQMOGsMFDL6QAcNQIxy45Y7wvXeD0xyp6FX
 rHeT00RnU+oZ/8LzFuJ5gP5xpTzu/z/vqaG4rCtPdLoL7H0dFBGqnwivGBnwqFVU0d
 puLNEyXNYPjC3CTBaksDQ5txf6ioi054TMAP/g5UuE1DfGqVfgs/+9yyi3KrSIlrYV
 ujRSDv1CIKEm4IqBR4cnEppSvw+XkbPJEP8IFu4AC51nXfxEVBsgX7/LrCCP1ldEYc
 9elTrpRhSs+qg==
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
 "linux-ext4" <linux-ext4@vger.kernel.org>,
 "linux-btrfs" <linux-btrfs@vger.kernel.org>,
 "linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
 "Eric Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Carlos Maiolino" <cem@kernel.org>, "fsverity" <fsverity@lists.linux.dev>,
 "linux-xfs" <linux-xfs@vger.kernel.org>
Date: Mon, 21 Dec 2026 18:46:28 +0100
Message-ID: <20261221174645.47242-11-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221174645.47242-1-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfhTv-000000000pT-1Pcj
Subject: [f2fs-dev] [PATCH v23 10/27] fsverity: measure i_size under i_rwsem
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

Sample the file size only after taking i_lock.  deny_write_access()
prevents writes through the pagecache, but it doesn't exclude every
operation that can change i_size.  For example, a pNFS client can commit
a larger size to a file that it holds a layout for, without the server
having a writable file open.

The Merkle tree parameters must be computed from the same i_size, so
do that here too.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/verity/enable.c | 30 ++++++++++++++++++------------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/fs/verity/enable.c b/fs/verity/enable.c
index 4f6bc8a2b57e..01f3e47a1658 100644
--- a/fs/verity/enable.c
+++ b/fs/verity/enable.c
@@ -239,18 +239,6 @@ static int enable_verity(struct file *filp,
 	}
 	desc->sig_size = cpu_to_le32(arg->sig_size);
 
-	desc->data_size = cpu_to_le64(inode->i_size);
-
-	/* Prepare the Merkle tree parameters */
-	err = fsverity_init_merkle_tree_params(&params, inode,
-					       arg->hash_algorithm,
-					       desc->log_blocksize,
-					       desc->salt, desc->salt_size);
-	if (err)
-		goto out;
-
-	trace_fsverity_enable(inode, &params);
-
 	/*
 	 * Fail fast with -EBUSY if verity is already being enabled, instead of
 	 * blocking on the inode lock for the whole Merkle tree build.  This
@@ -279,6 +267,24 @@ static int enable_verity(struct file *filp,
 		err = -EEXIST;
 		goto out_unlock;
 	}
+
+	/*
+	 * Sample the file size now that i_rwsem is held.  deny_write_access()
+	 * prevents writes through the pagecache, but it doesn't exclude every
+	 * operation that can change i_size.
+	 */
+	desc->data_size = cpu_to_le64(inode->i_size);
+
+	/* Prepare the Merkle tree parameters */
+	err = fsverity_init_merkle_tree_params(&params, inode,
+					       arg->hash_algorithm,
+					       desc->log_blocksize,
+					       desc->salt, desc->salt_size);
+	if (err)
+		goto out_unlock;
+
+	trace_fsverity_enable(inode, &params);
+
 	err = vops->begin_enable_verity(filp);
 	if (err)
 		goto out_unlock;
-- 
2.54.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
