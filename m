Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93B0606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=gMOWV7/z;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DD0geHXZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Z6ov8Rwm;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h7YN1RCS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B18wCkaiwOI0+7X6YdoMisac9Tj2Mp5oXOU4P9TBiB4=; b=gMOWV7/z86AZgpP4aqP6jHsDrM
	/S7VuW7dXdkSFDuXLhZJOU3YXd+fxE5qCTG7b5k4bJ1geZlmRxbWO91B62tfTxZOgHr48oVmnSs/c
	eqdcVujf20rysophCmJlkgdRubuJc+dDW2mJr7CitjtuQK3TdiNkbu7wvsQjFO7qKpsg=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcAC2-000000003rV-1yoO;
	Fri, 11 Dec 2026 23:38:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xcAC0-000000003rH-3IsD
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 23:38:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=n/HgKcCo7doXaZ4IqMZ11B7tkBpjm98GqAqTqet2XJk=; b=DD0geHXZRzXvuiDLVNhI/qG3zV
 i85PKeumSfWAYQc78sB52RusJ1g5HcFGXD8QWf2/+qWGhiVGVFKqqjVyFRWSdLSU2HRIMaKPcJLmI
 1OKSA4bFVIZiZ6DZ0OVQDcVFxmkTjVZV39JfhlBglwnnxj4AzkBCabwHzbEnm4xlHGCc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=n/HgKcCo7doXaZ4IqMZ11B7tkBpjm98GqAqTqet2XJk=; b=Z6ov8RwmH5MNYCB++gFh0MLRmk
 3JqXQv92NYWyWH8bIbMMr06gtb9Bw8IKGiy+mSTgmqnpB6/OfYpJBRmUHYOFn9+/nvJWFE20qSvXy
 q5aeunK9yVVLvV1tAu3DwHUOJ6YoeF6OkIvbPebcdhzsNGkp0yynKiy65lywheHNYxkI=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcABp-000000005YH-1oJU
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 23:38:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 25B424379D;
 Fri, 11 Dec 2026 23:38:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30B491F01569;
 Fri, 11 Dec 2026 23:38:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797032288;
 bh=n/HgKcCo7doXaZ4IqMZ11B7tkBpjm98GqAqTqet2XJk=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=h7YN1RCSKy3xCE4LaM8O5T4avvvozCOCshtCZZRDrqBXHd5YEVriOQg3roQrzD+PR
 bxGHelX41E6Rr8XJpUTEbd7ZvaDY2EypIGfKjkFjEBlknuDMHjAYZP9GaZw9KzST+R
 5KfZP5LF5J82Z3KP5iB5653zC7emZbcN5Q39chek7E3l950+D00ureQQZKKHigqawL
 MWw9Va2PZ2Tu7YzrrCzXanI4JEOeXTbfTbm6S4gWyoPF0uCF38UMercgSSurGTNrLP
 iWr57d855xlljVyGdCmFjQeLpXwEdqpS6AOXarWZApvK5G+nScuxmc3IKiY42M9MUD
 q2W7Rj09NgKgw==
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
 "linux-ext4" <linux-ext4@vger.kernel.org>,
 "linux-btrfs" <linux-btrfs@vger.kernel.org>,
 "linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
 "Eric Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Carlos Maiolino" <cem@kernel.org>, "fsverity" <fsverity@lists.linux.dev>,
 "linux-xfs" <linux-xfs@vger.kernel.org>
Date: Sat, 12 Dec 2026 00:32:21 +0100
Message-ID: <20261211233232.76047-16-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211233232.76047-1-aalbersh@kernel.org>
References: <20261211233232.76047-1-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xcABp-000000005YH-1oJU
Subject: [f2fs-dev] [PATCH v22 15/26] xfs: don't report dio_mem_align and
 dio_offset_align for fsverity files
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
 Andrey Albershteyn <aalbersh@kernel.org>,
 "Darrick J. Wong" <djwong@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko.dev reported that while fsverity files falls back to the
buffered IO for Direct I/O, they should not report non-zero values in
dio_mem_align and dio_offset_align, meaning it's not supported.

The STATX_DIOALIGN | STATX_DIO_READ_ALIGN flags are used to explicitly
report if DIO is supported or not. They can not indicate that fallback
to the buffered IO is used in this case. The zero alignment values also
mean that DIO is not supported on this file, see statx(2).

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
Acked-by: Eric Biggers <ebiggers@kernel.org>
Reviewed-by: "Darrick J. Wong" <djwong@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 fs/xfs/xfs_iops.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/fs/xfs/xfs_iops.c b/fs/xfs/xfs_iops.c
index 362afa4c33d9..3d3ed311a16f 100644
--- a/fs/xfs/xfs_iops.c
+++ b/fs/xfs/xfs_iops.c
@@ -35,6 +35,7 @@
 #include <linux/security.h>
 #include <linux/iversion.h>
 #include <linux/fiemap.h>
+#include <linux/fsverity.h>
 
 /*
  * Directories have different lock order w.r.t. mmap_lock compared to regular
@@ -579,6 +580,18 @@ xfs_report_dioalign(
 	struct block_device	*bdev = target->bt_bdev;
 
 	stat->result_mask |= STATX_DIOALIGN | STATX_DIO_READ_ALIGN;
+
+	/*
+	 * The STATX_DIOALIGN | STATX_DIO_READ_ALIGN flags are used to
+	 * explicitly report if DIO is supported or not. They can not indicate
+	 * that fallback to the buffered IO is used for fsverity.
+	 *
+	 * Return zero alignment values which also mean that DIO is not
+	 * supported on this file, see statx(2).
+	 */
+	if (fsverity_active(VFS_I(ip)) || fsverity_is_building(VFS_I(ip)))
+		return;
+
 	stat->dio_mem_align = bdev_dma_alignment(bdev) + 1;
 
 	/*
-- 
2.54.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
