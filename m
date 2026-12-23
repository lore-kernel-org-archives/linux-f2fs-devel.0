Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C5AE606A687
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 23 Dec 2026 07:06:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=RCziDEsU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=BR1XTuK4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=IT7OLMtf;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fA6YJbV1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-Id:MIME-Version:Date:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xDlSJ2NxJFCnb/ierkvE2JDgG4mpCK3/U4r0xcJIZPU=; b=RCziDEsU/YgWkLK5niaeMdvzd4
	gdU2erzsbgz3m6kvsuPQqzNEFfE5UWeNKkyKrfzyeswdvFMJcdPG4faPqX16S6oBIfuGCQ9rq6PKq
	0CdzUu0Tw2FUXg0vxhh97NNd3XqOG8wKFKcFJMZ2zbwd/tQL5AaHGBDTSA44tr2jsQYU=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xgGR4-000000007ni-3DxR;
	Wed, 23 Dec 2026 07:06:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <devnull+daejun7.park.samsung.com@kernel.org>)
 id 1xgGR3-000000007nS-1SGP
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 07:06:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Reply-To:Cc:To:Message-Id
 :Content-Type:MIME-Version:Subject:Date:From:Sender:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=raOeBq5KlEfzk+HShXgTvEYEMdtP1nyzJE07NrN+Nhs=; b=BR1XTuK4+tvEvEESURm0VV/jiM
 UOPWJhjcFMd3kL9jR5obfyAQPmamB9+6ldjSdFYQI0B2cFdal8augC7I8fh7GyMDjaxLrqBRxLkKX
 J8BwxRtBW8xNs82hhxucKmXacGXGgUN3RocKd4fmyLHbLX1jSzwhVs08sJOr6wv+MKbI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Reply-To:Cc:To:Message-Id:Content-Type:
 MIME-Version:Subject:Date:From:Sender:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=raOeBq5KlEfzk+HShXgTvEYEMdtP1nyzJE07NrN+Nhs=; b=IT7OLMtfpSY5Ab05qD3ihwbzso
 z/EgtO4V0EVLaCeZ+0GOEBzMjStEe7xT40+29SX6zCurX8dpat2UJpdMvu771JmcjnNB9tEBlcmHY
 jYUlm3vF5SwCOdofOB34Ci3s9QnZV4HSSMSDJJ404ESUOJkUlW/zHNphD6mv8P9dy0s4=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgGR1-000000000kj-3D0H
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 07:06:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1819F60103;
 Wed, 23 Dec 2026 07:06:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798009605;
 b=y9WxThQHEHdOZjbLHvCJx62I8gPWUwTHi8UZNRaW1Ha86AiPXPy04Tlz00pRG2wWlrUD
 ZOgXYLfiJAI8BJ/fcTj3lW6KWR4RQ8+A4BZXVNKfA6xcyDMMpe4NYSBZs2UrmBsfjdgBe
 Oy+FbEyvMc3QsooCCQA6MJAz0hhZJP/+o90uajGiSOLJBk/ySpTTrPd4Q/E6FEHgN4mEc
 zlU8VCJ8FYTGH2qWLhW++CWWpnba4NF4lmy+IKzYcZrJEpZf6833gIbFAaNVO6fpo3Oce
 32Q8D38CSFtmu28vGH7Bhh7QAFmjubcFGDT5hCh82z3alA/QVsmmJhaqhT/yJD+lmwg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798009605;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
 Content-Transfer-Encoding;
 bh=raOeBq5KlEfzk+HShXgTvEYEMdtP1nyzJE07NrN+Nhs=;
 b=v95rFWzecwBzvgd3Xq0xKmntd4GtBdxh6N1XiYl0UZ3sh2kvTC+WQFrUdzPOk3x6IEQN
 rJww9j/+AJEs6GkiHPLMuOpAkJPAEYydqf/DGZTggYR7RPW79oN69hHYuThp03lucqpmH
 CNIyw6Ll0XAQXTWejgjfj7nDHwRCCY4LyZJIorXwmdGTFfPvRfvgzpaw/vatQn4fz5P28
 jxpCepKVWbjB/dXJp8T8vioNGVG/Tmhkt84w/ei6LsEve4Jy/rdAVmdNqSZXE3nTrKj7C
 UPKY27tEc2kGOxJUmpfAmPWf7UMBfMD+/Hdh6wELCMA+a9il814pNQg+YpUgTBJwUfw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 58FE91F000D9;
 Wed, 23 Dec 2026 07:06:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798009605;
 bh=raOeBq5KlEfzk+HShXgTvEYEMdtP1nyzJE07NrN+Nhs=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=fA6YJbV1jqoOp0yo3elHEXRd8KuCP89EeU3uGMYT84IB9xZtTl225YaJN8zey5FZW
 S8dArpYvvzsTdX4r3B/e8BE2ej2xHds12ge/vfa6tx5KtYwY/k83cjaQHXgl7uJ/CN
 o7fEWE+fUA+HmtQp8pY9jkOeBeOJL/jxGDyPTvkhLGYc4WIG97XFEsO+qi+Q78+LW1
 qSvaikd/en5MF72Na4MutMC54/8nY5IyEO08rykLMXL2wDIlfncwobp9MW7eYzhfHI
 JS/5jhc/7Q5qJO7VZKa2Jt8qGE3dAeN+tGeNb9Fg4t8rZuwuRAWFNraChIWlX3NAjF
 5jNWwUd9oZAgQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id E263156E3F;
 Wed, 23 Dec 2026 07:06:44 +0000 (UTC)
Date: Wed, 23 Dec 2026 16:06:45 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261223-f2fs-iostat-period-v1-1-6da0da21fc90@samsung.com>
X-B4-Tracking: v=1; b=H4sIAARzK2sC/x3MMQqAMAxA0atIZgNt1CJeRRykJprFSiMiiHe3O
 P7h/QeMs7LBUD2Q+VLTtJfwdQVxm/eVUZfSQI6CJ2pQSAw12TmfeBSbFvS9tE4ih66LUOCRWfT
 +p+P0vh+Rl/dcZAAAAA==
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798009604; l=1205;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=HRNc/gu0QZiAO69yxxtjusACQDUNIk9UTi2o6rBfc50=;
 b=DN3C++3saJwRloYwM4BlJdOdkT9LOh0+1M2fjr6z+o+WX585ukBuQJx3vbDziDhk29yJUo/yd
 oK5GR8f2JQSCkiAVyJlDGrlEonbuhzGnCvkHy9ODzLYyz0OVzz+wQWF
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgGR1-000000000kj-3D0H
Subject: [f2fs-dev] [PATCH] f2fs: fix the maximum iostat period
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

The comment above MAX_IOSTAT_PERIOD_MS says that the maximum is 1 day,
but the value is 8640000 ms, which is 2.4 hours. Writing a longer period
to iostat_period_ms fails with -EINVAL.

Add the missing zero.

Fixes: 2bc4bea33848 ("f2fs: add tracepoint for f2fs iostat")
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
Tested in a QEMU guest. Writing 86400000 to iostat_period_ms failed before
and works now. 86400001 is still rejected.
---
 fs/f2fs/iostat.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/f2fs/iostat.h b/fs/f2fs/iostat.h
index 2025225b5..55c268b5b 100644
--- a/fs/f2fs/iostat.h
+++ b/fs/f2fs/iostat.h
@@ -21,7 +21,7 @@ enum iostat_lat_type {
 #define DEFAULT_IOSTAT_PERIOD_MS	3000
 #define MIN_IOSTAT_PERIOD_MS		100
 /* maximum period of iostat tracing is 1 day */
-#define MAX_IOSTAT_PERIOD_MS		8640000
+#define MAX_IOSTAT_PERIOD_MS		86400000
 
 struct iostat_lat_info {
 	unsigned long sum_lat[MAX_IO_TYPE][NR_PAGE_TYPE];	/* sum of io latencies */

---
base-commit: 7b9e3243d8c3b553e14c283d111f274308f8975a
change-id: 20261223-f2fs-iostat-period-18f40fce655c

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
