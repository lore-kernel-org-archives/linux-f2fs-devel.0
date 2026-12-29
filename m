Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0822C606A6BB
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 29 Dec 2026 08:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=h3FJALyW;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HOfHoOQR;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=j5dLKuDK;
	dkim=neutral header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cBGbAfGi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=6MRla3p6SvgWR95CJQFtWZxg0XwgwJxsQPDim5RW+Kw=; b=h3FJALyWM6iqLmu1+XRb9/p9M9
	9fyneEUve9RWwsBwDQ1Xw9B+JQykti8AvX3KPFyhQh61GoUAj1EUcgPDrlpf0G8tRBC3PUrm4mzpc
	vyj6xhcG/BSPtjUsS//3uEB6BK0SeFx9ftUyIXqsfAB4DbpcjVKsGTTbQeDPpK5KjYnY=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiSxK-000000006ed-1KDu;
	Tue, 29 Dec 2026 08:53:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <foresthhys@163.com>) id 1xiSxG-000000006eU-14yS
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 08:53:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5QdCHHW5kduNdG4Tjvsq/HKWNNOu/jIWWyqxE8ZwbIE=; b=HOfHoOQRDlvtImU+VMdRIsd5oi
 D4pD7zlpWYhKrMLAuvGX1WZh11x1CMV0zHWI36g39UQlCWE6pvTZu47h2D7ho+kk/TuCS+gPA9qov
 MxQVn5XuCtJS19JmSAoYM3c7GrBlTf5too6AHMeK4+7RYJJPDtUyZ5vsp5XqsDpIrAsQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5QdCHHW5kduNdG4Tjvsq/HKWNNOu/jIWWyqxE8ZwbIE=; b=j5dLKuDKKQrQJWqgflh37i6EW5
 tafwELqe6G2kUqfkEqLynlUW/AgUgIzNVoHTKcWVwyiasOhzrfv6OkqkzqYKGNgpB/9CUPWDzIbdS
 6C6aDvve6Z0MvilD1H7ZG+0oOzqIMp4lC3gMQlJjByVVIhtoKbj3CdjHeJ/Mj2AHM19E=;
Received: from m16.mail.163.com ([220.197.31.2])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiSxE-000000003ct-3ctC
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 08:53:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=5Q
 dCHHW5kduNdG4Tjvsq/HKWNNOu/jIWWyqxE8ZwbIE=; b=cBGbAfGiJXQ34IZf+F
 0vJEUXOM001iemCZtbxM6MXmrU5ACq9UNBnKCyOxGpyhI0oJ2I6kFFxR8p6xfIVi
 F340bLKWXY9QHTrptkk6VLFdOSO8SyNx5ld89DzwE1FrR+f6zpWRorczl7ujVRmL
 yM6rDJVYp+B8LqX9RLPBdp3vw=
Received: from user-ThinkStation-P920.. (unknown [])
 by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id
 _____wDnb6vndDNr7u+vRA--.16708S2; 
 Tue, 29 Dec 2026 16:52:55 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Date: Tue, 29 Dec 2026 16:52:52 +0800
Message-ID: <20261229085254.3232230-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wDnb6vndDNr7u+vRA--.16708S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KFyDWF15KFyDKr4DWF13XFb_yoW8CF4xpr
 ZxG3y5KrWDJFy29rnxA3WUXa4YqF4kGr47WFsrJ3Z7ZFyY9F48KrySgFyavFy3Kr1ay3Wa
 qF42gFykua42ka7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jdTmhUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbCzwj+BmszdOhrEgAA3C
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiSxE-000000003ct-3ctC
Subject: [f2fs-dev] [PATCH 0/2] f2fs: enforce write semantics in move range
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

F2FS_IOC_MOVE_RANGE changes the contents of both its source and
destination, but does not consistently apply the cleanup and accounting
used by ordinary writes.

Patch 1 applies the normal VFS modification hook so replacing executable
contents clears setuid/setgid bits and file capabilities and updates
timestamps correctly.

Patch 2 enforces destination quota limits when move-range installs an
uncheckpointed source block into another inode instead of using the
unconditional dquot_alloc_block_nofail() accounting path.

Related:
The append-only and immutable validation for move-range was submitted
separately as "f2fs: reject immutable and append-only files in move
range":
https://lore.kernel.org/linux-f2fs-devel/20261117173757.15066-1-dennylin0707@gmail.com/
It is commit 4f470b0d686b in the F2FS g-dev-test branch and is
intentionally not duplicated in this series.

Environment:
- Base commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24.
- Kernel: Linux 7.4.0-rc7, x86-64, KASAN-enabled VM build.
- Compiler: GCC 14.2.0, Ubuntu LLD 19.1.1.

Testing:
- Patch 1, unmodified kernel: unprivileged move-range replaced a
  setuid-root executable, retained S_ISUID, and executed it as euid 0.
- Patch 1, patched kernel: replacement succeeded but S_ISUID was cleared
  before the target was executed.
- Patch 2, unmodified kernel: on project-quota F2FS mounted with
  checkpoint=disable, move-range increased destination usage from 651264
  to 655360 bytes despite a 651264-byte hard limit.
- Patch 2, patched kernel: move-range returned EDQUOT and quota usage
  remained at 651264 bytes.

Forest Huang (2):
  f2fs: remove file privileges during move range
  f2fs: enforce quota limits during move range

 fs/f2fs/file.c | 25 +++++++++++++++++++++----
 1 file changed, 18 insertions(+), 7 deletions(-)

-- 
2.45.2



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
