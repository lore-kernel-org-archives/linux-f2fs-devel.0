Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93536606A690
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZtMdMIjI;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jfhpaQ/H;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ByHKLFO/;
	dkim=neutral header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mQX+aqAM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-Id:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=1jAopGgGowF1+YpHFEH51gBGrIgakYczaxx8bWWv+4o=; b=ZtMdMIjIHoG+EYOWorzqDZ8B1Y
	lRtZzKIrqmeAeuS/68OptguHDJFIAYjndbXEssGdTDMgghK/rtijZj2zw9PlMKu8OEYjNCi3uRnDy
	uGGOoy702ZxClrJ0PeJhhA89PleUEQIr9bxAUNY6yxS0thZPpmfhL+J3VxHKJKbdjCac=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiBN2-000000007j6-1f2A;
	Mon, 28 Dec 2026 14:06:40 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <shawnq1@163.com>) id 1xiBN0-000000007ix-36C2
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 14:06:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-Id:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=RSa2ZPiFPW2m25mqq69Ch/xcdeC28yVlCKMTBTU9VF0=; b=jfhpaQ/HxEOUwz+mxTA7WFb6xF
 uVkbJyeIip0Sq5YKzjZz4fq6zOID5HlwA6qOOUlu4i+JPzcPZf0VokQnlaDAYjrQaraM52jZfR28v
 o5PIWy+fBDFM26Mgbx6dakNK4OriPvW+R5Yz2Sr5dm4UtgY01JtzgrS/v7PVNtW5tj2k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=RSa2ZPiFPW2m25mqq69Ch/xcdeC28yVlCKMTBTU9VF0=; b=ByHKLFO/PK4vTMBvymg78UfjEy
 4HVQAjxtksGxbF9YcNbo5I7B+6syERJaLcTN8wbIkd2mZiBzYNRNj9nXypbJllJvYsNc7e5LxWQAU
 ds3XKlhhPZYQt6WTT885/RZR7tbvt4B9gxKfOTmvS16MrNHFKXf2ABa7j/RHckzP29ic=;
Received: from m16.mail.163.com ([220.197.31.3])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiBMy-000000002gv-44E7
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 14:06:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=RS
 a2ZPiFPW2m25mqq69Ch/xcdeC28yVlCKMTBTU9VF0=; b=mQX+aqAMwy9W0IbW+6
 sbAlMplnCledbrcWgtkzGlrTxC4vYQlIUd2AOYusHbohY6QKfIIKkgcv14gLSoVd
 rznDl6wRKFycj7F0jG7Ee22x8ca2CfP5k1kIZ0VnrJXUhwC1Soah4RilTFcqUA9P
 QVpg5YCvuAZhH72Ezy7DZ071Y=
Received: from shaos.localdomain (unknown [])
 by gzsmtp3 (Coremail) with SMTP id PigvCgDHH0PebDJrpluHOg--.14543S2;
 Mon, 28 Dec 2026 22:06:23 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: jaegeuk@kernel.org
Date: Mon, 28 Dec 2026 14:06:22 +0000
Message-Id: <20261228140622.3605772-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PigvCgDHH0PebDJrpluHOg--.14543S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGr4xWrW7Ary7JryftrWfAFb_yoW5Zr1xpF
 yrKa1rGrZ8WFy7WrnakF4F93WF9Fn2kr4UWrZxX3WayFn8Gw1SqFyxt34j9FZ8Jr48Gr1q
 qanFg3W5uwn8GrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jeXdbUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8R+5x2sybN+RuwAA3Q
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xiBMy-000000002gv-44E7
Subject: [f2fs-dev] [PATCH] f2fs: reject unsafe size changes on released
 compressed files
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



f2fs_zero_post_eof_page() writes back the partial last page when strict
fsync mode extends a file. If compressed blocks were released, this can
turn released cluster slots into raw writes and corrupt file data and
block accounting.

Keep rejecting non-cluster-aligned size changes on released compressed
files. Also reject growth in strict mode when the old EOF is not page
aligned, because that is the case that writes back the released tail
cluster. Cluster-aligned sparse growth from a page-aligned old EOF does
not write the old tail page and remains allowed.

Check the rejected size conditions before setattr_prepare() handles
ATTR_KILL_PRIV, but still run setattr_prepare() with that bit removed.
This preserves its size and permission checks without removing file
capabilities for a truncate that will fail.

Fixes: 5eced87b7d19 ("f2fs: fix to zero post-EOF data when extending file size")
Cc: stable@vger.kernel.org

Tested: build of fs/f2fs/file.o.
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
 fs/f2fs/file.c | 31 ++++++++++++++++++++++++++++---
 1 file changed, 28 insertions(+), 3 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index cf095978fad45..ebc8720ea2531 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -1126,18 +1126,45 @@ static void __setattr_copy(const struct mnt_idmap *idmap,
 #define __setattr_copy setattr_copy
 #endif
 
+static bool f2fs_compress_released_size_invalid(struct inode *inode,
+						loff_t new_size)
+{
+	struct f2fs_inode_info *fi = F2FS_I(inode);
+	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
+	loff_t old_size = i_size_read(inode);
+
+	if (!is_inode_flag_set(inode, FI_COMPRESS_RELEASED))
+		return false;
+
+	if (!IS_ALIGNED(new_size, F2FS_BLK_TO_BYTES(sbi, fi->i_cluster_size)))
+		return true;
+
+	return F2FS_OPTION(sbi).fsync_mode == FSYNC_MODE_STRICT &&
+		new_size > old_size && !IS_ALIGNED(old_size, PAGE_SIZE);
+}
+
 int f2fs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 		 struct iattr *attr)
 {
 	struct inode *inode = d_inode(dentry);
 	struct f2fs_inode_info *fi = F2FS_I(inode);
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
+	bool invalid_compress_size = false;
+	bool killpriv = attr->ia_valid & ATTR_KILL_PRIV;
 	int err;
 
 	if (unlikely(f2fs_cp_error(sbi)))
 		return -EIO;
 
+	if (attr->ia_valid & ATTR_SIZE)
+		invalid_compress_size =
+			f2fs_compress_released_size_invalid(inode, attr->ia_size);
+	if (invalid_compress_size && killpriv)
+		attr->ia_valid &= ~ATTR_KILL_PRIV;
+
 	err = setattr_prepare(idmap, dentry, attr);
+	if (invalid_compress_size && killpriv)
+		attr->ia_valid |= ATTR_KILL_PRIV;
 	if (err)
 		return err;
 
@@ -1160,9 +1187,7 @@ int f2fs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 			return -EPERM;
 		if (!f2fs_is_compress_backend_ready(inode))
 			return -EOPNOTSUPP;
-		if (is_inode_flag_set(inode, FI_COMPRESS_RELEASED) &&
-			!IS_ALIGNED(attr->ia_size,
-			F2FS_BLK_TO_BYTES(sbi, fi->i_cluster_size)))
+		if (invalid_compress_size)
 			return -EINVAL;
 
 		if (f2fs_is_pinned_file(inode)) {



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
