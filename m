Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2982D606A32F
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bryLfeM9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ETUMuWUK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=DOO53T69;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L43pqaOX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oV0v6tDsOgZV0wV9S3iMxyVDawFR3X0f4QvHT4tpnDw=; b=bryLfeM9MMVW/h1icFIg8tAd29
	3Zt8Z1vsT+T6hZgRrDvkc7SiFDztW3lGupzNaa5U0XlK9kSdSMH3HIK+F+BrWDvLrGYdRXlXmcgul
	X4ui3I4OosdbEokolFamowMDASucZMdc/wXRKtKEghGGcWo2ayVoIrXa649jBmEWeglc=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcABH-000000006Oy-3kDH;
	Fri, 11 Dec 2026 23:37:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xcABG-000000006Oj-3PWa
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 23:37:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hOzCGgJh9azGxfkzgnFmZ9YzFUFtFq8RVw8LVzWciFc=; b=ETUMuWUKTIOqJbKc/8Z80lo6cW
 QmHaJxrXEz3s3CRT01Co2MG3abVXujexSmvTQ1At5ODO80b7cxvFJh8BPOzJA3AIR4+6zevWKBDWM
 Bt2aL1fkXL53AcQUOyP1RhRckKWBNcbq11krlE5AyBE6KVz5SNrMLmsb7HnYvIFuIOuQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hOzCGgJh9azGxfkzgnFmZ9YzFUFtFq8RVw8LVzWciFc=; b=DOO53T69CtS5QDvMP+H6M1cKkQ
 tyYmD4RK4llThDG7VAUcB5Nq/vwnPwdzHlje/K2rvzIVzNc/JWkUzmJ3/Wt91CJjHtBdX0veoixlN
 ObztugYaFLDKUVDBtJ5JkQlLSOkRtbQnk9NX7b8V/FlGPI0y1BBy/u2dmsbS8AW0RNRw=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcABF-000000005UY-4AVG
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 23:37:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B03B44414B;
 Fri, 11 Dec 2026 23:37:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2D791F01562;
 Fri, 11 Dec 2026 23:37:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797032252;
 bh=hOzCGgJh9azGxfkzgnFmZ9YzFUFtFq8RVw8LVzWciFc=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=L43pqaOXCuIcXBe0clnrZRIP6tAIQZ4P5pJhCpXl9Zh+xx8rEDTxEmyj5Uyuy+AA+
 fjM0i15dZH1TS1UrkUFedXZyyCO7cywtuu4x0Rh/skZThz9d8StHhOtFgQDmcN4CDq
 TdXAKKAokCaAR3q2iH1vvdDaQyTOD+P9IsMvq1N7TdtAo6IqYvxF7J1YWkcDuoGUEv
 Doutz8citvkX9s1TqLELZ6y/dBOeyD7Bb24c4QcKgYYnmn0nQwjX6pextbUND/La2Q
 2w3XkdxpT7d8FxrVkxIuy2DcWoBnTQQoc23dDkbz61/mF3fcjAw8D2bwhZbRNPLL+v
 taZTwya7n7kAA==
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
 "linux-ext4" <linux-ext4@vger.kernel.org>,
 "linux-btrfs" <linux-btrfs@vger.kernel.org>,
 "linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
 "Eric Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Carlos Maiolino" <cem@kernel.org>, "fsverity" <fsverity@lists.linux.dev>,
 "linux-xfs" <linux-xfs@vger.kernel.org>
Date: Sat, 12 Dec 2026 00:32:10 +0100
Message-ID: <20261211233232.76047-5-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211233232.76047-1-aalbersh@kernel.org>
References: <20261211233232.76047-1-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xcABF-000000005UY-4AVG
Subject: [f2fs-dev] [PATCH v22 04/26] fs,
 fsverity: add I_VERITY_BUILDING inode state flag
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

Every filesystem that supports fs-verity keeps a private runtime inode
flag meaning Merkle tree is currently being built *_VERITY_IN_PROGRESS.
They all serve the same two purposes: reject a concurrent enable with
-EBUSY and let the write paths recognize the special writes done while
the tree is under construction. Except in BTRFS, which use only the
former.

Hoist this flag into the VFS as a new inode state flag,
I_VERITY_BUILDING, and manage its lifetime in the generic fs-verity
enable path. The flag is set after ->begin_enable_verity() succeeds and
cleared after ->end_enable_verity() returns (both on the success and the
rollback paths). Add the concurrent-enable guard.

A new helper, fsverity_is_building(), is provided for filesystems to
query the flag. No filesystem uses it yet; the per-fs flags are
converted in following patches.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 Documentation/filesystems/fsverity.rst |  1 +
 fs/verity/enable.c                     | 21 +++++++++++++++++++--
 include/linux/fs.h                     |  7 +++++++
 include/linux/fsverity.h               | 26 ++++++++++++++++++++++++++
 include/trace/events/writeback.h       |  3 ++-
 5 files changed, 55 insertions(+), 3 deletions(-)

diff --git a/Documentation/filesystems/fsverity.rst b/Documentation/filesystems/fsverity.rst
index 0c6b58f66f38..05dd7b5da14b 100644
--- a/Documentation/filesystems/fsverity.rst
+++ b/Documentation/filesystems/fsverity.rst
@@ -177,6 +177,7 @@ FS_IOC_ENABLE_VERITY can fail with the following errors:
 - ``EACCES``: the process does not have write access to the file
 - ``EBADF``: the file descriptor is not open for reading
 - ``EBADMSG``: the builtin signature is malformed
+- ``EBUSY``: this ioctl is already running on the file
 - ``EEXIST``: the file already has verity enabled
 - ``EFAULT``: the caller provided inaccessible memory
 - ``EFBIG``: the file is too large to enable verity on
diff --git a/fs/verity/enable.c b/fs/verity/enable.c
index 364a1d61bc7a..c30a5e14db8c 100644
--- a/fs/verity/enable.c
+++ b/fs/verity/enable.c
@@ -251,13 +251,19 @@ static int enable_verity(struct file *filp,
 
 	trace_fsverity_enable(inode, &params);
 
+	if (fsverity_is_building(inode)) {
+		err = -EBUSY;
+		goto out;
+	}
+
 	/*
 	 * Hold the inode lock continuously from ->begin_enable_verity() through
 	 * ->end_enable_verity().  This serializes concurrent enables, and it
 	 * excludes operations that deny_write_access() doesn't, i.e. ones that
 	 * take i_rwsem but don't need a writable fd, such as FS_IOC_SETFLAGS.
 	 * It's also required because ->write_merkle_tree_block() may do
-	 * buffered writes to the pagecache.
+	 * buffered writes to the pagecache. Set I_VERITY_BUILDING inode runtime
+	 * flag which will be cleared when enablement succeeded or rolled back.
 	 */
 	err = inode_lock_killable(inode);
 	if (err)
@@ -267,8 +273,13 @@ static int enable_verity(struct file *filp,
 		goto out_unlock;
 	}
 	err = vops->begin_enable_verity(filp);
-	if (err)
+	if (!err) {
+		spin_lock(&inode->i_lock);
+		inode_state_set(inode, I_VERITY_BUILDING);
+		spin_unlock(&inode->i_lock);
+	} else {
 		goto out_unlock;
+	}
 
 	/* Build the Merkle tree. */
 	BUILD_BUG_ON(sizeof(desc->root_hash) < FS_VERITY_MAX_DIGEST_SIZE);
@@ -309,6 +320,9 @@ static int enable_verity(struct file *filp,
 
 	/* Tell the filesystem to finish enabling verity on the file. */
 	err = vops->end_enable_verity(filp, desc, desc_size, params.tree_size);
+	spin_lock(&inode->i_lock);
+	inode_state_clear(inode, I_VERITY_BUILDING);
+	spin_unlock(&inode->i_lock);
 	if (err) {
 		fsverity_err(inode, "%ps() failed with err %d",
 			     vops->end_enable_verity, err);
@@ -336,6 +350,9 @@ static int enable_verity(struct file *filp,
 rollback:
 	(void)vops->end_enable_verity(filp, NULL, 0, params.tree_size);
 out_unlock:
+	spin_lock(&inode->i_lock);
+	inode_state_clear(inode, I_VERITY_BUILDING);
+	spin_unlock(&inode->i_lock);
 	inode_unlock(inode);
 	goto out;
 }
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 75626802bae9..b867804de541 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -710,6 +710,12 @@ is_uncached_acl(struct posix_acl *acl)
  * I_LRU_ISOLATING	Inode is pinned being isolated from LRU without holding
  *			i_count.
  *
+ * I_VERITY_BUILDING	fs-verity is being enabled on the inode: the Merkle
+ *			tree is under construction.  The file is effectively
+ *			read-only to userspace. Most of the writes are merkle
+ *			tree blocks but inode still can have data writeback
+ *			in-flight.
+ *
  * Q: What is the difference between I_WILL_FREE and I_FREEING?
  *
  * __I_{SYNC,NEW,LRU_ISOLATING} are used to derive unique addresses to wait
@@ -744,6 +750,7 @@ enum inode_state_flags_enum {
 	I_SYNC_QUEUED		= (1U << 17),
 	I_PINNING_NETFS_WB	= (1U << 18),
 	I_METADATA_WRITEBACK	= (1U << 19),
+	I_VERITY_BUILDING	= (1U << 20),
 };
 
 #define I_DIRTY_INODE (I_DIRTY_SYNC | I_DIRTY_DATASYNC)
diff --git a/include/linux/fsverity.h b/include/linux/fsverity.h
index 087a9855a64a..6854ec5b1310 100644
--- a/include/linux/fsverity.h
+++ b/include/linux/fsverity.h
@@ -64,6 +64,10 @@ struct fsverity_operations {
 	 * i_rwsem is held for write continuously from ->begin_enable_verity()
 	 * through ->end_enable_verity().
 	 *
+	 * I_VERITY_BUILDING flag is set for the duration of the enablement. The
+	 * flag is set right after ->begin_enable_verity() is done and cleared
+	 * after ->end_enable_verity().
+	 *
 	 * Return: 0 on success, -errno on failure
 	 */
 	int (*end_enable_verity)(struct file *filp, const void *desc,
@@ -163,6 +167,23 @@ static inline bool fsverity_active(const struct inode *inode)
 	return false;
 }
 
+/**
+ * fsverity_is_building() - is fs-verity being enabled on the inode
+ * @inode: inode to check
+ *
+ * This checks whether the inode's Merkle tree is currently being built.
+ * While this is the case the file is read-only to userspace and the only writes
+ * allowed are for the fs-verity metadata, although, inode can still have
+ * in-flight data writeback. This becomes false after ->end_enable_verity() has
+ * completed.
+ *
+ * Return: true if fs-verity is being enabled on the inode
+ */
+static inline bool fsverity_is_building(const struct inode *inode)
+{
+	return inode_state_read_once(inode) & I_VERITY_BUILDING;
+}
+
 struct fsverity_info *__fsverity_get_info(const struct inode *inode);
 /**
  * fsverity_get_info - get fsverity information for an inode
@@ -216,6 +237,11 @@ static inline bool fsverity_active(const struct inode *inode)
 	return false;
 }
 
+static inline bool fsverity_is_building(const struct inode *inode)
+{
+	return false;
+}
+
 static inline struct fsverity_info *fsverity_get_info(const struct inode *inode)
 {
 	return NULL;
diff --git a/include/trace/events/writeback.h b/include/trace/events/writeback.h
index 13ee076ccd16..6d0473d0f270 100644
--- a/include/trace/events/writeback.h
+++ b/include/trace/events/writeback.h
@@ -28,7 +28,8 @@
 		{I_DONTCACHE,		"I_DONTCACHE"},		\
 		{I_SYNC_QUEUED,		"I_SYNC_QUEUED"},	\
 		{I_PINNING_NETFS_WB,	"I_PINNING_NETFS_WB"},	\
-		{I_LRU_ISOLATING,	"I_LRU_ISOLATING"}	\
+		{I_LRU_ISOLATING,	"I_LRU_ISOLATING"},	\
+		{I_VERITY_BUILDING,	"I_VERITY_BUILDING"}	\
 	)
 
 /* enums need to be exported to user space */
-- 
2.54.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
