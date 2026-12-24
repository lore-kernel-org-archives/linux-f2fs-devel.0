Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A207606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=mzmiijik;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=SfcP0whG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=g3dUJPiQ;
	dkim=neutral header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MGvvHoNi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=1ghb+eOGTas010jfoUakMCjiPYI/0HulJ1jl3FFq/e0=; b=mzmiijik9S+MR69kKrAuu8p7rw
	lxzhqJPLxjk5DxL4C6CgyVp74763y+u8CBuLzQt9cwyxnudoGvj4t2LsC7ltOYgK06Tl5MVVrYzRW
	oFCWsEg3JtBwH9RZ/hWCDT81F/TfpZm/R8E/r5yTS3HpS+LJbaxDE/sn2qPH1Z2JFIg4=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xglhb-000000002Pg-26YM;
	Thu, 24 Dec 2026 16:30:03 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <foresthhys@163.com>) id 1xglhD-000000002ON-0E4Q
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 16:29:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0Op8yqmfzHfkxg2nAhjYzYvSqoVP9rZLcJOiHNXzwsQ=; b=SfcP0whGZ/f4YRtzHMSS0x7Quk
 X3KSFEP4RO9IzDpGpRli48CvVJuqAq+r42/uDyxBysxoRhKi2a/tdBIOEkUmNAzAnSWEwMd0XZz24
 5Y7Sc2OfJJzZA4woBtTeAfGaRoQQ0W7AJrPpFQ8k4jaVhCaVjATQxq/NTeXGHYwSEgmY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0Op8yqmfzHfkxg2nAhjYzYvSqoVP9rZLcJOiHNXzwsQ=; b=g3dUJPiQxyHqacjFcthQmTjgEC
 h/yXmi6cLWGfot/SbWVRxrJ8xza4PsThhDjeahizrQnTObJ/0uHcHU27znA/nHpryhDDnVFCqivTG
 fqlgUBdigYZjutd6Ue9QQPx0MXmz1thvx1/STQ37pBqISiabare1oEvDIhVkfdVykCzw=;
Received: from m16.mail.163.com ([117.135.210.5])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xglhB-000000001jU-30jx
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 16:29:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=0O
 p8yqmfzHfkxg2nAhjYzYvSqoVP9rZLcJOiHNXzwsQ=; b=MGvvHoNiaEgsBVcF27
 nqm1NK02MWjD3Ux+gwJ4EEFfKuHmi9ZJM6nOwfSpB3p4S2L1oZCi7RCr3kU09gOQ
 ceFMSX9gaVcXrFy5Yau+4OGYSyFNqM0jJYwfk2/IUsy5OdK1ej5lSV1LbYRRwU9g
 3URiueTncrvZA51Ap2S4FoiaY=
Received: from user-ThinkStation-P920.. (unknown [])
 by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id
 _____wDnt9lgSC1rwxgkQw--.27919S2; 
 Fri, 25 Dec 2026 00:29:21 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Date: Fri, 25 Dec 2026 00:29:20 +0800
Message-ID: <20261224162920.2447730-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wDnt9lgSC1rwxgkQw--.27919S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AFWDtFy8AryxArWfWr1kAFb_yoW8urWUpF
 Z8Xr98Gr4Sga40gayvvF18G34F9aykGa17WF4DXw1rZ3Wvga4rtFy09asY9w15trykJw4j
 vFs2vFyvg3yjvaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UcqXJUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC8gJQV2stSGK0egAA3V
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xglhB-000000001jU-30jx
Subject: [f2fs-dev] [PATCH] f2fs: reject atomic files when activating
 swapfiles
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Forest Huang <foresthhys@163.com>, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An inode can enter atomic-write mode before it is activated as a
swapfile. The swap activation path checks that the inode is regular
and otherwise suitable, but does not reject FI_ATOMIC_FILE.
Consequently, swapon can map the inode's existing blocks into the swap
extent tree and mark the inode pinned while an open descriptor still
has an atomic transaction in progress.

Committing that transaction replaces data blocks and truncates the old
blocks.  Those blocks can still be referenced by the active swap
extent tree. F2FS may then reallocate live swap storage to ordinary
files, corrupting swap data and user data.

Reject atomic files in f2fs_swap_activate(), before flushing or
mapping any blocks.  This matches the exclusion in the atomic-write
and pin-file ioctl paths, and leaves eligible swapfiles unchanged.

Fixes: 4969c06a0d83 ("f2fs: support swap file w/ DIO")
Cc: stable@vger.kernel.org
Signed-off-by: Forest Huang <foresthhys@163.com>
---

Environment:
- Base commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24.
- Kernel: Linux 7.4.0-rc7, x86-64, KASAN-enabled VM build.
- Compiler: GCC 14.2.0, Ubuntu LLD 19.1.1.

Testing:
- Reproducer, kernel configuration, and validation logs:
  https://gist.github.com/ForestHYS/ef55b6d443d265ebbb61ca8afe5cb595
- Unmodified kernel: F2FS accepted an atomic-write inode as a
  swapfile; after the atomic commit changed the file mapping, the
  active swap extent still referenced the old physical block.
- Patched kernel: swapon() returned EINVAL for the atomic-write inode.

The patch was prepared with assistance from AI.

 fs/f2fs/data.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index 000000000000..000000000000 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -4614,6 +4614,9 @@ static int f2fs_swap_activate(struct swap_info_struct *sis, struct file *file,
 	if (!S_ISREG(inode->i_mode))
 		return -EINVAL;
 
+	if (f2fs_is_atomic_file(inode))
+		return -EINVAL;
+
 	if (f2fs_readonly(sbi->sb))
 		return -EROFS;
 
-- 
2.39.5



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
