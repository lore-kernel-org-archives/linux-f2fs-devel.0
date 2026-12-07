Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39517606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:18:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=XCO0eGt+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HmneoXjb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=GgAn6VZ6;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3jtAZ+W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ps/VC0FwmuaeShc1adl3z4FQ29HVfugCQnggGmWt/jU=; b=XCO0eGt+uWANPBwVOY8V8un0q7
	OLvlDzwwQXqcyIEhpoCK7WAk3DItlV25sTOy5fmfDNeaQu382RA/lAffFIyH29zNTT00rJxxBjdVq
	a3xhjC9GQHBSCZmKDUqjtX/W9wJJu6FXuourF9TPoqAI3keVze74u4moYeaSq3+BWte4=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaWjd-000000003CJ-3zjQ;
	Mon, 07 Dec 2026 11:18:21 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xaWjd-000000003C8-0OsL
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 11:18:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=G8Fi95hmFZONedUpYYBLQ83ZbA4O6nR+rtAIJIatkao=; b=HmneoXjbilZsg5AffJkqnZi15z
 I5ZZFOz7Qaq8Uk0bhnJzLWsX2qce4VwpI9mr0wOnslLJJn6cAvd+eocUSENfP85pBufE9+Efw3jdC
 6DD1CmsIk2ed2WKyXR31lx1/QoWD4+MEbsLRPpdvHzeiNaj6WO2LCsk4gHYK1Vexj71w=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=G8Fi95hmFZONedUpYYBLQ83ZbA4O6nR+rtAIJIatkao=; b=GgAn6VZ6NtAe5FtkKMD53k+Xds
 H+AHz6q1weweYXEBwd9b8RPAVD2J1+0bZA7SFLVzJ0eLVavHimRnb3H9wU2fbJnhxr79IDRWeSROF
 LJzFkgSstxU39zKVcpMTHD8NG9xK1Wb5dM3is5ZgDfX/i8qoTIsayITIhmq3ytx0Zkxk=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaWjb-0000000068U-1tNz
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 11:18:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DEB5361FB0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon,  7 Dec 2026 11:18:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6C4C1F00A13;
 Mon,  7 Dec 2026 11:18:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796642293;
 bh=G8Fi95hmFZONedUpYYBLQ83ZbA4O6nR+rtAIJIatkao=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=M3jtAZ+Wk1xN2+HqQna/aXocZOxHmdUG5dxgQxG1VLRNb93wzcysybBfh4A7w7WN/
 a8z09sDIBcSdHDp97VGDJeVsUFbMjYBdrH5aQOPYDLqqYjKGCdU9Z6yCBaWwMlgS9K
 ExLmUL5VfadxgtKNfeaUKzCDIt51kjXE2Hm6b+UiUq2rti6pG0EwUplH8qTLvOyvBK
 mSbiJwg1usAhB/RYQdF3tm8/lO1DbrVFanjBZtrCS9is2X/J5geyrnDYw5zIuG39c9
 UkaWly1otTvhuQ9O2jCCkS77PRTRKPO/lpCieR+CECXTM1QW6pmMF3lbaAzOL3Jm2M
 x7xCLguY9MVTg==
To: jaegeuk@kernel.org
Date: Mon,  7 Dec 2026 11:18:06 +0000
Message-ID: <20261207111801.3397360-10-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207111801.3397360-6-chao@kernel.org>
References: <20261207111801.3397360-6-chao@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xaWjb-0000000068U-1tNz
Subject: [f2fs-dev] [PATCH 5/5] f2fs: support no-wait in timestamp update
 and suid/sgid removal on write
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Chao Yu via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Chao Yu <chao@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

f2fs_write_checks() calls file_modified(), which ignores IOCB_NOWAIT, so
a no-wait write may block in file_remove_privs() -> notify_change() ->
f2fs_setattr() when it needs to remove suid/sgid. kiocb_modified()
should be used instead, it returns -EAGAIN for no-wait write rather than
blocking.

However, since commit 85c871a02b03 ("fs: add support for non-blocking
timestamp updates"), generic_update_time() refuses to update timestamps
for IOCB_NOWAIT if the filesystem implements ->dirty_inode, as
->dirty_inode may block:

int generic_update_time(struct inode *inode, enum fs_update_time type,
		unsigned int flags)
{
	...
	if ((flags & IOCB_NOWAIT) && inode->i_sb->s_op->dirty_inode)
		return -EAGAIN;
	...
}

f2fs implements ->dirty_inode, so w/ kiocb_modified() alone, every
no-wait write which needs to update mtime/ctime, i.e. almost every
no-wait overwrite, would fail w/ -EAGAIN:

xfs_io -f -d -c "pwrite -q 0 8192" -c fsync /mnt/f2fs/file
sleep 1
xfs_io -d -c "pwrite -N -V 1 0 4096" /mnt/f2fs/file
pwrite: Resource temporarily unavailable

f2fs_dirty_inode() doesn't block, it only adds the inode to the dirty
list w/ spinlock held, so let's implement ->update_time for regular
file, which calls inode_update_time() and __mark_inode_dirty() directly,
as suggested by the comment in generic_update_time(), to update
timestamps for IOCB_NOWAIT as well, and then use kiocb_modified() in
f2fs_write_checks(), then above no-wait overwrite succeeds:

wrote 4096/4096 bytes at offset 0

Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/file.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 4d7e59408308..b2de8ff6fbb7 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -1395,6 +1395,22 @@ int f2fs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	return err;
 }
 
+/*
+ * f2fs_dirty_inode() doesn't block, so timestamps can be updated for
+ * IOCB_NOWAIT as well, generic_update_time() refuses that for any
+ * filesystem w/ ->dirty_inode.
+ */
+static int f2fs_file_update_time(struct inode *inode,
+				 enum fs_update_time type, unsigned int flags)
+{
+	int dirty = inode_update_time(inode, type, flags);
+
+	if (dirty <= 0)
+		return dirty;
+	__mark_inode_dirty(inode, dirty);
+	return 0;
+}
+
 const struct inode_operations f2fs_file_inode_operations = {
 	.getattr	= f2fs_getattr,
 	.setattr	= f2fs_setattr,
@@ -1404,6 +1420,7 @@ const struct inode_operations f2fs_file_inode_operations = {
 	.fiemap		= f2fs_fiemap,
 	.fileattr_get	= f2fs_fileattr_get,
 	.fileattr_set	= f2fs_fileattr_set,
+	.update_time	= f2fs_file_update_time,
 };
 
 static int fill_zero(struct inode *inode, pgoff_t bidx,
@@ -5759,7 +5776,7 @@ static ssize_t f2fs_write_checks(struct kiocb *iocb, struct iov_iter *from)
 	 * Do it after zeroing post-EOF data, so that a failed write won't
 	 * update timestamps or remove suid/sgid.
 	 */
-	err = file_modified(file);
+	err = kiocb_modified(iocb);
 	return err ? err : count;
 }
 
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
