Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED4B606A322
	for <linux-f2fs-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PGP5/3f0;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OUM4+cKn;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=drxH0793;
	dkim=neutral header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=kVVrxpRk;
	dkim=neutral header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=MzDXL9sb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=IhwKlo4XbFqsBLP4WfBSmsCCK5xdgmbyp5gdbWSin+8=; b=PGP5/3f0tnRfR5e5PqsjuS3IqG
	fDFJBb/zlHTpmMku90mBTGQ4D+FFBx7NetU81vZvfRUwbeaIIYEWmGWVwjlFZTsLEbml3kC9sKnRl
	nbdccmQ0ux1SahXbUyBZsHb2vcTiHOWm+X4KtC2TBPZ2ggIhehYzzGce7GELKB+R6Gss=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZLXD-000000005tB-2MmT;
	Fri, 04 Dec 2026 05:08:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <kyuwon.cho@skku.edu>) id 1xZLXC-000000005t5-0FSq
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 05:08:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PaLAHueJf0A31UisRPR7GYL92dF5j8AmzIBKvt/+VJg=; b=OUM4+cKneM7zk1tgf0wGrkvgRv
 9UajPc2ArYk2EUiH2YQg3kc70UbzB6P082/Y9OFVeCnJkCjGquPiL5pPa8dmZQFEeyYLtFOV7W7mm
 pRwauBYfsAjKsM+KabqlkJMlkCfZhobsmcs9L2GP3whs+ff4nVAyMpWzuMRRKOHfl6B8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PaLAHueJf0A31UisRPR7GYL92dF5j8AmzIBKvt/+VJg=; b=drxH07931PsOIGYpFVvodzRPzG
 4+wG+hrf/9q6CWUL0Do8DXCVonhFiult5CBLAnt0JnPw5MuM/O4F0dIhJ2TYvvwO6syfcxiVjK28U
 ZPOaikta9NAFIPSLTDHqcXOw+mBjn2khq5BuXKRMwIVMtYke64Mz8jEjHiwUnuh7uLRM=;
Received: from cvsmtppost106.wmail.worksmobile.com ([125.209.209.79])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZLX9-000000004mQ-3zcn
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 05:08:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
 s=s20171120; t=1796360907;
 bh=6cyfbFDvX7WCoc2fnde1nAMOKV9imFJZfvgeswQiKIE=;
 h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
 X-Works-Security;
 b=kVVrxpRkhZlAmY/xYyO7yLLFhCjvBd6AN/BAoG+n2nkLrPB5NaCQLgpVa7emuRckZ
 +ivYWBO++DkA9A979WhohhtY7dww8qPlRksZJGEs1/uTltwSdQo92k562ZWj2KuanT
 chtbgLCk4hSB/UKN4uAUqvruvd91eiDifMbErUc/ZK69bJoaqWnetX5CCWu/QVKrYJ
 qU06xeBkgWxFMkW954bTjYrQyLxuAz0Ya4TwjGXbAje3dgs3SxTmGd3F+MG/IQEfqM
 +lw7Kh+gH9vMVeyU4vspHM4iEir97SlqnFxdjbVZpqHmJ39b7KZgA1xK1m5OEBgEs6
 bzkQTl4JFdgVw==
Received: from kr1-hmac-real-6 ([10.174.201.129])
 by cvsmtppost106.wmail.worksmobile.com with ESMTP id m9AVY4UaSoiJJvnWMNRv8A
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 05:08:27 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks; 
 t=1796360907; bh=6cyfbFDvX7WCoc2fnde1nAMOKV9imFJZfvgeswQiKIE=; 
 h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
 X-Works-Security;
 b=MzDXL9sb6GpzAx52V6MZbBhp9bQ8/CnkIvJ9DIC0JdpwSZSieSTDc4zWoP+3ZWIEW
 OxRFJBeasnP7fpo1yCsqF8cLefGXPqJ9/0NMAR8Nc3mc/MHay0hi8prmmFqTRdxv9K
 X8X2u6yGO+IG05lmZHwNBG+zzd5Gf8NPhVrr+rXZPZzV3Z3CFx2VLcmEr9W337/+UW
 wco77RJjUoAdhPJZtnhpb4BSWmOMRMIpJf17liF6B4cMexWcZ89rEj8hs7wkcpZa2J
 6TTY0Wx2CWLEo7ifu1bi+S23w68bqOixyJ/Dq04gRGXOG83v+BlXKI1YhcX8MHis+O
 evpe8VhrPIMgw==
X-Session-ID: LihNKshHRii+SggdpCNBhg
X-Works-Send-Opt: w/YXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjApYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: YdKZKqMlFqJZ+HmXKAE/+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
 by cvnsmtp101.wmail.worksmobile.com with ESMTP id LihNKshHRii+SggdpCNBhg
 for <multiple recipients>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 04 Dec 2026 05:08:27 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Date: Fri,  4 Dec 2026 14:08:26 +0900
Message-ID: <179633219729.4059748.16018104700458170834@skku.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xZLX9-000000004mQ-3zcn
Subject: [f2fs-dev] [PATCH v2] f2fs: migrate all curseg types when reserving
 device alias
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: linux-kernel@vger.kernel.org, Daeho Jeong <daehojeong@google.com>,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

F2FS_IOC_RESERVE_DEV_ALIAS moves persistent current segments out of the
target range before garbage-collecting and reserving it, but leaves the
ATGC current segment in place.

f2fs_gc_range() skips a section containing a current segment.  Valid
blocks in the ATGC current segment can therefore remain in the alias
range.  f2fs_reserve_device_alias() then adds the whole range to the SIT,
and update_sit_entry() sees more valid blocks than the segment can hold.
This triggers f2fs_bug_on() from the reserve ioctl itself.

Move every current segment type out of the target range so range GC can
evacuate it before reservation.

Fixes: eae3faf210bd ("f2fs: support dynamic reserve/release for device aliasing")
Cc: stable@vger.kernel.org
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v2:
- Describe why the reserve ioctl itself triggers the SIT assertion, as
  explained by Daeho Jeong.
- Add Cc: stable@vger.kernel.org and rebase onto f2fs dev-test.

Link to v1: https://lore.kernel.org/all/179621419306.2665116.9781888624264863839@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

 fs/f2fs/file.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index ddf71ed6e41e..ce5b465f0640 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -4137,7 +4137,7 @@ static int f2fs_ioc_reserve_dev_alias(struct file *filp)
 	}
 
 	/* Move out cursegs from the target range */
-	for (type = CURSEG_HOT_DATA; type < NR_CURSEG_PERSIST_TYPE; type++) {
+	for (type = CURSEG_HOT_DATA; type < NR_CURSEG_TYPE; type++) {
 		err = f2fs_allocate_segment_for_resize(sbi, type, start, end);
 		if (err) {
 			f2fs_unlock_op(sbi, &lc);
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
