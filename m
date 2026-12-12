Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3E56606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 12 Dec 2026 07:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=BW2PXaBo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=NIF2j4Eh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=kx//FlBi;
	dkim=neutral header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=chMQGQOy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:Message-Id:To:Mime-Version:Date:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=noloZnFZxsX3/tHDbOJJdZD12sLgbkO+r9SmIqfyUUk=; b=BW2PXaBoqqgENfhrB+rtDGWBDd
	AZE8PH/8RWV0SG0my+nHjLovJtORSF4b6fk2/LoMWfvTnFN2gKBizixC0WJWmBYwc/uvWmAv4AfW+
	UOIaWCGRbXrzspQ/65mmX++QaICaxSegFaZn5vxQuNhILuHJu6LDGnp7z1CF+J1G3gKQ=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcHgE-0000000006F-31CC;
	Sat, 12 Dec 2026 07:38:06 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <luojiahao.fs@bytedance.com>)
 id 1xcHfn-0000000005h-2Zu0
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 07:37:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Message-Id:Subject:Content-Transfer-Encoding:Cc:To:
 Mime-Version:Date:From:Content-Type:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uskJfatdVQ6T7UVjkZ+VQn4icPOpB5OMUcmr4tDtGAo=; b=NIF2j4Eh+fkrg8waeM3UOvRWGX
 8qPd+DNk6DykpazI4KVPiSmiSnqda84kpYfSWqKT99qWJ4dzpKymfIaWoflcpPHpa8p9FLCi7Flvo
 FYpyN+h88BDFI7E9nn9lOWsgUS73QVL2YljQkq3y+1A+arfT/FEDxEFaNGqo6g6RPiTU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Message-Id:Subject:Content-Transfer-Encoding:Cc:To:Mime-Version:Date:From
 :Content-Type:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uskJfatdVQ6T7UVjkZ+VQn4icPOpB5OMUcmr4tDtGAo=; b=kx//FlBiZXVikf/2LdfRNckSEa
 NwFOghVT3e86zvYeTYG0FTfdFWaHWJT/AbWJ7+o9sJCig0X2T40F8thR6SDcS69gv/XBpPrI2YUNW
 hMlk7afR1ecXrRoCONfIE10ulE1AP2QFs0hyaxNtSiOy4aDmuZmSB8KJZ+oY1IScOpzk=;
Received: from va-2-113.ptr.blmpb.com ([209.127.231.113])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xcHfm-000000008C3-40Go
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 07:37:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797061048; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=uskJfatdVQ6T7UVjkZ+VQn4icPOpB5OMUcmr4tDtGAo=;
 b=chMQGQOydy/b0N9iKLIXYQxsHKipA+eTc/SMkX8W0YZZTiJClSdqsgzmJf5nzhyY74MK/3
 FkXMpbjJ/hsUiYdsvvYIawfheql6CLs4w3ZacMsOSeQ9LQpWYpMzqLZxHnigiaJKlMzSy1
 9HMHE6ZU8uQ1I0LSx/D2748h3+Pb9pZOHU1kNf5RQkvDvXiLqjHsc1TucE3IoW7dnjQi8l
 5p/p6ruucluyRZO8O1of+tHxfiVFVC7I3+n2lgK6FoSY3yKzA+jKxzyJmq7aDZ7+LPmF2j
 x3JrqA2ORbHRZNvMUoJJMWLWRC8zqy11KW/Uw1PJWGa23yRq5jbzLbFMbiv/3A==
Date: Sat, 12 Dec 2026 15:37:01 +0800
X-Original-From: Jiahao Luo <luojiahao.fs@bytedance.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.20.1
To: "Jaegeuk Kim" <jaegeuk@kernel.org>, "Chao Yu" <chao@kernel.org>
X-Lms-Return-Path: <lba+26b1cf9b7+389c78+lists.sourceforge.net+luojiahao.fs@bytedance.com>
Message-Id: <20261212073701.1953219-1-luojiahao.fs@bytedance.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcHfm-000000008C3-40Go
Subject: [f2fs-dev] [PATCH] f2fs: compress: avoid sleeping in atomic context
 in f2fs_decompress_cluster()
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Jiahao Luo via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Jiahao Luo <luojiahao.fs@bytedance.com>
Cc: stable@kernel.org, Jiahao Luo <luojiahao.fs@bytedance.com>,
 linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

f2fs_decompress_cluster() can be invoked directly from bio completion
(softirq/IRQ context) when in_task is false.  If a compressed cluster is
corrupted and the clen sanity check fails, the error is reported with
fserror_report_file_metadata(GFP_NOFS), which may sleep and trigger a
scheduling-while-atomic bug:

 BUG: sleeping function called from invalid context at include/linux/sched/mm.h:322
 in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 0, name: swapper/1
 preempt_count: 101, expected: 0
 Call Trace:
  <IRQ>
  __might_resched
  mempool_alloc_noprof
  fserror_report
  f2fs_decompress_cluster
  f2fs_handle_step_decompress
  f2fs_read_end_io
  ...
  handle_softirqs

Use GFP_NOWAIT when !in_task, so that the error report never sleeps in
atomic context.  In process context, keep GFP_NOFS as before.

Fixes: ccc6436abb84 ("f2fs: support to report fserror")
Cc: stable@kernel.org
Signed-off-by: Jiahao Luo <luojiahao.fs@bytedance.com>
---
diff --git a/fs/f2fs/compress.c b/fs/f2fs/compress.c
index 747141c79900..4bb60b4c8cd4 100644
--- a/fs/f2fs/compress.c
+++ b/fs/f2fs/compress.c
@@ -761,7 +761,8 @@ void f2fs_decompress_cluster(struct decompress_io_ctx *dic, bool in_task)
 
 		/* Avoid f2fs_commit_super in irq context */
 		f2fs_handle_error(sbi, ERROR_FAIL_DECOMPRESSION);
-		fserror_report_file_metadata(dic->inode, ret, GFP_NOFS);
+		fserror_report_file_metadata(dic->inode, ret,
+					     in_task ? GFP_NOFS : GFP_NOWAIT);
 		goto out_release;
 	}
 
-- 
2.20.1


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
