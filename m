Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C02CC606A687
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 23 Dec 2026 07:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lFVbrILl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=m7Kiqt4P;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VQaQ4f4e;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ah30eXIj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-Id:MIME-Version:Date:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UQeaqrBbj5KXoR7s32LbdrMMfAUZ3tCFY3d5F4d/+Nc=; b=lFVbrILlt0jnx+UUIVsAeLQ3QJ
	jZpPDl8F6cxh628B3yNrhXuKPOtQ2Dryo/VXnSJ2OIO9o+RIlpX3tJW2TQj5w6q6WUj1XhV/lEBza
	qpBrdYs+UAIP5ewQmUMwA/mZf5aQouDeoRghk7GCcV3n9OAgo96IOGGV8rvo90nqewPU=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xgGQt-000000002Dq-2YsG;
	Wed, 23 Dec 2026 07:06:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <devnull+daejun7.park.samsung.com@kernel.org>)
 id 1xgGQs-000000002Dj-324J
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 07:06:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Reply-To:Cc:To:Message-Id
 :Content-Type:MIME-Version:Subject:Date:From:Sender:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=36BYXxmazQkBPVd+fXdB4DEXqtClqg+EOxF+aT9+nqA=; b=m7Kiqt4PwEw71dBlsV8DdFdw/F
 0t2tkZ+f/86EsT9JWOjIAV5RIBzp3/pSEtW9vbU/BbemmLYxVCAwabWmUAtRk7rzq3CMYrkkIKA3v
 YsU84GK7Iehxf1AcKqf3J3tqmYZawk3xtyx/j2ZBKK4hgwLwLNsIu5/vZmr4ICZONS/w=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Reply-To:Cc:To:Message-Id:Content-Type:
 MIME-Version:Subject:Date:From:Sender:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=36BYXxmazQkBPVd+fXdB4DEXqtClqg+EOxF+aT9+nqA=; b=VQaQ4f4etk6S/2fsHgWi99sdwx
 //5LwgwcNnxOUVFqlE/Ib8iXWlFymFdb0qQVruK76+tSu3DSpp7L0hG7brscCYW91ddz49hKwp/RH
 QlupVfEUYLmH+RJMTmGpA4hmYPSlhi4qyvhkR+jOV+QDtbJ9A16JWDN8KsFwurSaGHRg=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgGQr-000000003Ec-0bxi
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 07:06:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C79CC42DED;
 Wed, 23 Dec 2026 07:06:35 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798009595;
 b=SD+GyjpT+JIfzjjMdLn+SMjZu1KRxUGrJK2GZUywcsW24U+JB4xPJ1/YKnZWWf7tZL6H
 GseWSjRjhXVMG3u9zrjWlDMdCMRFrwdfQwTni5MSnXVRhQ67kFpRriBC1VTkjZhLcXS/M
 ip+fqKCbR+AQDetSEf3lUdFsELOTpNwpcWS4HkQ/idOSi7oWwaBZxYL17iVn6oYz7kAu5
 kBgEke3BxV/jiVWBHCRtW+rsgqTtGmIeZ+g1zDOqXbyWHbXpvCZvukg8oi0KGAnsBJ/Eg
 1O1IWYYTFAWN0ahqSWSxUODZk3OvzQ8AvWcU8I5u+j9qPQSj6ps6Fg9HDh1Brwav6BA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798009595;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
 Content-Transfer-Encoding;
 bh=36BYXxmazQkBPVd+fXdB4DEXqtClqg+EOxF+aT9+nqA=;
 b=d1oWrhJxBiz7qqPRUohtVdJok7umbuyOgUoZfkzJ3m1RveV3BlmO3n6PF2YYOE3YCSEY
 qlX5FOrQ50vJlDQIlaNoAm6aM+P43lj1RqRjorF/yMs30C4UTYovtICSTHi1wcaO7zRr+
 7oL7jcEnAUZ6DOnZJmgHbhCdEvrCih5RzZPgyniycRECeGLXhjRlnDmyHP1AkNl7RIeAn
 nQypcRl1Ep2ZzY+8Ed1m83ZyTeWQkxn+fd1EN4wwrxCP76smS9BN8ziHhcgWcwY9Zr4gp
 aYPKgFO64DG+vSybiFgBvypKDfK4Odr7J98mssAkd1l5LDNBEC7qLwMk2bnEvUGZE4g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2CCA01F000D9;
 Wed, 23 Dec 2026 07:06:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798009595;
 bh=36BYXxmazQkBPVd+fXdB4DEXqtClqg+EOxF+aT9+nqA=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=Ah30eXIjbQSE1KVnS/WpxsvW3UVKLeOByajgRkjTI63lYsRleSUX0zcrfAAmjVUEg
 gPnxIIZOIK5YoXspY3ftAMLo5hOWZr/U5V+zlZjy+I7rxQDyW0ftoe7fdSz+tOvqTO
 6DQKu2OPC7bus3EI4TLgbEGkE/xokckHyximu75AarCDqEvVk/SqOfG4RUt84upCeJ
 crBavU2oaGvuHEakN2GDzfBN0fbPbULMl1PyPmaW3UhVKcMhriyCSsZ41k+a4INf5Z
 JNOHIz7tlMjyNnTuKaIvj6RKgR+LvWecYzOJvLEHK1QbmSmeSwwmwU6ye/E4XaqFbV
 BgYoQJaKGqbGg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 81DD356E40;
 Wed, 23 Dec 2026 07:06:34 +0000 (UTC)
Date: Wed, 23 Dec 2026 16:06:33 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261223-f2fs-gc-limit-v1-1-1682f4d679ab@samsung.com>
X-B4-Tracking: v=1; b=H4sIAPhyK2sC/x3MQQqAIBBA0avErBvIkVx0lWhROtpAWWhEIN09a
 fkW/xfInIQzDE2BxLdkOWKFahuw6xwDo7hqoI6MItLoyWcMFjfZ5UJH2iw0L9xrgtqcib08/2+
 c3vcDRjNbh18AAAA=
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798009592; l=1882;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=dd3vMgmn/xnntZ2je4khoN9rI13TV3oHhywEciYzLGo=;
 b=5few2OZ0N5fMiM4ZWu10b8i8zQfJaWEuVV8HVZej+HsKQsl5ppgG9mFiiTECrw5Q1IJ/doJKR
 Yz2s6wPcE7RBKpauZ0kRb46djp05z4q8UTeCK+ehD7y94WUaHg0//Wb
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xgGQr-000000003Ec-0bxi
Subject: [f2fs-dev] [PATCH] f2fs: fix overflow in the background GC limits
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Daejun Park via B4 Relay via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: daejun7.park@samsung.com
Cc: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>,
 pdaejun@gmail.com, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daejun Park <daejun7.park@samsung.com>

limit_invalid_user_blocks() and limit_free_user_blocks() take 40% of a
block count. The product is computed in block_t, which is u32, and only
the result is cast to long. With 4 KiB blocks it wraps above about
410 GiB.

On a 1 TiB volume the first limit drops from 40% to about 8%, and the GC
thread can wake up too often. When the second limit wraps, the thread
can sleep too long even though there is a lot to reclaim.

Do the multiplication in 64 bits.

Fixes: a9841c4dbbdd ("f2fs: align data types between on-disk and in-memory block addresses")
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
wait_ms chosen by the first background GC pass on a 1 TiB volume:

  34% of user blocks not valid: 30000 before, 60000 after
  44% of user blocks not valid: 60000 before, 30000 after

Tested in a QEMU guest on a memory-backed null_blk with the default GC
sleep times.
---
 fs/f2fs/gc.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/gc.h b/fs/f2fs/gc.h
index b015742fb..fdb4eda79 100644
--- a/fs/f2fs/gc.h
+++ b/fs/f2fs/gc.h
@@ -109,12 +109,12 @@ static inline block_t free_user_blocks(struct f2fs_sb_info *sbi)
 
 static inline block_t limit_invalid_user_blocks(block_t user_block_count)
 {
-	return (long)(user_block_count * LIMIT_INVALID_BLOCK) / 100;
+	return div_u64((u64)user_block_count * LIMIT_INVALID_BLOCK, 100);
 }
 
 static inline block_t limit_free_user_blocks(block_t reclaimable_user_blocks)
 {
-	return (long)(reclaimable_user_blocks * LIMIT_FREE_BLOCK) / 100;
+	return div_u64((u64)reclaimable_user_blocks * LIMIT_FREE_BLOCK, 100);
 }
 
 static inline void increase_sleep_time(struct f2fs_gc_kthread *gc_th,

---
base-commit: 7b9e3243d8c3b553e14c283d111f274308f8975a
change-id: 20261223-f2fs-gc-limit-d236b2abe532

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
