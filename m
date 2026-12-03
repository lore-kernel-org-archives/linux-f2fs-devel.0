Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D766606A32D
	for <linux-f2fs-devel@archiver.kernel.org>; Thu,  3 Dec 2026 16:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PTal9PR5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HP8GvMef;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Jqvtzkg4;
	dkim=neutral header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=XUuacdo8;
	dkim=neutral header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=GnWI6NKe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=9eaE+cJei5hVwh9dhAOO2ezy5CJl7PmQscL5nJtUVc4=; b=PTal9PR5r63LKpR1uYq86hQL9J
	cWgWw2usv5mvp3x0KYT8/FCk0QzZbRRFjx8VKimCtRaVIaL6pUTeOECV9FKqhQyUfYDTo3FpzTR4h
	S3aBRjWYrOiP2Rm+pdxalSRN6+sixpBPGOAscXmVvPue8crlCWrCYhAH/P1U7ho2tpdc=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZ9ps-0000000071v-23v0;
	Thu, 03 Dec 2026 16:39:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <kyuwon.cho@skku.edu>) id 1xZ9pq-0000000071o-0I1P
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 16:39:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=arPHUrS/dP4Z7g1Pylv8fKq7c4RTsgRv8tgLBDT9aA0=; b=HP8GvMefXwTIMmi8ZcwBHhU9PC
 2yqBcVV2TE+0PC9monvXFd2uvxh9Kbo5JKoV5wjd18KXor1Bz4HLQDacIxCH0jPZ+hSVof0PcUjN7
 7RDyhN1blhxOl7mbxm91sucUo4S2UjdpVjwXpgFmjtm3fSuU73y9NJ8nitw277MuZr4I=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=arPHUrS/dP4Z7g1Pylv8fKq7c4RTsgRv8tgLBDT9aA0=; b=Jqvtzkg4ThxLc6XkolzZ6xYZC2
 X7AbxJvjJzygDWHdjijcwUoSfcNFf7kw7vaHI0REg7df15KIeWhypGeQp9y2GbVpdvZ02xwM1759Y
 YzH4dC4TnYv48mnEGQbh/h2FV7DcPzcgOooQwcu313PJw34PZJA+JJv34o+RE47+Zv9o=;
Received: from cvsmtppost101.wmail.worksmobile.com ([125.209.209.39])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZ9pn-000000006co-1dIp
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 16:39:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
 s=s20171120; t=1796315936;
 bh=dyocWP3c0f1rzbbP81R2RTniQUKrq00L2AgEQKTIuI4=;
 h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
 X-Works-Security;
 b=XUuacdo87GMM6s6y/MWw9E6DW4S3T748M/1PTFLQrGE/IKav6A/hWpX/BwxwZvDee
 8bjWs6qt2Y/aNjCpkvAxuJlFBb1zfgK87hlS+zY+bMePWYlCyHKergVFnzS2fyTM5k
 GzHJKK5EGRIw4xW8ax6lfAXtvPLPINUKzfqWkWAX3Q+beSq1kCwFsOW8pb0pJxwMc5
 N1YDO5+l2N4ydHvCjRASfB1kUBM99VM4ydP4SAhrEZQaG2xQO8PBWJBIVvxGrY4bUz
 SRPXQ5762UoJi2RvRyN3Hi5SGkVN5r37DJ3miryLuC7QjkY8HP2mpjWqotuDme1LsX
 xhIL5UmNg0ALQ==
Received: from kr1-hmac-real-3 ([10.174.201.129])
 by cvsmtppost101.wmail.worksmobile.com with ESMTP id d4f4QEq5Q-afj-HfzMOEOA
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 16:38:56 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks; 
 t=1796315936; bh=dyocWP3c0f1rzbbP81R2RTniQUKrq00L2AgEQKTIuI4=; 
 h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
 X-Works-Security;
 b=GnWI6NKeBIX7aXhgLIwbm7B4N0Rojcr722J/uc1dHIt+4EEFqMksmh8P/vFdm+C9Z
 +GNZt3H9XBbbXvw49hdriNcBBPhCJdfrERnKIxCLuStJaMJicCER8gFx+KdqZKRk/6
 pAKzUlVoPPUAZfhqUS+dj51kpl6g3ViOHNpk8uUq/7srIWr30ph8RS0KedV0YDY88m
 FukxZAYnqZF++e2ISl+5Hoy3gNondpdxiVkm6Y5dE76/QpFZ9b67aZpAbiOoIgz6Kj
 xVVQCHEf1WzHiLtstAcwqg0s2/Ey1LW12/cUbUSWo2so5ZYQRTTIPgy1QhvTSasDiv
 m1y8+R3w7HVqQ==
X-Session-ID: 3ek41XvaShKJe8cQ3u7adg
X-Works-Send-Opt: w/nXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAkYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: Iqb/KoMlFqJZ+HmrKqEq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
 by cvnsmtp104.wmail.worksmobile.com with ESMTP id 3ek41XvaShKJe8cQ3u7adg
 for <multiple recipients>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 03 Dec 2026 16:38:56 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Date: Fri,  4 Dec 2026 01:38:56 +0900
Message-ID: <179621419306.2665116.9781888624264863839@skku.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xZ9pn-000000006co-1dIp
Subject: [f2fs-dev] [PATCH] f2fs: migrate all curseg types when reserving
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The device-alias reserve ioctl moves persistent current segments out of
the target range before reserving it, but leaves the in-memory ATGC
current segment in place. A subsequent ATGC allocation can then consume a
block that the ioctl has marked reserved and corrupt the SIT accounting.

Iterate through every current segment type, as free_segment_range() does,
so no active allocation cursor remains in the reserved range.

Fixes: eae3faf210bd ("f2fs: support dynamic reserve/release for device aliasing")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

The reproducer mounts a two-device F2FS filesystem, places the ATGC
current segment on the secondary device, reserves that device as an alias,
and triggers another ATGC allocation. The mount and device-management
ioctls require root in the initial namespace.

The decoded trace is:

  WARNING: fs/f2fs/segment.c:2669 at update_sit_entry
  update_sit_entry (fs/f2fs/segment.c:2669)
  f2fs_reserve_device_alias (fs/f2fs/segment.c:2759)
  f2fs_ioc_reserve_dev_alias (fs/f2fs/file.c:3861)

With this patch, the reproducer completes without the warning on
fe6ff8d5d675. The patch also builds on the current F2FS tree at
b61a029304bb.

 fs/f2fs/file.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index c80dbbe76f8f..ebfe010fec43 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -4111,7 +4111,7 @@ static int f2fs_ioc_reserve_dev_alias(struct file *filp)
 	f2fs_reset_gc_victim_resource(sbi, start, end);
 
 	/* Move out cursegs from the target range */
-	for (type = CURSEG_HOT_DATA; type < NR_CURSEG_PERSIST_TYPE; type++) {
+	for (type = CURSEG_HOT_DATA; type < NR_CURSEG_TYPE; type++) {
 		err = f2fs_allocate_segment_for_resize(sbi, type, start, end);
 		if (err)
 			goto out_gc_unlock;


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
