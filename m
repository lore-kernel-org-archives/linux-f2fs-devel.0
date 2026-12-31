Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 956A8606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 31 Dec 2026 03:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=nITEng5w;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ficKZASs;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bRwLTFSn;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fv2fHk69
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gnQ97fCUN78EOYrF/VH1+fcpTIGbCRMMJ5+VRa9a5kA=; b=nITEng5woevvbLj21CrKiiyQDS
	OhvmkdLf2MVWkl3JUQOrNGLrodtoML/6vTKZqJVTWZOe7SGKvQibQEula++Te/upcGUeTayNd99l4
	nZKH2wdc1+1Jj6Krb0drc4suQSD1PD+Dx1jYJYI51L/mTap77oIn6rvytGLynoEzkyKA=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xj6bl-000000001BL-1I2a;
	Thu, 31 Dec 2026 03:13:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xj6bj-000000001B1-1NFt
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 03:13:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=B+0+s2l9qZOKyEw8psWcOsjjaA4Fan0QiskGyG9YN48=; b=ficKZASs+08CuzAhGHI2lNK1q2
 Edxq3AyvP7NNRr90SaoiyP9QiMqZR0xog/2CNNX8g+dI5QKe2szCFko2vt+CdbvJixR6af6zxCor7
 S91SmLjijSe+jKHCQzxTv5dZmy1e4j4CJGiYItMGIjJS5DZHRFZDfHKlycaIoqgZzoyk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=B+0+s2l9qZOKyEw8psWcOsjjaA4Fan0QiskGyG9YN48=; b=bRwLTFSn51n14Ci3EujeBaGDAR
 lNgbjv0NqM51O+XaFHf9MLtXnccMJYgoELcCrb3cx58BvOjaFKGap0L/UeewVxFr1vfXaxab86eJ6
 zD+MPwNh/5oFjqAvEsEhInu45KNVjA/ks+m3aK3mHCH9MK96SouubNb2CMQTNX2TD+Sk=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xj6bi-000000008Jc-3O5q
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 03:13:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 535E641FE9
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 31 Dec 2026 03:13:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 660D01F000DA;
 Thu, 31 Dec 2026 03:13:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798686813;
 bh=B+0+s2l9qZOKyEw8psWcOsjjaA4Fan0QiskGyG9YN48=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=fv2fHk69nLjnf34RqtFAxKq4wVYIy67Z1iB7kjnqOCDAPr7NdPPgQ+t9gjsAteam7
 DTZbzc2ucPBWuesTSEB59ED+F/jDdhg2eJSqKomRjlyOJ8o6BvXnhvZ5Xct8u507f1
 Lccuch3Xpa3fp2T/KPBXDnHuRatqzkEVBPgUrnAHhiCr8BBIxOk2Esy0eROm9rTDcA
 alAe6EaK0XR0FMjGqvDDjvv/RGtq5UK8QF1qJts7xFSWj7WT0PgYKgzKX9gUQNig7i
 kHE8wnjxLHBkTnWwvEDjjv1G8ShI1F0ZuexTsnoNFQE857eLj1DFc2AOEBH+gnZ4oM
 juMQxwQYSzzpw==
To: jaegeuk@kernel.org
Date: Thu, 31 Dec 2026 11:13:19 +0800
Message-ID: <20261231031319.3201008-2-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261231031319.3201008-1-chao@kernel.org>
References: <20261231031319.3201008-1-chao@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xj6bi-000000008Jc-3O5q
Subject: [f2fs-dev] [PATCH 2/2] fsck.f2fs: fix to keep the whole
 roll-forward node chain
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
Cc: linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

traverse_dnodes() only marks the chain nodes of fsynced inodes in
ckpt_valid_map. The chain also has nodes of other inodes, e.g. dnodes
written by writeback or after the last fsync. If a segment only holds
such nodes, it looks free to find_next_free_block(), and fsck may place
a new node there, e.g. the inode rebuilt by f2fs_rebuild_qf_inode().

The new node has the current cp_ver and next_blkaddr = 0, so in the next
mount find_fsync_dnodes() treats it as the last node of the chain. All
fsynced dnodes after it are not recovered, without any error.

In a test, fsck wrote the rebuilt quota inodes over the 168th-170th of
214 chain nodes:

FSYNCDBG: BUG reserve_new_block allocates chain node blkaddr 287232 type 3 nid 4 ofs 0

and the kernel stopped walking the chain there:

F2FS-fs (vdd): do_recover_data: dnode: (recoverable: 168, fsynced: 147, total: 168), ...

Mark every recoverable node in the chain in ckpt_valid_map, as the kernel
walks the whole chain.

Fixes: de7bcc843a0b ("f2fs-tools: fix to skip block allocation for fsynced data")
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fsck/mount.c | 30 ++++++++++++++++++++++++------
 1 file changed, 24 insertions(+), 6 deletions(-)

diff --git a/fsck/mount.c b/fsck/mount.c
index c6e7bb6..e838eb6 100644
--- a/fsck/mount.c
+++ b/fsck/mount.c
@@ -3962,14 +3962,10 @@ next:
 	return err;
 }
 
-static int do_record_fsync_data(struct f2fs_sb_info *sbi,
-					struct f2fs_node *node_blk,
-					block_t blkaddr)
+static int do_record_fsync_node(struct f2fs_sb_info *sbi, block_t blkaddr)
 {
 	unsigned int segno, offset;
 	struct seg_entry *se;
-	unsigned int ofs_in_node, addrs;
-	int err = 0, recorded = 0;
 
 	segno = GET_SEGNO(sbi, blkaddr);
 	se = get_seg_entry(sbi, segno);
@@ -3986,6 +3982,20 @@ static int do_record_fsync_data(struct f2fs_sb_info *sbi,
 
 	se->ckpt_valid_blocks++;
 	f2fs_set_bit(offset, (char *)se->ckpt_valid_map);
+	return 0;
+}
+
+static int do_record_fsync_data(struct f2fs_sb_info *sbi,
+					struct f2fs_node *node_blk,
+					block_t blkaddr)
+{
+	unsigned int segno, offset;
+	struct seg_entry *se;
+	unsigned int ofs_in_node, addrs;
+	int err = 0, recorded = 0;
+
+	if (do_record_fsync_node(sbi, blkaddr))
+		return 1;
 
 	MSG(1, "do_record_fsync_data: [node] ino = %u, nid = %u, blkaddr = %u\n",
 	    ino_of_node(node_blk), ofs_of_node(node_blk), blkaddr);
@@ -4068,8 +4078,16 @@ static int traverse_dnodes(struct f2fs_sb_info *sbi,
 
 		entry = get_fsync_inode(inode_list,
 					ino_of_node(node_blk));
-		if (!entry)
+		if (!entry) {
+			/*
+			 * The kernel walks the whole chain during roll-forward
+			 * recovery, so keep the nodes of non-fsynced inodes
+			 * too, otherwise a new block allocated by fsck can
+			 * overwrite one of them and cut the chain.
+			 */
+			do_record_fsync_node(sbi, blkaddr);
 			goto next;
+		}
 
 		err = do_record_fsync_data(sbi, node_blk, blkaddr);
 		if (err) {
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
