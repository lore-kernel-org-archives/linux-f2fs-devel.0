Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A5A36074FAD
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=mN8Ymy0G;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=iubFDbx5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=TFPG2QvC;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGJ6uwuq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oisaCa41s6S3FGHcB7pSsVjS/UNSWDU6DzDcCf6C+WE=; b=mN8Ymy0GXlTgpT7d+8dNgiQMvw
	crt/Vbwrpz31bMrGfI42I4LWPmQS/a+Nuxf4V/+OI9L7oABkWqXhp+WSD5EOlv+B8TWsUFTjYRM7X
	kSYcjnT8oiHvtmpTeDMfaOl93N7rd9gM8tUt8aK0ORGrkt6jc3q47ZC9ipQFow75WQjo=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfhUk-000000002dY-06rV;
	Mon, 21 Dec 2026 17:48:22 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xfhUi-000000002d1-0Amz
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:48:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=EOyvETzyVEgmbe0a5O7XDyd+WswLI3w3EPyQoQBBQVg=; b=iubFDbx54ng/G7Pt5e7iH/DAqs
 71PmMYcx7uSm6eyJCqJvCQD85KsDDCVK8giZDXTOLzyeVYaRR1L9lIrp5ebAD+CpJGPGWhocvaEA8
 Oe8oFFJ3fm++mLouF0uD3pF23RWwKkzZAIuqwn9I5kWzTGVNDkq9ahcYPZ2wOcHoXOAk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=EOyvETzyVEgmbe0a5O7XDyd+WswLI3w3EPyQoQBBQVg=; b=TFPG2QvCpsFzXyqHoi1WeN9OVf
 JDiwJRn8ERoDinUpjj6lIJ4ryByTBA5skS3EXRqu3HLktiEtSkbL2xP7PlHEeMiIVuZ/jWwIkeiYc
 YlZRSEezG/kGcvTOYzKfWgdYNmWtpYOBCvfwNqBPZXQxjW6zsWxm3bbdiqsFF4T/OIDs=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfhUH-000000000XN-0F3X
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:48:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B968045955;
 Mon, 21 Dec 2026 17:47:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A04A1F000DD;
 Mon, 21 Dec 2026 17:47:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797875267;
 bh=EOyvETzyVEgmbe0a5O7XDyd+WswLI3w3EPyQoQBBQVg=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=OGJ6uwuqvN6sQZdhe6/omrS98NDBp1JXgOdNPIGgk7aFf65xG8b5WHwunO3mC3oNQ
 0EKLMTKSlivYtF+cD7aS4GA1UytcOSzHlemNam8V2Jv5TrnnGe1e0gnKIveuuJCjWC
 TKrbRzTcYVA7fKdBO02dkx2QyMHWuUkOr+aqu1LIt5Rga1ESyrAhYHPnNlnr+G+Qsl
 5A5yAo1xgBYms5R4+pVvIgdSJQSc3a0eJyuGEismCMSMmJOvRLBsmEdoaf2w9+mCwm
 DlB26e3UkJQWfdMNBrv9ywKS9yHsvgSiH5PE0yzI7QoO0BNCQVALlGU77bRuUB/0q/
 fIGZywXL3z2zA==
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
 "linux-ext4" <linux-ext4@vger.kernel.org>,
 "linux-btrfs" <linux-btrfs@vger.kernel.org>,
 "linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
 "Eric Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Carlos Maiolino" <cem@kernel.org>, "fsverity" <fsverity@lists.linux.dev>,
 "linux-xfs" <linux-xfs@vger.kernel.org>
Date: Mon, 21 Dec 2026 18:46:35 +0100
Message-ID: <20261221174645.47242-18-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221174645.47242-1-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xfhUH-000000000XN-0F3X
Subject: [f2fs-dev] [PATCH v23 17/27] xfs: use read ioend for fsverity data
 verification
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

Use read ioends for fsverity verification. The ioends completion is
executed in the BIO completion workqueue context while used with block
device integrity. Otherwise, ioends are executed in atomic context. The
data verification is offloaded to the fsverity workqueue not to deadlock
with triggered metadata reads.

fsverity use additional bio_set to prevent deadlocking with block device
integrity verification under memory pressure. Everything is allocated
from that bio_set - bio, ioend, and work for the fsverity workqueue.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/xfs_aops.c     | 20 ++++++++---
 fs/xfs/xfs_aops.h     |  5 +++
 fs/xfs/xfs_file.c     |  3 +-
 fs/xfs/xfs_fsverity.c | 52 +++++++++++++++++++++++++++++
 fs/xfs/xfs_fsverity.h | 40 +++++++++++++++++++++-
 fs/xfs/xfs_ioend.c    | 78 ++++++++++++++++++++++++++++++++++++++-----
 fs/xfs/xfs_ioend.h    |  4 ++-
 fs/xfs/xfs_super.c    | 10 +++++-
 8 files changed, 195 insertions(+), 17 deletions(-)

diff --git a/fs/xfs/xfs_aops.c b/fs/xfs/xfs_aops.c
index 328fbb8cbad0..d70b73b7eeab 100644
--- a/fs/xfs/xfs_aops.c
+++ b/fs/xfs/xfs_aops.c
@@ -23,6 +23,7 @@
 #include "xfs_ioend.h"
 #include "xfs_zone_alloc.h"
 #include "xfs_rtgroup.h"
+#include "xfs_fsverity.h"
 
 struct xfs_writepage_ctx {
 	struct iomap_writepage_ctx ctx;
@@ -579,14 +580,14 @@ xfs_vm_bmap(
 	return iomap_bmap(mapping, block, xfs_read_iomap_next);
 }
 
-static void
+void
 xfs_bio_submit_read(
 	const struct iomap_iter		*iter,
 	struct iomap_read_folio_ctx	*ctx)
 {
 	xfs_ioend_submit_read(iter->inode, ctx->read_ctx,
 			ctx->read_ctx_file_offset,
-			iomap_ioend_flags(&iter->iomap));
+			iomap_ioend_flags(&iter->iomap), ctx->vi);
 	ctx->read_ctx = NULL;
 }
 
@@ -598,10 +599,19 @@ static const struct iomap_read_ops xfs_iomap_read_ops = {
 
 static inline const struct iomap_read_ops *
 xfs_get_iomap_read_ops(
-	const struct address_space	*mapping)
+	const struct address_space	*mapping,
+	loff_t				pos)
 {
 	struct xfs_inode		*ip = XFS_I(mapping->host);
+	const struct iomap_read_ops	*ops;
 
+	/*
+	 * fsverity ops must be first to allocate these from fsverity bio_set,
+	 * they too could have integrity csum
+	 */
+	ops = xfs_fsverity_read_ops(ip, pos);
+	if (ops)
+		return ops;
 	if (bdev_has_integrity_csum(xfs_inode_buftarg(ip)->bt_bdev))
 		return &xfs_iomap_read_ops;
 	return &iomap_bio_read_ops;
@@ -614,7 +624,7 @@ xfs_vm_read_folio(
 {
 	struct iomap_read_folio_ctx	ctx = { .cur_folio = folio };
 
-	ctx.ops = xfs_get_iomap_read_ops(folio->mapping);
+	ctx.ops = xfs_get_iomap_read_ops(folio->mapping, folio_pos(folio));
 	iomap_read_folio(xfs_read_iomap_next, &ctx, NULL);
 	return 0;
 }
@@ -625,7 +635,7 @@ xfs_vm_readahead(
 {
 	struct iomap_read_folio_ctx	ctx = { .rac = rac };
 
-	ctx.ops = xfs_get_iomap_read_ops(rac->mapping),
+	ctx.ops = xfs_get_iomap_read_ops(rac->mapping, readahead_pos(rac));
 	iomap_readahead(xfs_read_iomap_next, &ctx, NULL);
 }
 
diff --git a/fs/xfs/xfs_aops.h b/fs/xfs/xfs_aops.h
index d5ae5c9d4c26..b10a456ca85b 100644
--- a/fs/xfs/xfs_aops.h
+++ b/fs/xfs/xfs_aops.h
@@ -6,9 +6,14 @@
 #ifndef __XFS_AOPS_H__
 #define __XFS_AOPS_H__
 
+struct iomap_iter;
+struct iomap_read_folio_ctx;
+
 extern const struct address_space_operations xfs_address_space_operations;
 extern const struct address_space_operations xfs_dax_aops;
 
 int xfs_setfilesize(struct xfs_inode *ip, xfs_off_t offset, size_t size);
+void xfs_bio_submit_read(const struct iomap_iter *iter,
+		struct iomap_read_folio_ctx *ctx);
 
 #endif /* __XFS_AOPS_H__ */
diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index 4c01316118a8..fe2ac58b6f54 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -182,7 +182,8 @@ xfs_dio_read_bounce_submit_io(
 	loff_t			file_offset)
 {
 	xfs_ioend_submit_read(iter->inode, bio, file_offset,
-			iomap_ioend_flags(&iter->iomap) | IOMAP_IOEND_DIRECT);
+			iomap_ioend_flags(&iter->iomap) | IOMAP_IOEND_DIRECT,
+			NULL);
 }
 
 static const struct iomap_dio_ops xfs_dio_read_bounce_ops = {
diff --git a/fs/xfs/xfs_fsverity.c b/fs/xfs/xfs_fsverity.c
index c7e30e4ce0ac..289095619680 100644
--- a/fs/xfs/xfs_fsverity.c
+++ b/fs/xfs/xfs_fsverity.c
@@ -11,6 +11,58 @@
 #include "xfs_mount.h"
 #include "xfs_inode.h"
 #include "xfs_fsverity.h"
+#include <linux/fsverity.h>
+#include <linux/iomap.h>
+
+/*
+ * fsverity data reads get their own bio_set instead of sharing
+ * iomap_ioend_bioset.  Their bios (and the ioend containing them) stay
+ * allocated until verification finishes on the fsverity workqueue, which
+ * itself can issue metadata reads through the same iomap read path.  Sharing
+ * the bio_set could exhaust its mempool and deadlock.
+ */
+static struct bio_set xfs_fsverity_bioset;
+
+#define XFS_FSVERITY_BIOSET_MIN	(4 * (PAGE_SIZE / SECTOR_SIZE))
+
+static const struct iomap_read_ops xfs_fsverity_iomap_read_ops = {
+	.read_folio_range	= iomap_bio_read_folio_range,
+	.submit_read		= xfs_bio_submit_read,
+	.bio_set		= &xfs_fsverity_bioset,
+};
+
+int
+xfs_fsverity_init(void)
+{
+	return bioset_init(&xfs_fsverity_bioset, XFS_FSVERITY_BIOSET_MIN,
+			offsetof(struct xfs_fsverity_ioend, ioend.io_bio),
+			BIOSET_NEED_BVECS);
+}
+
+void
+xfs_fsverity_exit(void)
+{
+	bioset_exit(&xfs_fsverity_bioset);
+}
+
+bool
+xfs_fsverity_is_file_data(
+	const struct xfs_inode	*ip,
+	loff_t			offset)
+{
+	return fsverity_active(VFS_IC(ip)) &&
+			offset < xfs_fsverity_metadata_offset(ip);
+}
+
+const struct iomap_read_ops *
+xfs_fsverity_read_ops(
+	const struct xfs_inode	*ip,
+	loff_t			pos)
+{
+	if (!xfs_fsverity_is_file_data(ip, pos))
+		return NULL;
+	return &xfs_fsverity_iomap_read_ops;
+}
 
 loff_t
 xfs_fsverity_metadata_offset(
diff --git a/fs/xfs/xfs_fsverity.h b/fs/xfs/xfs_fsverity.h
index 448574358717..7f6db9041ee4 100644
--- a/fs/xfs/xfs_fsverity.h
+++ b/fs/xfs/xfs_fsverity.h
@@ -6,7 +6,45 @@
 #define __XFS_FSVERITY_H__
 
 #include "xfs_platform.h"
-#include <linux/fsverity.h>
+#include <linux/iomap.h>
+#include <linux/workqueue.h>
+
+#ifdef CONFIG_FS_VERITY
+int xfs_fsverity_init(void);
+void xfs_fsverity_exit(void);
+bool xfs_fsverity_is_file_data(const struct xfs_inode *ip, loff_t offset);
+const struct iomap_read_ops *xfs_fsverity_read_ops(
+		const struct xfs_inode *ip, loff_t pos);
+#else
+static inline int xfs_fsverity_init(void)
+{
+	return 0;
+}
+static inline void xfs_fsverity_exit(void)
+{
+}
+static inline bool xfs_fsverity_is_file_data(const struct xfs_inode *ip,
+					    loff_t offset)
+{
+	return false;
+}
+static inline const struct iomap_read_ops *
+xfs_fsverity_read_ops(const struct xfs_inode *ip, loff_t pos)
+{
+	return NULL;
+}
+#endif	/* CONFIG_FS_VERITY */
+
+struct xfs_fsverity_ioend {
+	struct work_struct	work;
+	struct iomap_ioend	ioend;
+};
+
+static inline struct xfs_fsverity_ioend *
+xfs_fsverity_ioend_from_ioend(struct iomap_ioend *ioend)
+{
+	return container_of(ioend, struct xfs_fsverity_ioend, ioend);
+}
 
 loff_t xfs_fsverity_metadata_offset(const struct xfs_inode *ip);
 bool xfs_fsverity_is_metadata(struct xfs_inode *ip, loff_t offset);
diff --git a/fs/xfs/xfs_ioend.c b/fs/xfs/xfs_ioend.c
index 7f4a4a95afe5..6ffd86ee019f 100644
--- a/fs/xfs/xfs_ioend.c
+++ b/fs/xfs/xfs_ioend.c
@@ -18,7 +18,22 @@
 #include "xfs_ioend.h"
 #include "xfs_error.h"
 #include "xfs_errortag.h"
+#include "xfs_fsverity.h"
 #include <linux/bio-integrity.h>
+#include <linux/fsverity.h>
+
+static void
+xfs_end_fsverity_io_read(
+	struct work_struct		*work)
+{
+	struct xfs_fsverity_ioend	*fsv_ioend =
+			container_of(work, struct xfs_fsverity_ioend, work);
+	struct iomap_ioend		*ioend = &fsv_ioend->ioend;
+	struct bio			*bio = &ioend->io_bio;
+
+	fsverity_verify_bio(ioend->io_vi, bio);
+	iomap_finish_ioends(ioend, blk_status_to_errno(bio->bi_status));
+}
 
 static void
 xfs_dio_bounce_end_io(
@@ -93,12 +108,14 @@ xfs_read_bounce_and_resubmit(
 
 static void
 xfs_end_io_read(
-	struct bio		*bio)
+	struct bio			*bio)
 {
-	struct iomap_ioend	*ioend = iomap_ioend_from_bio(bio);
-	struct xfs_inode	*ip = XFS_I(ioend->io_inode);
-	struct xfs_mount	*mp = ip->i_mount;
-	int			error = blk_status_to_errno(bio->bi_status);
+	struct iomap_ioend		*ioend = iomap_ioend_from_bio(bio);
+	struct xfs_inode		*ip = XFS_I(ioend->io_inode);
+	struct xfs_mount		*mp = ip->i_mount;
+	int				error =
+			blk_status_to_errno(bio->bi_status);
+	struct xfs_fsverity_ioend	*fsv_ioend = ioend->io_private;
 
 	if (!error && (ioend->io_flags & IOMAP_IOEND_INTEGRITY)) {
 		error = iomap_ioend_integrity_verify(ioend);
@@ -117,7 +134,29 @@ xfs_end_io_read(
 		}
 	}
 
-	iomap_finish_ioends(ioend, error);
+	/*
+	 * fsverity verification can issue metadata reads. With block device
+	 * integrity those reads end up here on the same workqueue. Offload
+	 * verification to the fsverity workqueue to not block those metadata
+	 * reads.
+	 */
+	if (IS_ENABLED(CONFIG_FS_VERITY) && fsv_ioend) {
+		ioend->io_private = NULL;
+		/*
+		 * Let's not hold integrity payload over fsverity verification,
+		 * we don't need it anymore and holding it under memory
+		 * preassure could exhaust/deadlock mempool.
+		 */
+		if (bio_integrity(bio))
+			fs_bio_integrity_free(bio);
+		if (!error) {
+			fsverity_enqueue_verify_work(&fsv_ioend->work);
+			return;
+		}
+	}
+
+	if (!bio_complete_in_task(bio))
+		iomap_finish_ioends(ioend, error);
 }
 
 void
@@ -125,13 +164,15 @@ xfs_ioend_submit_read(
 	struct inode		*inode,
 	struct bio		*bio,
 	loff_t			file_offset,
-	u16			ioend_flags)
+	u16			ioend_flags,
+	struct fsverity_info	*vi)
 {
 	struct xfs_inode	*ip = XFS_I(inode);
 	struct xfs_mount	*mp = ip->i_mount;
 	struct iomap_ioend	*ioend;
 
 	ioend = iomap_init_ioend(inode, bio, file_offset, ioend_flags);
+	ioend->io_vi = vi;
 	if ((ioend_flags & IOMAP_IOEND_DIRECT) &&
 	    READ_ONCE(mp->m_read_bounce) == XFS_READ_BOUNCE_ALWAYS) {
 		iomap_bounce_read(ioend, bdev_logical_block_size(bio->bi_bdev),
@@ -139,10 +180,31 @@ xfs_ioend_submit_read(
 		return;
 	}
 
+	/*
+	 * The fsverity ioend and its verification work item are part of the bio
+	 * allocation.
+	 */
+	if (IS_ENABLED(CONFIG_FS_VERITY) && vi &&
+	    xfs_fsverity_is_file_data(ip, ioend->io_offset)) {
+		struct xfs_fsverity_ioend *fsv_ioend =
+				xfs_fsverity_ioend_from_ioend(ioend);
+
+		INIT_WORK(&fsv_ioend->work, xfs_end_fsverity_io_read);
+		ioend->io_private = fsv_ioend;
+	}
+
 	if (ioend_flags & IOMAP_IOEND_INTEGRITY)
 		fs_bio_integrity_alloc(bio);
 	bio->bi_end_io = xfs_end_io_read;
-	bio_set_flag(bio, BIO_COMPLETE_IN_TASK);
+	/*
+	 * Integrity verification and direct I/O completion require task
+	 * context.  Buffered fsverity reads without integrity only enqueue
+	 * verification work, which is safe from atomic context, so let them
+	 * complete directly and avoid the extra bio completion workqueue hop
+	 * before the high priority fsverity workqueue.
+	 */
+	if (ioend_flags & (IOMAP_IOEND_INTEGRITY | IOMAP_IOEND_DIRECT))
+		bio_set_flag(bio, BIO_COMPLETE_IN_TASK);
 	submit_bio(bio);
 }
 
diff --git a/fs/xfs/xfs_ioend.h b/fs/xfs/xfs_ioend.h
index 3d74c1b77fb9..84eea3bb7b27 100644
--- a/fs/xfs/xfs_ioend.h
+++ b/fs/xfs/xfs_ioend.h
@@ -8,6 +8,8 @@
 #include "xfs_inode.h"
 #include "xfs_fsverity.h"
 
+#include <linux/fsverity.h>
+
 /*
  * Fast and loose check if this write could update the on-disk inode size.
  */
@@ -25,6 +27,6 @@ static inline bool xfs_ioend_is_append(
 
 void xfs_end_bio(struct bio *bio);
 void xfs_ioend_submit_read(struct inode *inode, struct bio *bio,
-		loff_t file_offset, u16 ioend_flags);
+		loff_t file_offset, u16 ioend_flags, struct fsverity_info *vi);
 
 #endif /* __XFS_IOEND_H */
diff --git a/fs/xfs/xfs_super.c b/fs/xfs/xfs_super.c
index 2f6999b6947e..5295fe4af3c9 100644
--- a/fs/xfs/xfs_super.c
+++ b/fs/xfs/xfs_super.c
@@ -50,6 +50,7 @@
 #include "xfs_rtalloc.h"
 #include "xfs_zone_alloc.h"
 #include "xfs_healthmon.h"
+#include "xfs_fsverity.h"
 #include "scrub/stats.h"
 #include "scrub/rcbag_btree.h"
 
@@ -2660,10 +2661,14 @@ init_xfs_fs(void)
 	if (error)
 		goto out;
 
-	error = xfs_init_workqueues();
+	error = xfs_fsverity_init();
 	if (error)
 		goto out_destroy_caches;
 
+	error = xfs_init_workqueues();
+	if (error)
+		goto out_fsverity_exit;
+
 	error = xfs_mru_cache_init();
 	if (error)
 		goto out_destroy_wq;
@@ -2740,6 +2745,8 @@ init_xfs_fs(void)
 	xfs_mru_cache_uninit();
  out_destroy_wq:
 	xfs_destroy_workqueues();
+ out_fsverity_exit:
+	xfs_fsverity_exit();
  out_destroy_caches:
 	xfs_destroy_caches();
  out:
@@ -2763,6 +2770,7 @@ exit_xfs_fs(void)
 	free_percpu(xfsstats.xs_stats);
 	xfs_mru_cache_uninit();
 	xfs_destroy_workqueues();
+	xfs_fsverity_exit();
 	xfs_destroy_caches();
 	xfs_uuid_table_free();
 }
-- 
2.54.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
