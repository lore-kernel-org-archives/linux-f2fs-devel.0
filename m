Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE80860D1470
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cJPPpAbt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fH5rns/2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=UzuY8hY+;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URORko30
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ITMe82KDjkXwkjpQ9m2nDP8JxTKPD/ot+ja7fqc7fUE=; b=cJPPpAbtqrfQcYDKyLZtyJTT8B
	deqgl/EC1FvP3Wj0Bdoudc/NCPJ/nWQ581Qvk7bbWZyH9wt5uI6tTLRkZlJw4XiMTi03T3o5Y3y31
	vGyR0OxWTvO4dL85AKaFZEaV6euuzWNQ3BezEQl08p+4UfJ/XToOc2/McZWAEp2DFupg=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfhTY-000000002Vu-2odf;
	Mon, 21 Dec 2026 17:47:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xfhTX-000000002Vn-1DgP
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:47:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oX+yGMbJxHaWM70JTfQSXsmusVS86fF1ffOwNLzWNnM=; b=fH5rns/28m2dAFQgxDGaB0apia
 0YUF/vovNmGoPhUV5P4e6o9/GEYmIbnQWYFaQ9p8EqWMnc1ggnIFegY7/AaAGlm1Zgn3wTNW5GoWY
 NxI6mQmM/Jg/YHWVZYfn9aJdVumxRUIqG1cp5Dc+ovVi/JGiABQE280Mv82dJnootjkk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oX+yGMbJxHaWM70JTfQSXsmusVS86fF1ffOwNLzWNnM=; b=UzuY8hY+z4iczw91I7xipz/a7t
 7lyqlMA3QkYJIJ/ZwKSWDe9cEYV93oZ0DdHWdRvWcKnfYH5giTybSa2VuEeupM6fnRZgvDagWrhe3
 m1NjzsE8qLzpVO2icmjSVDuTibVSBlHr5OrI0BykYB8EYV+su8Hfuqq587pbIEWrR4GQ=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfhTW-000000000U5-3Itt
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:47:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 21B8B62763;
 Mon, 21 Dec 2026 17:47:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD4591F000DD;
 Mon, 21 Dec 2026 17:46:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797875220;
 bh=oX+yGMbJxHaWM70JTfQSXsmusVS86fF1ffOwNLzWNnM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=URORko308hpwvwoO2+d35M1tFoyNqm1hCF6Yb0tkOMdwE4YoOE3OHOTQ1w9FPygkg
 pW3g9qu5bCdvrHC5aGfg4O2svmHFHajOZ+K4m+68Y8z39H2KLrc+wJQA66BaGhIs4x
 w2A4MIs3MZvJpIPsENOv243NKfBt50GOMK22ueNhaYXirKwSJO3cIF9ZbiKkt+xHHj
 OjS6fp7iOE4/FFAfRzEighmZdDY4M6QUsmSWeF5jG3KE0lwhlYkm4csIV4vaCdq2cO
 GevW61FI8OeDjKOLA9BJTyOfFAihSz/j/VQ6Qf1TWWkvXUEkReBYNXBffs/+/CU91o
 kUkuX/qRQ6YUg==
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
 "linux-ext4" <linux-ext4@vger.kernel.org>,
 "linux-btrfs" <linux-btrfs@vger.kernel.org>,
 "linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
 "Eric Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Carlos Maiolino" <cem@kernel.org>, "fsverity" <fsverity@lists.linux.dev>,
 "linux-xfs" <linux-xfs@vger.kernel.org>
Date: Mon, 21 Dec 2026 18:46:20 +0100
Message-ID: <20261221174645.47242-3-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221174645.47242-1-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfhTW-000000000U5-3Itt
Subject: [f2fs-dev] [PATCH v23 02/27] fs: strip FS_VERITY_FL from
 FS_IOC_SETFLAGS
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
Cc: Boris Burkov <boris@bur.io>, david@fromorbit.com,
 Christian Brauner <brauner@kernel.org>,
 Andrey Albershteyn <aalbersh@kernel.org>, David Sterba <dsterba@suse.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The common use of FS_IOC_GETFLAGS/SETFLAGS is get-modify-set loop.
Filesystems could return verity status with GETFLAGS, attempting to then
pass FS_VERITY_FL to SETFLAGS is not allowed.

The ext4 and f2fs already treat FS_VERITY_FL in the set path as no-op,
however, BTRFS returns -EOPNOTSUPP. So, the modification of other flags
doesn't work on BTRFS for fsverity inodes.

Make FS_VERITY_FL be silently ignored if it's attempted to be set on a
file that didn't have it before. This fixes get-modify-set loop for
BTRFS and anyone else, the ext4 and f2fs masking becomes no-op. The
file_get/setattr() path is fine here as this flag is cleared right
before fileattr_set_prepare(). The future fsverity support in XFS would
also need it.

Cc: Boris Burkov <boris@bur.io>
Cc: David Sterba <dsterba@suse.com>
Fixes: 146054090b08 ("btrfs: initial fsverity support")
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 fs/file_attr.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 3b249a0a6b36..f4f5ae465f1c 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -199,6 +199,16 @@ static int fileattr_set_prepare(struct inode *inode,
 	if (err)
 		return err;
 
+	/*
+	 * FS_VERITY_FL is settable only via FS_IOC_ENABLE_VERITY; never through
+	 * fileattr
+	 *
+	 * Treat it as a no-op so the FS_IOC_GETFLAGS/SETFLAGS round-trip
+	 * doesn't break for other flags
+	 */
+	fa->flags &= ~FS_VERITY_FL;
+	fa->fsx_xflags &= ~FS_XFLAG_VERITY;
+
 	/*
 	 * Project Quota ID state is only allowed to change from within the init
 	 * namespace. Enforce that restriction only if we are trying to change
-- 
2.54.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
