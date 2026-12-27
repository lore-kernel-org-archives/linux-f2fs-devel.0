Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7563C606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Sun, 27 Dec 2026 08:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=S7UQ3Dh5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CibH/IJs;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YWjADIlo;
	dkim=neutral header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=L+Nyrpge
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-Id:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=5VM7r2kstjLDMW5D/IftLMoEykQiAOG/OMh3P3g88ww=; b=S7UQ3Dh5cvdcy1g+yKsTK8pzjF
	2lodQFmUewQgRZOtGkIjwhdT4jlrIi1Q/XT8ztQ+CDwmY+0kcd3PkOQ5dGp2k+hhTMU6AP53cYXQj
	6+ZCVfEq9fGzDEIrkl8M2o86grkYabl1/f/895sdViigl/Jcajz/SGR6aQoBesy/C8Z8=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xhjPK-000000005iJ-1bBl;
	Sun, 27 Dec 2026 08:15:10 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <shawnq1@163.com>) id 1xhjPJ-000000005iA-19XR
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 08:15:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-Id:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=y+hQvZsnnulfH7whjOlqAYUE6R7D5IXNvuobd/S8iS8=; b=CibH/IJsHSfx/DJCt4T2YXrZ7C
 OTW3L/PKcF1dH96Ux5s5lTxbHFMox1+EonOKx3AQh0h8uJq4j+2vzTNxc2nzMvW6wq3ZjWaxsM+eR
 SzMdvTysHulSlrRVKLvZDUmg+LEDMPFauRiY3zqqwFYXdGALyzy+ucjbTlzTtX702bIA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=y+hQvZsnnulfH7whjOlqAYUE6R7D5IXNvuobd/S8iS8=; b=YWjADIloI96HwuYJTr6nQDngC2
 MMsJMQb6+/pfY9uUjm4ElX3ItVUIxLzioqx6DNc7NbeuZyCjzK4UalnrRj8/jqtgyVSIttk86z7FS
 rAqx5uyjt/WrXDb2Q2VxdwRUeEmLXikuYV6qZ+AfG7gUvs6ujKXBKozQ1H2B5oW4v1mo=;
Received: from m16.mail.163.com ([117.135.210.2])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xhjPI-0000000040t-0kAi
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 08:15:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=y+
 hQvZsnnulfH7whjOlqAYUE6R7D5IXNvuobd/S8iS8=; b=L+NyrpgeJ1jaWdwXTJ
 Ehtpam7PiXnmJfbFOsd6Mf1dd3Qlbny0X9017k9V+VuHYo6woccJJgLJ3TojSZjm
 +W7xw5ZPvnxhk5MsLWiMGbe27fiU8co7lvPuuEZfJOtlxYBA/OvCcHGKPhq8kyy+
 reYCPzuwiotm5IUfkFJvBHLz8=
Received: from shaos.localdomain (unknown [])
 by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id
 _____wD33xb0yDBr0cE0Sw--.12402S2; 
 Sun, 27 Dec 2026 16:14:45 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: jaegeuk@kernel.org
Date: Sun, 27 Dec 2026 08:14:44 +0000
Message-Id: <20261227081444.3016508-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD33xb0yDBr0cE0Sw--.12402S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXr43WFyxtw1rGr4kXFyUGFg_yoW5Zw47pF
 9xuF1rKr4kGa4UWrnaqa15Zr9akFyUua1UKrZ3X3Z7tw4jvr1SgF95ta4UZr98GFWkXr1a
 qF4vk34xXFyUCaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jYZXrUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8RVWZGswyPVhNwAA3m
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xhjPI-0000000040t-0kAi
Subject: [f2fs-dev] [PATCH] f2fs: clear dirty file list after failed
 DATA_FLUSH remount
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


A failed remount can temporarily enable DATA_FLUSH before validating the
new options. A concurrent write can then add a regular file to
inode_list[FILE_INODE]. If the remount fails, restore_opts restores the old
options, and f2fs_remove_dirty_inode() skips FILE_INODE removal when
DATA_FLUSH is disabled. The inode can later be evicted with dirty_list
still linked, leaving a stale list entry.

Clear the regular-file inode list when remount rollback restores a state
with DATA_FLUSH disabled. Remove the entries and clear FI_DIRTY_FILE while
holding inode_lock[FILE_INODE], the same lock used by dirty-inode addition
and eviction. Once the old options are restored, a concurrent dirty-folio
update sees DATA_FLUSH disabled under that lock and cannot add another
entry. Keep the normal no-DATA_FLUSH removal fast path, avoiding a shared
list-lock acquisition for each dirty folio.

Fixes: 10aa97c379cd ("f2fs: manipulate dirty file inodes when DATA_FLUSH is set")
Cc: stable@vger.kernel.org

Tested: build of fs/f2fs/checkpoint.o and fs/f2fs/super.o.
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
 fs/f2fs/checkpoint.c | 13 +++++++++++++
 fs/f2fs/f2fs.h       |  1 +
 fs/f2fs/super.c      |  2 ++
 3 files changed, 16 insertions(+)

diff --git a/fs/f2fs/checkpoint.c b/fs/f2fs/checkpoint.c
index 5c5b45d3c67bd..44375dbd5b08b 100644
--- a/fs/f2fs/checkpoint.c
+++ b/fs/f2fs/checkpoint.c
@@ -1340,6 +1340,19 @@ void f2fs_update_dirty_folio(struct inode *inode, struct folio *folio)
 	folio_set_f2fs_reference(folio);
 }
 
+void f2fs_clear_dirty_file_inodes(struct f2fs_sb_info *sbi)
+{
+	struct f2fs_inode_info *fi, *next;
+
+	spin_lock(&sbi->inode_lock[FILE_INODE]);
+	list_for_each_entry_safe(fi, next, &sbi->inode_list[FILE_INODE], dirty_list) {
+		list_del_init(&fi->dirty_list);
+		clear_inode_flag(&fi->vfs_inode, FI_DIRTY_FILE);
+		stat_dec_dirty_inode(sbi, FILE_INODE);
+	}
+	spin_unlock(&sbi->inode_lock[FILE_INODE]);
+}
+
 void f2fs_remove_dirty_inode(struct inode *inode)
 {
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index 6941891d7cae4..be486c1cd2272 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -4319,6 +4319,7 @@ void f2fs_remove_orphan_inode(struct f2fs_sb_info *sbi, nid_t ino);
 int f2fs_recover_orphan_inodes(struct f2fs_sb_info *sbi);
 int f2fs_get_valid_checkpoint(struct f2fs_sb_info *sbi);
 void f2fs_update_dirty_folio(struct inode *inode, struct folio *folio);
+void f2fs_clear_dirty_file_inodes(struct f2fs_sb_info *sbi);
 void f2fs_remove_dirty_inode(struct inode *inode);
 int f2fs_sync_dirty_inodes(struct f2fs_sb_info *sbi, enum inode_type type,
 								bool from_cp);
diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index 1071059f2cc22..dc442205de1c8 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -3157,6 +3157,8 @@ static int __f2fs_remount(struct fs_context *fc, struct super_block *sb)
 #endif
 	sbi->mount_opt = org_mount_opt;
 	sb->s_flags = old_sb_flags;
+	if (!test_opt(sbi, DATA_FLUSH))
+		f2fs_clear_dirty_file_inodes(sbi);
 
 #ifdef CONFIG_QUOTA
 restore_holder:
-- 
2.47.1



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
