Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B9E606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:39:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Pk6+GpOC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=cTW9SkTA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fUUd5cNO;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VLqUmPX6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bCk8hWd4GJep1fZZVRfdw6zUfUBFH2FLfnmRjkIgwYk=; b=Pk6+GpOCfcYlz9efa4LKYhNhlx
	mrDJriiGNGiFWMRaqRQxUG3WqlnwvvRUTvqblPuFmudK9uOqTQOtBDcUius54xMnwBXmhMk4FPWlo
	iWyyuj5esKUTXMTW9PwSWzVhXtzw3alHz+PjtfLWkoR7ukaLV7IFaxjyv88UaW5E10mI=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcAD0-000000005VA-3Ka4;
	Fri, 11 Dec 2026 23:39:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xcACz-000000005Ux-3MUk
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 23:39:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mG9nxTkz03Ju4GTBzSH131doCFw0LTUTNPOnkmtLwjw=; b=cTW9SkTAqJLsqwLP5LYKxbK/MH
 OGtaWe/002mDqNHlYF7DIv0ulXCMbR+r3Ra+QlOEfW8LCs/YOEENau6WnOhIYFMa9r09YplZgdgwL
 NMrtKX95fDNxcxEY4i/RVEu9OMk6VNrnGgDFpH3PMOjtRR0+bNztL3Krb4CtVU3AeL1I=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mG9nxTkz03Ju4GTBzSH131doCFw0LTUTNPOnkmtLwjw=; b=fUUd5cNOcTfT7ioSivPKgXUicO
 C8bCVbSq1TIQ9FtifJ3jNbZH7PH3pRKSxE7GBxH/MnmdqicVV4xlI03DzMjkxVVPX+HE+lKDk+8S8
 8AODfyC0OUgpS3+DYSYxt19rx71CCxelhxsEzj7hvRz4VhYizeQAweRAXfgzWQTWQ6Ck=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcACP-000000005cY-2rxV
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 23:39:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 213CF61927;
 Fri, 11 Dec 2026 23:38:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B90B1F01567;
 Fri, 11 Dec 2026 23:38:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797032323;
 bh=mG9nxTkz03Ju4GTBzSH131doCFw0LTUTNPOnkmtLwjw=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=VLqUmPX6ogpdfH7RDnEnjZx9Y5k7E8KJiDRgzGHCkonRiz35cb7w5A0Q+u5405M41
 m9agVCZyH3fSV9rVdWamqmWIipt8o2GHuuHwx1cAHP36PuxwcT1QBCEeFPoo2rCHaY
 3oEKILq/gsX7h9dPnwooCOHromHaqbXKIzj813EeH3r1dVjtkNrvOETja2bEC9mwCz
 Pk0VQ2eILiQtbEVhTCjAr+y5aDyqVsFgU0b50SIO1H+AJC3CvDD+UPceN8ekCabNt3
 VRlg+5ocWwAf7Z1tWGJ+FxVkulkwq4dFlp1fx2TyQz/sf7OuxIeFFjkkUPDG7xNGSL
 t2U+bSVo51z+g==
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
 "linux-ext4" <linux-ext4@vger.kernel.org>,
 "linux-btrfs" <linux-btrfs@vger.kernel.org>,
 "linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
 "Eric Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Carlos Maiolino" <cem@kernel.org>, "fsverity" <fsverity@lists.linux.dev>,
 "linux-xfs" <linux-xfs@vger.kernel.org>
Date: Sat, 12 Dec 2026 00:32:32 +0100
Message-ID: <20261211233232.76047-27-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211233232.76047-1-aalbersh@kernel.org>
References: <20261211233232.76047-1-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcACP-000000005cY-2rxV
Subject: [f2fs-dev] [PATCH v22 26/26] xfs: enable ro-compat fs-verity flag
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
index e6711a486883..692c72aec986 100644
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
