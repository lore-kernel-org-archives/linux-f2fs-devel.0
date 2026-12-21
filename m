Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7519606AB3B
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=If3crtW3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XWXQxf3w;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XQuXAqyd;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIJh73Uw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5tX3PgmUqDiDmQBjwJOoYq1FQSEzw2UOfun1Q16j+4o=; b=If3crtW3NSTaBhzXi3Q99/JIcJ
	MBQ9Pi05zmy8JyPkVvIeOUVoaYmSt8Zie0snS3szRnRCPGTChhbMjwjXU+ypCi9mRYD972I5qYD9z
	Th6aFkROmrD3EGZ8BiSxIRFscDU/zg/tbiQ9vHxhbTj9iwErYFRrHsoPrjDh8LzFLZmw=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfhTb-000000007yt-1wcZ;
	Mon, 21 Dec 2026 17:47:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xfhTa-000000007ym-0a85
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:47:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wVVm8EfuEJ/w0Q/omdpxfcL1yZ0XuAGbIXTgwJdTPLE=; b=XWXQxf3w6XuJE6Z+iKOqSEEv0g
 1YDnShTt3yjyhMnfIuSxOC/3416EllKAZkgXER6frpCVxj52r6/avWNuvsNmmFd3K3AGdRunwdBXB
 dbJlxCW8WEC0kRv8kZeT4VssiQnR6ypsYye3XEJox42xfEfMI+0pRSwGAG8U7ks95Ruk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wVVm8EfuEJ/w0Q/omdpxfcL1yZ0XuAGbIXTgwJdTPLE=; b=XQuXAqyd8LDtDt/ZmU5ZhWdB2/
 91S45E0DyvxE3YYVSA1xiOOJtN6gnsaXMuZFQbZ/Tq5n88tG3xYo0b4uUz/JhRFJ52iMXf0epE8xP
 iBXH0m963zP8d9zTDR/yvVIO5cglEONEGH6+1+TYus+EDlQ5/gY0SVqNFu0isPTnRB6o=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfhTZ-000000000U8-1Pju
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:47:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 067C24590A;
 Mon, 21 Dec 2026 17:47:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 495791F000DD;
 Mon, 21 Dec 2026 17:47:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797875223;
 bh=wVVm8EfuEJ/w0Q/omdpxfcL1yZ0XuAGbIXTgwJdTPLE=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=oIJh73Uw0HSowTSdbnIuE2DhfVi4NVH1obQpc0vXrI3ElFystbLiapgqwoWToH/4L
 JJhpV8WVeJQ4gUAzgnxQA/JRXILhSADD4M+u+Enl/wBLX5D/PI5jgmbauiOYaHMkLs
 9wFEkKPwJwlDqv01mZhDUKo8hZLjA0f6sbj+VhJcW/D5AxlODwls0NruLbTvEucwWU
 Pf/b5nOVWU8oKdOi089vUi6djsQ+QXnEh9O2flyfYDKU1HiC7r3Pqf9/OpMQsowPor
 eojkjQ/Xbb+AurqVr69SckosCuq4tiE3P5AYQuyW3dpij3VN76j7h6j78j0EHNjs2E
 6I2PKFUfHeHPg==
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
 "linux-ext4" <linux-ext4@vger.kernel.org>,
 "linux-btrfs" <linux-btrfs@vger.kernel.org>,
 "linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
 "Eric Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Carlos Maiolino" <cem@kernel.org>, "fsverity" <fsverity@lists.linux.dev>,
 "linux-xfs" <linux-xfs@vger.kernel.org>
Date: Mon, 21 Dec 2026 18:46:21 +0100
Message-ID: <20261221174645.47242-4-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221174645.47242-1-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xfhTZ-000000000U8-1Pju
Subject: [f2fs-dev] [PATCH v23 03/27] fs,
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Every filesystem that supports fs-verity keeps a private runtime inode
flag, *_VERITY_IN_PROGRESS, meaning that the Merkle tree is currently
being built.  ext4 and f2fs use it to let the write paths recognize the
special writes done while the tree is under construction.  All of them
also used it to reject a concurrent enable with -EBUSY. From recently,
those checks are unreachable: a concurrent enable now waits on the inode
lock for the whole Merkle tree build, and then fails with -EEXIST if the
first one succeeded.

Hoist this flag into the VFS as a new inode state flag,
I_VERITY_BUILDING, and manage its lifetime in the generic fs-verity
enable path. The flag is set after ->begin_enable_verity() succeeds and
cleared after ->end_enable_verity() returns (both on the success and the
rollback paths). Add the concurrent-enable guard.

Use the new flag to restore the -EBUSY behavior FS_IOC_ENABLE_VERITY
has had. Fail with -EBUSY if verity is already being enabled.  The check
is racy, so an enable that races still waits and then fail with -EEXIST.

A new helper, fsverity_is_building(), is provided for filesystems to
query the flag. No filesystem uses it yet; the per-fs flags are
converted in following patches.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 Documentation/filesystems/fsverity.rst | 10 ++++++----
 fs/verity/enable.c                     | 25 ++++++++++++++++++++++++-
 include/linux/fs.h                     |  7 +++++++
 include/linux/fsverity.h               | 26 ++++++++++++++++++++++++++
 include/trace/events/writeback.h       |  3 ++-
 5 files changed, 65 insertions(+), 6 deletions(-)

diff --git a/Documentation/filesystems/fsverity.rst b/Documentation/filesystems/fsverity.rst
index 0c6b58f66f38..c4fec635d081 100644
--- a/Documentation/filesystems/fsverity.rst
+++ b/Documentation/filesystems/fsverity.rst
@@ -155,10 +155,11 @@ with the file, then mark the file as a verity file.  This ioctl may
 take a long time to execute on large files, and it is interruptible by
 fatal signals.  The inode lock is held for the duration, so other
 operations on the file that need it (e.g. chmod, chown, unlink, and
-direct I/O reads) will wait until the ioctl finishes.  This includes a
-concurrent FS_IOC_ENABLE_VERITY on the same file, which waits and then
-fails with EEXIST if the first one succeeded.  (Older kernels instead
-fail immediately with EBUSY in this case.)
+direct I/O reads) will wait until the ioctl finishes.  A concurrent
+FS_IOC_ENABLE_VERITY on the same file usually fails immediately with
+EBUSY.  However, if it races with the start or end of the first one,
+it can instead wait and then fail with EEXIST if the first one
+succeeded.  Callers should be prepared to handle either error.
 
 FS_IOC_ENABLE_VERITY checks for write access to the inode.  However,
 it must be executed on an O_RDONLY file descriptor and no processes
@@ -177,6 +178,7 @@ FS_IOC_ENABLE_VERITY can fail with the following errors:
 - ``EACCES``: the process does not have write access to the file
 - ``EBADF``: the file descriptor is not open for reading
 - ``EBADMSG``: the builtin signature is malformed
+- ``EBUSY``: this ioctl is already running on the file
 - ``EEXIST``: the file already has verity enabled
 - ``EFAULT``: the caller provided inaccessible memory
 - ``EFBIG``: the file is too large to enable verity on
diff --git a/fs/verity/enable.c b/fs/verity/enable.c
index 364a1d61bc7a..4f6bc8a2b57e 100644
--- a/fs/verity/enable.c
+++ b/fs/verity/enable.c
@@ -251,13 +251,26 @@ static int enable_verity(struct file *filp,
 
 	trace_fsverity_enable(inode, &params);
 
+	/*
+	 * Fail fast with -EBUSY if verity is already being enabled, instead of
+	 * blocking on the inode lock for the whole Merkle tree build.  This
+	 * check is racy, but that's fine: an enable that gets past it just
+	 * waits for the inode lock, then fails with -EEXIST if the other one
+	 * succeeded, or proceeds if it failed.
+	 */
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
@@ -270,6 +283,10 @@ static int enable_verity(struct file *filp,
 	if (err)
 		goto out_unlock;
 
+	spin_lock(&inode->i_lock);
+	inode_state_set(inode, I_VERITY_BUILDING);
+	spin_unlock(&inode->i_lock);
+
 	/* Build the Merkle tree. */
 	BUILD_BUG_ON(sizeof(desc->root_hash) < FS_VERITY_MAX_DIGEST_SIZE);
 	err = build_merkle_tree(filp, &params, desc->root_hash);
@@ -309,6 +326,9 @@ static int enable_verity(struct file *filp,
 
 	/* Tell the filesystem to finish enabling verity on the file. */
 	err = vops->end_enable_verity(filp, desc, desc_size, params.tree_size);
+	spin_lock(&inode->i_lock);
+	inode_state_clear(inode, I_VERITY_BUILDING);
+	spin_unlock(&inode->i_lock);
 	if (err) {
 		fsverity_err(inode, "%ps() failed with err %d",
 			     vops->end_enable_verity, err);
@@ -336,6 +356,9 @@ static int enable_verity(struct file *filp,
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
