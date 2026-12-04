Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C186B606A330
	for <linux-f2fs-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lEYY+sv8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=STbhHNMm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=axlHJOaX;
	dkim=neutral header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=qs/Ks7yo;
	dkim=neutral header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=IiBTLHvj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=S+WdHGWsJThDBBuyVuu5leS1x7S8Lx7owYrvI81MzIQ=; b=lEYY+sv8o5EoJdgzkwdVtM8xlQ
	dYn9vIkzs5UA5cmc3HyQhJyuvMhxMXiknf+x+qt6dJpCQAZXKBjZavmAK7KSN5n0I+gwwgT2gfxeI
	N5fhe6oRtsQJD8DwmKwKcZ2xNSgTjQMZir3M5qNR/sTpzgr5oMnzbvc+CreSJwj9kV1A=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZZIP-000000001cT-0Xmt;
	Fri, 04 Dec 2026 19:50:17 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <kyuwon.cho@skku.edu>) id 1xZZIF-000000001cG-19CS
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 19:50:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MiC91vAqKPkEwNDofGi2PVKTBmm3KdnJKQpunikpHgI=; b=STbhHNMmNnjGNya72jIKUoTmxq
 LWF5GySNVXcoHdri8FM77RRnwgh5bP8K7OMM8WASK1O5CXi61joNOwj3a1L9NXh+3ZlU0uNe58ZMH
 kfSMfOGd6rWs4AFYJw9iJ5xZZjp+5jc4y9kaJ7MSLv3W7VRJ+X2Ta34Wl+ser/Z3C49c=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MiC91vAqKPkEwNDofGi2PVKTBmm3KdnJKQpunikpHgI=; b=axlHJOaXFInDeF0jipXFsO3sEB
 hrKVc2CswNYb4JB9MuyPr6Ek1WVvV3n1Yk56TB2U3WKYPRSb4YWu59OqijQG2EJPc3RRiUBIXoH9O
 EFGG5T92oB/kNuLqK5vDpOzqyfm0x2CfDf2CVI4SNFTWDXjn420qOlVAXvAb6P8QphSs=;
Received: from cvsmtppost103.wmail.worksmobile.com ([125.209.209.21])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZZIB-000000003La-1ak0
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 19:50:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
 s=s20171120; t=1796413795;
 bh=wCtId4pIYwh4j73F6d6qfGidyFRfaeuLV6kcP34ThGQ=;
 h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
 X-Works-Security;
 b=qs/Ks7yoEmo9o3hQ7FMi/VU7qkXaiqwSwk4qa2Ek4LNKfImWoKXIgxYE2qjydVUXp
 wVEyGRDLZl9Dk0ST7vVt3tZPd1xvf9ktPCcU6TW3oimLnMC8kwpv2tMXZOKD/k8XPX
 0jMBr4ddqsIXFHhipexYMfRW0VsoEJlfDjVFloxpyIL2ZJqSzF5XOz5n6LyZT9i2g8
 M9MvSAirTQq52rM7ySVSpxR7MbSdPcCxjqfs7jPrR0B289Jv91bxhSncJZo1p4H2Hz
 3Qb5Y/duwrTrixSW7eGATAV9d2Qa8jOL1xJH9oBj1zQDup0qJlCjktZnWTZG5heDPO
 gG4hw/q+9ARpw==
Received: from kr1-hmac-real-6 ([10.174.201.129])
 by cvsmtppost103.wmail.worksmobile.com with ESMTP id 24I0-EoXQNChoIDiCyBBZQ
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 19:49:55 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks; 
 t=1796413795; bh=wCtId4pIYwh4j73F6d6qfGidyFRfaeuLV6kcP34ThGQ=; 
 h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
 X-Works-Security;
 b=IiBTLHvj6VGLUE+EB2tLTjzRcaFYEnkBY1Kz9H5kpRxctIIp338Yu8HVvNOYHdSh/
 GUX5Z7irHgE6EOOu2v2x4l3DvubDobrWPDAPUOLEhsh/s41ERBCH6POaoqYWOe6/92
 AvTWRpsD42UirNJP497RInNt5CpbHqOc512KDOO4cfoo1OgPKPpoM0lnWJ/0XtioC5
 swzZtqEpcSqkOM5ryT25exsq72YxPjKaF1eQPRLzxgYDdsd7xWUcusEts8iUeBHsXJ
 BRW61RtpT9K1FvaLXfnj09QfVuA6b8WdfJwlk8/qFk+YIpVCYjgJjKBv8a24vrUgeI
 Q+Y4lA19XQtSw==
X-Session-ID: 9o0eL9k+RteK0B1cusmedg
X-Works-Send-Opt: w/YXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjApYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: Vqb/KqMlFqJZ+HmdaxKw+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
 by cvnsmtp102.wmail.worksmobile.com with ESMTP id 9o0eL9k+RteK0B1cusmedg
 for <multiple recipients>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 04 Dec 2026 19:49:54 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Date: Sat,  5 Dec 2026 04:49:54 +0900
Message-ID: <179641229992.1685598.5751326774683414900@skku.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xZZIB-000000003La-1ak0
Subject: [f2fs-dev] [PATCH v3] f2fs: migrate all curseg types when reserving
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
Reviewed-by: Daeho Jeong <daehojeong@google.com>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v3:
- Rebase onto f2fs dev-test (029b14ff22f2), as requested by Daeho Jeong.
- Add Daeho Jeong's Reviewed-by.

Changes in v2:
- Describe why the reserve ioctl itself triggers the SIT assertion, as
  explained by Daeho Jeong.
- Add Cc: stable@vger.kernel.org and rebase onto f2fs dev-test.

Link to v2: https://lore.kernel.org/all/179633219729.4059748.16018104700458170834@skku.edu/
Link to v1: https://lore.kernel.org/all/179621419306.2665116.9781888624264863839@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

 fs/f2fs/file.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 2f36869a7cdc..c3df3c68c587 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -4128,7 +4128,7 @@ static int f2fs_ioc_reserve_dev_alias(struct file *filp)
 	f2fs_reset_gc_victim_resource(sbi, start, end);
 
 	/* Move out cursegs from the target range */
-	for (type = CURSEG_HOT_DATA; type < NR_CURSEG_PERSIST_TYPE; type++) {
+	for (type = CURSEG_HOT_DATA; type < NR_CURSEG_TYPE; type++) {
 		err = f2fs_allocate_segment_for_resize(sbi, type, start, end);
 		if (err)
 			goto out_gc_unlock;
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
