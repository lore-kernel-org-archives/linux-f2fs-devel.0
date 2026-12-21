Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B87A16075421
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:49:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Wodh4HVo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mb+1/Bob;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JlOHlwUE;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcar2nR/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AFa2mGQBYEm4nPKmswG862I9bnUejXcYQs26ytDXyTk=; b=Wodh4HVoQxWUUqti51y/Lef1bj
	jMbma0KHnZJudeqUwuelf3j1r7VIm0KFjYB5E391TGP9qbG6pY5q/WHQgfZBkoKt4eTtMbTOBu3zP
	y1TWoB9GeZKkTDdm5oNM6KkmSeN/Hvc5A7zQ0W2LyZ5lG0dTzCO3mxVc2S0cCkEJOPeY=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfhVl-000000002g3-1xTj;
	Mon, 21 Dec 2026 17:49:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xfhVj-000000002fw-2ydA
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:49:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mLrhMaMd/YSPd5k1lTrbsLJ1V5WmlxaSmAHENq3gEes=; b=mb+1/BobM37JXQj5RQJWf7Ygvg
 jjzbIeWBiCLwNMtaZ/w7KUhG5jYLxPS5Q6Tc1ByuowO7lMiU8zakff+Vr/wZUyVWL8CA0VaB9rKSB
 bxfRHBUGG9gCVCr2BSsmpG2j1m5xp6JISC2tlS4v6wnDfOuhaJv3aFQN9mKusG7mSamI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mLrhMaMd/YSPd5k1lTrbsLJ1V5WmlxaSmAHENq3gEes=; b=JlOHlwUEr+Pqt2D8PJ6ghYG68A
 W9aOaXwhYifGmW18vRfQNVTvgZm0M72d5jx64K+pupxbnpMlupzXxwDJnKRfFS6iijs0gIEta1B99
 I1e39YCgNgBsjizB1VNPn12RK0sHEeFz/ANtDYDzV+8729JR+X3q1O2c9PIIvTdPyoeM=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfhUn-000000000ac-2xLX
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:49:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 27243627CA;
 Mon, 21 Dec 2026 17:48:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E9BD1F000E7;
 Mon, 21 Dec 2026 17:48:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797875299;
 bh=mLrhMaMd/YSPd5k1lTrbsLJ1V5WmlxaSmAHENq3gEes=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=mcar2nR/Nz7K5iSwl6Uuivo8TU4+I0AVpJ0lgoxnUyfWbwuWJxuzzJl8yJEXDXVZF
 CsRbGubTcdYpH+YIdUFbY3IymvmJBxTcvOWsnzLXxJ5ThLdnAbIVoQHQjjE4PLLzqa
 D63tmQwA7VI/G2aBI5EFDFVGCX7XwoJQPPSsYwij77aqWKoXmjNm6J8Cq2ePim31MI
 EiShtT5nRLzT0T/R8jy7/H5Jq8RclTGGIS/yldusRrum7YqVmYEs8SSp45A0y/hDVB
 drtTqOJALVbhxolxzdoqtalRAH5j89dOkpbj9m1K71lyRWimpPPLizIQAeJOz1LIPR
 M8tBJQG3QVjWQ==
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
 "linux-ext4" <linux-ext4@vger.kernel.org>,
 "linux-btrfs" <linux-btrfs@vger.kernel.org>,
 "linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
 "Eric Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Carlos Maiolino" <cem@kernel.org>, "fsverity" <fsverity@lists.linux.dev>,
 "linux-xfs" <linux-xfs@vger.kernel.org>
Date: Mon, 21 Dec 2026 18:46:45 +0100
Message-ID: <20261221174645.47242-28-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221174645.47242-1-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfhUn-000000000ac-2xLX
Subject: [f2fs-dev] [PATCH v23 27/27] xfs: enable ro-compat fs-verity flag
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

Finalize fs-verity integration in XFS by making kernel fs-verity
aware with ro-compat flag.

Guard addition of RO_COMPAT_VERITY with CONFIG_FS_VERITY=y. This way new
kernels knowing about fsverity but without fsverity compiled will not be
able to mount filesystem read-write.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/libxfs/xfs_format.h | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/fs/xfs/libxfs/xfs_format.h b/fs/xfs/libxfs/xfs_format.h
index 1e017f4e328c..a94e20c2a790 100644
--- a/fs/xfs/libxfs/xfs_format.h
+++ b/fs/xfs/libxfs/xfs_format.h
@@ -375,11 +375,23 @@ xfs_sb_has_compat_feature(
 #define XFS_SB_FEAT_RO_COMPAT_REFLINK  (1 << 2)		/* reflinked files */
 #define XFS_SB_FEAT_RO_COMPAT_INOBTCNT (1 << 3)		/* inobt block counts */
 #define XFS_SB_FEAT_RO_COMPAT_VERITY   (1 << 4)		/* fs-verity */
+
+/*
+ * Kernels built without fs-verity support don't know how to work with
+ * fs-verity inodes, so don't claim the feature is supported.
+ */
+#ifdef CONFIG_FS_VERITY
+# define XFS_SB_FEAT_RO_COMPAT_VERITY_KNOWN	XFS_SB_FEAT_RO_COMPAT_VERITY
+#else
+# define XFS_SB_FEAT_RO_COMPAT_VERITY_KNOWN	0
+#endif
+
 #define XFS_SB_FEAT_RO_COMPAT_ALL \
 		(XFS_SB_FEAT_RO_COMPAT_FINOBT | \
 		 XFS_SB_FEAT_RO_COMPAT_RMAPBT | \
-		 XFS_SB_FEAT_RO_COMPAT_REFLINK| \
-		 XFS_SB_FEAT_RO_COMPAT_INOBTCNT)
+		 XFS_SB_FEAT_RO_COMPAT_REFLINK | \
+		 XFS_SB_FEAT_RO_COMPAT_INOBTCNT | \
+		 XFS_SB_FEAT_RO_COMPAT_VERITY_KNOWN)
 #define XFS_SB_FEAT_RO_COMPAT_UNKNOWN	~XFS_SB_FEAT_RO_COMPAT_ALL
 static inline bool
 xfs_sb_has_ro_compat_feature(
-- 
2.54.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
