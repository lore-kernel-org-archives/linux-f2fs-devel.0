Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89EBB606A321
	for <linux-f2fs-devel@archiver.kernel.org>; Sun, 27 Dec 2026 08:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=e3baIg+n;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RL6d7DDM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PFqEsPAp;
	dkim=neutral header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PX3YOvJo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-Id:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=4zTsr7SGRYs38ZN22dk1JA9RAPg8aJmglWNeXNK6nbw=; b=e3baIg+nkCBQlf1MXvKvVU8BAe
	alr1zO+YJEZshUdAHmRrUwD88WP1gwVzkdVBA3wlywSLx3BNvxU3e1uVD97f6v+ngG5v/CDAi9iSu
	dA8Yt3k74RxXj09r7qhWouBNaRk1aYeNTyRBA6ILiINy8/UELtwxgjK1uJ2U9aAbcjY0=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xhjPL-000000005Rq-2wuR;
	Sun, 27 Dec 2026 08:15:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <shawnq1@163.com>) id 1xhjPJ-000000005Rh-2v97
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 08:15:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-Id:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FWn2DFx4WZC5PFoYE5OZAHyS4GWmgHq0S6ck7LOrlXo=; b=RL6d7DDMg7Dl53eUGyGUO+ASxG
 voTZe4cERWBGa78J+zZ58NeCYLKj73eUwIHiYKGzJCpLaUAGVTn1ViEMhrMXsHgeRd33nedAsu5OO
 fq2JeA+7qIZt29gf9LSaBVuRJzO8eZl6htam4YLTN5Xd/+p0xBvi9GPDAKX2SBMpENtg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FWn2DFx4WZC5PFoYE5OZAHyS4GWmgHq0S6ck7LOrlXo=; b=PFqEsPApQ8EraeK+qYw6c6vwBw
 UCTCq2wSJz7FRutPFCS6xMJOIrAaLiOgikqDhnS5++z1neR1a297BKHvI0m5Nv0EKNDmWYWjxYxDb
 aSypOn9ExXly/HHj60o1/7ziZGgycf5ecW4RsmC5JyulAozHbZvwEEkjr4LlTlm4+GvE=;
Received: from m16.mail.163.com ([117.135.210.4])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xhjPH-000000002Vg-3vED
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 08:15:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=FW
 n2DFx4WZC5PFoYE5OZAHyS4GWmgHq0S6ck7LOrlXo=; b=PX3YOvJoa18jgfwzqH
 8b7Pft15hKsd/BAp4v5FZonkL7oSHC/dKTxvigsHRV1CdspNCMX4353dBrGe0fDF
 413glU6oLfyEo246ocxz+S6EUKsT2Ax9+kNeyQ06q2CwQFW3RMQLDsY38p1NpXzG
 T1PMf9wxB8RmkNOOB8MWduLRM=
Received: from shaos.localdomain (unknown [])
 by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id
 _____wD3j9T2yDBroZ0OSA--.39055S2; 
 Sun, 27 Dec 2026 16:14:47 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: jaegeuk@kernel.org
Date: Sun, 27 Dec 2026 08:14:46 +0000
Message-Id: <20261227081446.3016550-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3j9T2yDBroZ0OSA--.39055S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXFWfXw15Zr1fKFyfZrWrKrg_yoWrArW8pF
 4rGrWrKrWDAFy8urW0yr1j9wnYvFyxJr4UZFZ3K347Aa4UWw1rtF18tasI9F47JrW8Ar12
 qa4Ut34Uuw47AaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jYXdbUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8RdWZGswyPdhWAAA3J
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xhjPH-000000002Vg-3vED
Subject: [f2fs-dev] [PATCH] f2fs: protect immutable inode attributes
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


The VFS requires CAP_LINUX_IMMUTABLE when the immutable bit changes, but
it does not reject changes to other file attributes when an inode is
already immutable. F2FS therefore allows an owner to change flags and the
project ID while retaining FS_IMMUTABLE_FL. Some flag changes can convert
inline data before a later error, leaving the immutable inode modified.

F2FS also enables large folios for immutable, non-compressed regular files
when loading an inode. Clearing FS_IMMUTABLE_FL on an active inode leaves
large-folio support enabled, while F2FS's large-folio read path requires
the inode to remain immutable. The inode then stays unusable for reads,
writes, and truncation until it is evicted and reloaded.

Reject non-immutable flag changes on immutable inodes. When large-folio
support is active, reject changes to other flags and project ID while
allowing the immutable bit to be restored or cleared by itself. Capture the
original immutable state in f2fs_fileattr_set() so a single update can set
immutability and change the project ID together, while project changes on
an inode that was already immutable remain rejected.

Fixes: 9b1bb01c8ae7 ("f2fs: convert to fileattr")
Fixes: 05e65c14ea59 ("f2fs: support large folio for immutable non-compressed case")
Cc: stable@vger.kernel.org

Tested: build of fs/f2fs/file.o.
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
 fs/f2fs/file.c | 27 ++++++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index cf095978fad45..94e8db7680a34 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -2214,6 +2214,15 @@ static int f2fs_setflags_common(struct inode *inode, u32 iflags, u32 mask)
 	/* mask can be shrunk by flags_valid selector */
 	iflags &= mask;
 
+	if (IS_IMMUTABLE(inode) &&
+	    ((iflags ^ masked_flags) & ~F2FS_IMMUTABLE_FL))
+		return -EPERM;
+
+	if (!IS_IMMUTABLE(inode) &&
+	    mapping_large_folio_support(inode->i_mapping) &&
+	    ((iflags ^ masked_flags) & ~F2FS_IMMUTABLE_FL))
+		return -EOPNOTSUPP;
+
 	/* Is it quota file? Do not allow user to mess with it */
 	if (IS_NOQUOTA(inode))
 		return -EPERM;
@@ -3509,7 +3518,8 @@ int f2fs_transfer_project_quota(struct inode *inode, kprojid_t kprojid)
 	return err;
 }
 
-static int f2fs_ioc_setproject(struct inode *inode, __u32 projid)
+static int f2fs_ioc_setproject(struct inode *inode, __u32 projid,
+			       bool was_immutable)
 {
 	struct f2fs_inode_info *fi = F2FS_I(inode);
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
@@ -3533,6 +3543,9 @@ static int f2fs_ioc_setproject(struct inode *inode, __u32 projid)
 	if (projid_eq(kprojid, fi->i_projid))
 		return 0;
 
+	if (was_immutable || mapping_large_folio_support(inode->i_mapping))
+		return -EPERM;
+
 	err = -EPERM;
 	/* Is it quota file? Do not allow user to mess with it */
 	if (IS_NOQUOTA(inode))
@@ -3563,7 +3576,8 @@ int f2fs_transfer_project_quota(struct inode *inode, kprojid_t kprojid)
 	return 0;
 }
 
-static int f2fs_ioc_setproject(struct inode *inode, __u32 projid)
+static int f2fs_ioc_setproject(struct inode *inode, __u32 projid,
+			       bool was_immutable)
 {
 	if (projid != F2FS_DEF_PROJID)
 		return -EOPNOTSUPP;
@@ -3600,6 +3614,7 @@ int f2fs_fileattr_set(const struct mnt_idmap *idmap,
 	struct inode *inode = d_inode(dentry);
 	u32 fsflags = fa->flags, mask = F2FS_SETTABLE_FS_FL;
 	u32 iflags;
+	bool was_immutable = IS_IMMUTABLE(inode);
 	int err;
 
 	if (unlikely(f2fs_cp_error(F2FS_I_SB(inode))))
@@ -3616,9 +3631,15 @@ int f2fs_fileattr_set(const struct mnt_idmap *idmap,
 	if (f2fs_mask_flags(inode->i_mode, iflags) != iflags)
 		return -EOPNOTSUPP;
 
+	if ((IS_IMMUTABLE(inode) ||
+	     mapping_large_folio_support(inode->i_mapping)) &&
+	    fa->fsx_projid != from_kprojid(&init_user_ns,
+					    F2FS_I(inode)->i_projid))
+		return -EPERM;
+
 	err = f2fs_setflags_common(inode, iflags, f2fs_fsflags_to_iflags(mask));
 	if (!err)
-		err = f2fs_ioc_setproject(inode, fa->fsx_projid);
+		err = f2fs_ioc_setproject(inode, fa->fsx_projid, was_immutable);
 
 	return err;
 }
-- 
2.47.1



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
