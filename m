Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DF98606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=WspBzZtK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IH9IkSq4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=DjpanP4P;
	dkim=neutral header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aDp5/jEu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+WpkZQLpyH0aKgrOyjBJaex8nC4CXOusnx/egH3dJkM=; b=WspBzZtKKRCZiOf4CzWPmY8ZP6
	u870w6SlHuL7RqPn7UpU4S6oPYbNF+sjU9CBJ/0Q8yv55LN3LAIxkm9tos/XmOKF2FtR82fUEFGk9
	tkb5N2qZ88V68hxF7OvEZaOhE9aQpnd6j8/3TDEWQasIQBWBxUtJpj1RlYjw1Z4crwRQ=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaZpy-000000007nT-0iZm;
	Mon, 07 Dec 2026 14:37:06 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1) (envelope-from
 <3icQWawwKAMw179CAs26EA20y66y3w.u64@flex--jprusakowski.bounces.google.com>)
 id 1xaZpw-000000007nM-3bnB
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:37:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:From:Subject:Message-ID:
 References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=c5SwQKihcUE3TqUDY95WQ6CC1uBb79aKa1sm6jeJDhE=; b=I
 H9IkSq4l+40umDCFlaeoejjma7jM2yT9RKCf9JeLFdiyLY1y9JQovfX1VU+ppD8ihZ0VN69UxAXOQ
 +M5w4JkPFUOWk1Dz12L/rbNwA8qANuBzJPE844H9yr4scTeaNBKAz75Y/t6y7DG8awh4Zu0FocbmS
 n8cYfQR9qi7dN2BE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
 In-Reply-To:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=c5SwQKihcUE3TqUDY95WQ6CC1uBb79aKa1sm6jeJDhE=; b=DjpanP4PQ07nn8HE9p4P1bQP2K
 989pcOScK4lKACI4Sx+KAVIUJsE2SI1ywWKM3WPWtk8Lm4trgEJIl8urZPcgp7HZkGR/s3frcs412
 ljw6AwqFazX1qGOKBq07P2uiGT9SCwLmL0Hn0VWuDe3fvECC5YwY1X/02ONQYy9iuYZc=;
Received: from mail-ej1-f72.google.com ([209.85.218.72])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaZpw-000000002bb-0rOL
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:37:04 +0000
Received: by mail-ej1-f72.google.com with SMTP id
 a640c23a62f3a-c5549041491so135662966b.3
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 06:37:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796654218; x=1797259018;
 darn=lists.sourceforge.net; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=c5SwQKihcUE3TqUDY95WQ6CC1uBb79aKa1sm6jeJDhE=;
 b=aDp5/jEu0pP9HbCnV/jipn04XFThzMJ5Hc2FOzwT/13UM3UQ/rKCOp7CcZdmnAHG/o
 H3jrkSUDmAki/OuAn233BK2eikZWwZCjfRTCojQ9bpEpHsg6MFO/z753CHykqPha90Rh
 WTD8/DSf9BFLgi4SD8zPsv2FnHWV0EdwzUZ7bGrERkFz47ZfcpeiYPfTSk9ksHPaj/LJ
 YDxvy6raJuIQhBsG62bpBqxYEY7QnY2WWNSngm+p6iWUpqsN+H8iH8PtDr1mGfpwiNtx
 /Ti7P/klmGcpI9RHEgg/PGpkcaF5jXqJzp74TXtqfZu0g0m4pyH8fwfSnvVKLLpEzrLi
 JStA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796654218; x=1797259018;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=c5SwQKihcUE3TqUDY95WQ6CC1uBb79aKa1sm6jeJDhE=;
 b=I0vxtTkLDpaJuwA/1w4UgdRUljAYCz+u9ap0nzHr1psIQOwstiv/EJmcmS1s1qRgyg
 pDQMZC5QkFewPX8TLwSgZ4X5+f2rJVxt1exX98fcHvzWvHXunc8xqpspb6rK+NxtmxQX
 QMiHGnApR4qPXqjNimwdpwXqMBG8WNZd3vqaGganAPxzq+Oa5IonHKx6tBI/h3XCS895
 pVBUbr8moN6tNF+fSMaWWFw0F9u8oAD0RLdkxC5t4tzd0vHD4kpIY/cHtMVPQb8mNoGK
 5QEMPgmTKc3r+UsLRiQJ+X8wtKBjY6HlGcajpdvaK7oLvZRpF5M4PYAZhzsU7hkLgt1z
 Z/mA==
X-Forwarded-Encrypted: i=1;
 AL+hErE1HLfvDYRd/4Ymw7aclzeVzwzfMSN/FzICzTzumA220gBZMa7mb2PwRUJypNe1kF2DfpH4nhcDfRmGpRn3wl6k@lists.sourceforge.net
X-Gm-Message-State: AB4q+uH31ELcPJs7Uuy+HymEocJWFeYoJzCiQRHrgRH0vBYZwnVigNdb
 p9NhEAFGnImaRiN/RZOKggkulJRmul8qgpgKojX3561z5kJypnTuWZ5FrrlU2J8W5swtDuevrmP
 EOFo3FUSJP+LUefzOuZUU3poMIdVaFg==
X-Received: from edcno13.prod.google.com
 ([2002:a05:6402:c74d:b0:6bb:cbbf:2c7e])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:4596:b0:6bb:64cc:b969 with SMTP id
 4fb4d7f45d1cf-6bcc16437dfmr5928078a12.10.1796654217494; 
 Mon, 07 Dec 2026 06:36:57 -0800 (PST)
Date: Mon,  7 Dec 2026 14:34:57 +0000
In-Reply-To: <20261207143458.4107398-1-jprusakowski@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207143458.4107398-1-jprusakowski@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207143458.4107398-5-jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Spam-Score: -7.6 (-------)
X-Headers-End: 1xaZpw-000000002bb-0rOL
Subject: [f2fs-dev] [PATCH 4/5] f2fs: update block addresses of buffered
 writes at I/O completion
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Jan Prusakowski via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Jan Prusakowski <jprusakowski@google.com>
Cc: Christoph Hellwig <hch@infradead.org>,
 linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org,
 Eric Biggers <ebiggers@google.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A buffered write that is written out of place makes the node block refer
to the new block, and invalidates the old block, when the block is
submitted. If the write then fails, or if a checkpoint is written and the
system goes down before the data reached the device, the file refers to a
block that was never written, and exposes its stale content.

Write such blocks to in-flight blocks instead, and update the node block
when the write has completed, like the direct writes do.

This is done for the writes of regular files, except for the data that
a checkpoint waits for anyway, like quota files and the blocks that GC
migrates, and except for the writes that expect the block addresses to
be up to date when they return: atomic writes, and the block migration
of a swap file. swapon waits for the writeback before it maps the blocks
of the swap file.

Compressed files are left out for now: a compressed cluster has to be
replaced as a whole, which the next patch takes care of.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/data.c | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index 9c82367ac470..bc5156885a58 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -4282,6 +4282,29 @@ static inline bool need_inplace_update(struct f2fs_io_info *fio)
 	return f2fs_should_update_inplace(inode, fio);
 }
 
+/*
+ * Should the node block only refer to the new block of an out-of-place write
+ * once the data was written to it? Then neither an I/O error nor a sudden
+ * power-off can make the file refer to a block that was not written.
+ *
+ * This is not done for the data that a checkpoint waits for, and for the
+ * writes that expect the block addresses to be updated when they return.
+ */
+static bool f2fs_defer_blkaddr_update(struct inode *inode, struct folio *folio)
+{
+	if (!S_ISREG(inode->i_mode) || f2fs_is_cp_guaranteed(folio))
+		return false;
+	if (f2fs_used_in_atomic_write(inode))
+		return false;
+	/* the swap file is mapped right after its blocks were migrated */
+	if (is_inode_flag_set(inode, FI_ALIGNED_WRITE))
+		return false;
+	/* a compressed cluster has to be replaced as a whole */
+	if (f2fs_compressed_file(inode))
+		return false;
+	return true;
+}
+
 int f2fs_do_write_data_page(struct f2fs_io_info *fio)
 {
 	struct folio *folio = fio->folio;
@@ -4393,6 +4416,7 @@ int f2fs_do_write_data_page(struct f2fs_io_info *fio)
 	}
 
 	/* LFS mode write path */
+	fio->defer = f2fs_defer_blkaddr_update(inode, folio);
 	f2fs_outplace_write_data(&dn, fio);
 	if (fio->compr_blocks && fio->old_blkaddr == COMPRESS_ADDR &&
 	    likely(fio->submitted))
@@ -4552,6 +4576,7 @@ static int f2fs_write_folio_dirty_range(struct folio *folio, int *submitted,
 
 		fio.version = ni.version;
 
+		fio.defer = f2fs_defer_blkaddr_update(inode, folio);
 		f2fs_outplace_write_data(&dn, &fio);
 		f2fs_put_dnode(&dn);
 		/* The outplace write path failed to submit this block. */
@@ -6699,7 +6724,8 @@ static int f2fs_swap_activate(struct swap_info_struct *sis, struct file *file,
 	if (!f2fs_disable_compressed_file(inode))
 		return -EINVAL;
 
-	ret = filemap_fdatawrite(inode->i_mapping);
+	/* the blocks are mapped below: the node blocks must refer to them */
+	ret = filemap_write_and_wait(inode->i_mapping);
 	if (ret < 0)
 		return ret;
 
-- 
2.56.1.915.g69d5ec7298-goog



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
