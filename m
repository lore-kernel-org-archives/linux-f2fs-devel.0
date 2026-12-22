Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF67F606A69A
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 22 Dec 2026 03:26:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IVfkjydo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Vozz4DiA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=j+7nU17s;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cz8UKXhL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3l2nbBjRMDsuHWORgK+KNhXxIWnjVMBqjjLEJqRhdf8=; b=IVfkjydoBETU+X0gANsUl8DoSm
	aX9TmbikjsyUmZx5K32jSpXgO29Fs17pTrFBH+VL+J1ttozZ3Ybt9Nf73K/tcH8w9194kqGLAT2MY
	DYEoaUCTWNIcNmc8QiEcdvMnEWD3nNKlcelnOT//xINgMJ2pZ8BmamNOo9i0Pxsalcb0=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfqW1-000000003fk-1RWD;
	Tue, 22 Dec 2026 03:26:17 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xfqW0-000000003fY-02ar
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 03:26:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=u8TcnKXq3GCB4pZSWGyx1Upc0RTtFSO+kQLJwyvzxew=; b=Vozz4DiAGV9x2xKZYzLdHvwUvh
 PVl7FzJt0G0/77zBmQpC8sLOCB/Oj3bKawktsGKSCcgKCALZ+DblRQ0G9gLr1jAuTl10twTwt+3SS
 iyIH+4UsY01uSuQsU3Dv99XUvUQsUdX2/Q6JACHqy2bq1URn2GAeC5DtAh31XmZHAlwc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=u8TcnKXq3GCB4pZSWGyx1Upc0RTtFSO+kQLJwyvzxew=; b=j+7nU17sGUdQ/zP/2jfyRFGBlQ
 fUPIl3eeR8V5KKd7RZ3c82CWtzwNhHOfqqOzpc9/S+6iTyhYxEI3hT586uzI+BTG2vVa+oixxA0tj
 9/x/N5QnTkvL+t0Fx0P89NMmDFbxwpRTbSjk/IOM87V9AI/l+AP2fqE41T/BN9Vgb1zA=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfqVz-0000000059Z-0Ugk
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 03:26:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id ACB6B41952;
 Tue, 22 Dec 2026 03:26:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 362F51F000DA;
 Tue, 22 Dec 2026 03:26:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797909969;
 bh=u8TcnKXq3GCB4pZSWGyx1Upc0RTtFSO+kQLJwyvzxew=;
 h=From:To:Cc:Subject:Date;
 b=cz8UKXhLiXhr2slBQHn8ya27Y61snMpphwTAAMwKt3MwCOiAoi6ojPNkwQFlPRQQE
 1YeH9FgwkF2GOmOaSGsz+wO/cAiDgLf2BeaotCTmdRBotiuOI2NKHXMJ610EK+Blk8
 s+Qa84AekKdFv6oXCN+RWoMaMxH9aQDLdPyLHkX3i/qGWZqln8qCgBT4dB8IXrBhM+
 ko933TVG3LfwozVUzF43eJmuTraEGnaCNoaLwfzENMG/SsQg8rpBdpCAoIB2gsxeLG
 PbUuE4Hhllu81WgB4bkpjFPRVW6kqAb6/sWPNMKwum4StpMkzTcZjoQokEEE3useDf
 7tjcUT8H7fFDw==
To: jaegeuk@kernel.org
Date: Tue, 22 Dec 2026 11:25:56 +0800
Message-ID: <20261222032558.481855-1-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xfqVz-0000000059Z-0Ugk
Subject: [f2fs-dev] [PATCH 1/3] f2fs: fix to do sanity check on ino in
 f2fs_recover_inode_cache()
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
Cc: Kun Hu <huk23@m.fudan.edu.cn>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

During roll-forward recovery, find_fsync_dnodes() reads raw node blocks
from CURSEG_WARM_NODE via f2fs_get_tmp_cache() and only checks the
checkpoint version, fsync/dentry flags, and footer->nid == footer->ino
before calling f2fs_recover_inode_cache().

f2fs_recover_inode_cache() then passes ino directly to
f2fs_get_node_info() without checking its range. On a crafted image, an
out-of-range ino >= max_nid causes current_nat_addr() to read past
nm_i->nat_bitmap via f2fs_test_bit(), triggering a KASAN
slab-out-of-bounds read; a reserved ino < F2FS_ROOT_INO(sbi) also
bypasses validation until the later f2fs_iget_retry() call:

[   54.706854] BUG: KASAN: slab-out-of-bounds in f2fs_get_node_info+0x1314/0x15d0
[   54.707064] Read of size 1 at addr ffff888155357e80 by task mount/440
[   54.707070] CPU: 3 UID: 0 PID: 440 Comm: mount Not tainted 7.4.0-rc1+ #101 PREEMPT(full)
[   54.707478] Call Trace:
[   54.707480]  <TASK>
[   54.707483]  dump_stack_lvl+0x84/0xd0
[   54.707489]  print_report+0x153/0x4c6
[   54.707656]  kasan_report+0xf6/0x1c0
[   54.707666]  f2fs_get_node_info+0x1314/0x15d0
[   54.707749]  f2fs_recover_inode_cache+0x16d/0x1000
[   54.707759]  f2fs_recover_fsync_data+0x4f03/0xa510
[   54.710282]  f2fs_fill_super+0x70be/0x9120
[   54.710529]  get_tree_bdev_flags+0x328/0x610
[   54.710546]  vfs_get_tree+0x8b/0x2f0
[   54.710553]  fc_mount+0x18/0x220
[   54.710798]  path_mount+0x87f/0x21c0
[   54.710834]  __x64_sys_mount+0x20c/0x270
[   54.710842]  do_syscall_64+0xeb/0x660
[   54.711472]  entry_SYSCALL_64_after_hwframe+0x76/0x7e
[   54.711504]  </TASK>
[   54.712013] The buggy address belongs to the object at ffff888155357e40
[   54.712013]  which belongs to the cache kmalloc-64 of size 64
[   54.712018] The buggy address is located 0 bytes to the right of
[   54.712018]  allocated 64-byte region [ffff888155357e40, ffff888155357e80)

Call f2fs_check_nid_range() before f2fs_get_node_info() in
f2fs_recover_inode_cache(), matching the existing node lookup paths.

Fixes: e05df3b115e7 ("f2fs: add node operations")
Cc: stable@vger.kernel.org
Reported-by: Kun Hu <huk23@m.fudan.edu.cn>
Closes: https://lore.kernel.org/r/F06B2C06-0538-4362-B836-B7034AFA5BA5@m.fudan.edu.cn
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/node.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/f2fs/node.c b/fs/f2fs/node.c
index 3ddf5d7adffe..49cb52b87b1a 100644
--- a/fs/f2fs/node.c
+++ b/fs/f2fs/node.c
@@ -2953,6 +2953,10 @@ int f2fs_recover_inode_cache(struct f2fs_sb_info *sbi,
 	struct f2fs_cached_block *ientry;
 	int err;
 
+	err = f2fs_check_nid_range(sbi, ino);
+	if (err)
+		return err;
+
 	err = f2fs_get_node_info(sbi, ino, &old_ni, false);
 	if (err)
 		return err;
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
