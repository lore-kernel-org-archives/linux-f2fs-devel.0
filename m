Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 092FC606A6BE
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 29 Dec 2026 08:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=aI/uBxb8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=BxfQgNoU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Sv64iM25;
	dkim=neutral header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=O7U5h96i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=Cw+UGEzUZNaEMwdht7fcqgNpdDjAOhg/5CvJ6PWvYjg=; b=aI/uBxb8uolWC39Gb5I2xNBZHG
	InBpMIf9KFKRZxC4Vdw1ITm7aVpZNtTxjOTGo/wv/ZirB5a6Tahz1c+i9aon3HvvgbCq5DcUxaEpC
	VxDus5PaIN8k5bkiWFrObyn5HHCEF68fLf1Q7tGKj5SQkba/6fnyUZRIYV8mK3muttGc=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiSxK-000000000XJ-1PZX;
	Tue, 29 Dec 2026 08:53:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <foresthhys@163.com>) id 1xiSxG-000000000XA-3SFY
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 08:53:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Wb18XVkRxVBFJDtbZ+tz1pMk7eJQ608ooYB2iFrppkA=; b=BxfQgNoUaoCdnwA9DmUBXZkK0P
 WKBIJsmRg0tM0FmLu2LlvAZAdpHxw7FnwB6rLxik8aQ4L1bSF4WIKnhh4koi6/IdJNU1e83uKLlu+
 1ssFOjzH4vfQE/i3L2Leh4BlhVsFGSBR6lY20xRKOonTINWEwPualAmeA4zsIvP9ImVk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Wb18XVkRxVBFJDtbZ+tz1pMk7eJQ608ooYB2iFrppkA=; b=Sv64iM25MwcUjtVJF9uB+lX3Xp
 XeEpZ5GZEiwlNrV473wix7lvJBUas/Y7evC3G+Ui5d/CrYOMuRIr/xfNEC9H9q8+hMbnILsvKNI9S
 m9pjmeO3pDib/Lkwd9lc1mBFLO8F1kRWFxcqHjYmNBVU3py6Fry9bAy+G2gxtGhlRJVY=;
Received: from m16.mail.163.com ([220.197.31.2])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiSxF-0000000030V-452F
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 08:53:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Wb
 18XVkRxVBFJDtbZ+tz1pMk7eJQ608ooYB2iFrppkA=; b=O7U5h96ig8I/WhmmgI
 nFfRjfqApNltIhLMQ1B3peEVJAj36n7ZQy84BMhK9DpbDrEnUcWuMe3jF7JVp3Ab
 TwqA+P3AO7GHijoxMJgvPgu0aZKkkJbvQokU+T9rmKxEaPyPcw8ym0HnFnRE5N0M
 GFCCCk8PAMXvbzQzK6NBblrQ8=
Received: from user-ThinkStation-P920.. (unknown [])
 by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id
 _____wDnb6vndDNr7u+vRA--.16708S4; 
 Tue, 29 Dec 2026 16:52:57 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Date: Tue, 29 Dec 2026 16:52:54 +0800
Message-ID: <20261229085254.3232230-3-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261229085254.3232230-1-foresthhys@163.com>
References: <20261229085254.3232230-1-foresthhys@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wDnb6vndDNr7u+vRA--.16708S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7try7XF48ZF1DKr18Kw15urg_yoW8AF47pF
 y3Cr15K3s5GryIgF4vyw1avFySgFyxWr4rJF4kXwn7Zr45Xa1SvFZ2ya1Yvr1jqrWfX3Z0
 qFWUGFyUur4UCF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07bnT5LUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC0An+BmszdOlOQAAA3q
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiSxF-0000000030V-452F
Subject: [f2fs-dev] [PATCH 2/2] f2fs: enforce quota limits during move range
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

When move-range installs a block from a different inode,
__clone_blkaddrs() accounts the destination through
f2fs_i_blocks_write(..., false). The quota accounting used by that helper
was introduced with plain user/group quota support and invokes
dquot_alloc_block_nofail(), which ignores hard quota limits and allows an
unprivileged move into a file whose quota is already exhausted.

Reserve one destination block before changing its mapping and claim that
reservation when accounting the new block. A reservation failure therefore
occurs before truncation and returns the quota error without changing the
destination. Same-inode moves do not change quota usage and retain the
existing accounting path.

Fixes: 0abd675e97e6 ("f2fs: support plain user/group quota")
Cc: stable@vger.kernel.org
Signed-off-by: Forest Huang <foresthhys@163.com>
---

 fs/f2fs/file.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 4d99847e843d..2546c7d581d4 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -1528,13 +1528,20 @@ static int __clone_blkaddrs(struct inode *src_inode, struct inode *dst_inode,
 						dn.ofs_in_node, len - i);
 			do {
 				dn.data_blkaddr = f2fs_data_blkaddr(&dn);
+				if (do_replace[i] && src_inode != dst_inode) {
+					ret = dquot_reserve_block(dst_inode, 1);
+					if (ret) {
+						f2fs_put_dnode(&dn);
+						return ret;
+					}
+				}
 				f2fs_truncate_data_blocks_range(&dn, 1);
 
 				if (do_replace[i]) {
 					f2fs_i_blocks_write(src_inode,
 							1, false, false);
 					f2fs_i_blocks_write(dst_inode,
-							1, true, false);
+							1, true, src_inode != dst_inode);
 					f2fs_replace_block(sbi, &dn, dn.data_blkaddr,
 					blkaddr[i], ni.version, true, false);
 
-- 
2.45.2



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
