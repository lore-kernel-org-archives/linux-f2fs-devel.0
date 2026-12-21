Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 224C1606A335
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=F81wzdhp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=eHZGw/Fb;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RAD/9l8e;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dxX6oGGP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=h/t4vGIhfInSijpB9LwmAGT4gWzhhC99ybz1KWJ9CQM=; b=F81wzdhpqIn+AIyunPub7+s2Up
	z2451ncXcPCpruP4RNIYtsva4DygWekz+sgSGhbmK29EyHlG7gNg+QbBuVeokJq8MLmbeP45GtRDb
	WdLjMg2i2rN68FeEJErFciz/NEOk4mqs7ZMI3AcZKHHncblhFCfF0JH/2i9fRZSuTg9A=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfelX-000000005XE-3kFy;
	Mon, 21 Dec 2026 14:53:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chelsyratnawat2001@gmail.com>)
 id 1xfelW-000000005X7-1YFx
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 14:53:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=apSpLrhUdoAWcgmVOVJi/ij7x7oykL1nIekmWm4Jtio=; b=eHZGw/FbhnNz31DNrg1yn/Bdcq
 Eoo4FGvc8jwF513IeC0rmGjxg2FnqBCbhq1zumyzzEHJEhVAc3/DjqJe3P23URdZEXtnMFnqU2Qc9
 2tHbsxMhX7wWDKnjsD1lTp5GlpTpP+h+yRP6WiVWk2vcQ4eIL9EVtSugNH6jR1h8rMRg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=apSpLrhUdoAWcgmVOVJi/ij7x7oykL1nIekmWm4Jtio=; b=RAD/9l8ez+x2ZxpzC2/uD+Ucwv
 z9dQ75mGFbMc4+wcilzRETmTaci3DzdjmxmLx3TPCr5h4l950iGV9G3OmJm5dWhp+VUH4S8wBMSZD
 tE3zIIoUlTiRp2+Ib1Z/64khu1O/qP8jGmm9PmPKPZoxcjxi22NBVmkg7mhkwucTW+YQ=;
Received: from mail-dy1-f179.google.com ([74.125.82.179])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfelW-000000005Ba-040I
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 14:53:30 +0000
Received: by mail-dy1-f179.google.com with SMTP id
 5a478bee46e88-38aad6102a7so177173eec.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 06:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797864804; x=1798469604; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=apSpLrhUdoAWcgmVOVJi/ij7x7oykL1nIekmWm4Jtio=;
 b=dxX6oGGPozkp5bBYQW3wNswwyhu+mQT6HJO/DzX5UNOXGmrrLYXTcIL7zKk5jy+WlW
 YFKLLamYp2+TPUveVd3741VIc0R6+5AE5idDCnbiaZ96BCkopFhp6D6Q1KMjWF1iRFnv
 E2D+SU5HvyvLRbDYsuNdwWsHKBU8URbg/R0A9eKSJAokWt3a0R6GyfacS/7sRifXRAOn
 R1RkyLCuK63Usu9pLzrAHF7MMsC+QWRDpURCFzyQW6+azeoRbh4Vt1OWym3BiPbQG+7E
 X87N2dFRIqc6QL4dTDMKwLm9MET+A2yPgcjdqmPOmruXI4t1S0H7bHgjR9ZLRNti3KHS
 ClRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797864804; x=1798469604;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=apSpLrhUdoAWcgmVOVJi/ij7x7oykL1nIekmWm4Jtio=;
 b=AdrAL42POuLL2fOuDR6Rl7DaL4UPb7VNzU63WhTIfoTFm260vQhrlS8DTF+gvq18Il
 /siqoDjQHF8bWU1coybuGonwQwyWYKZT1fYdE0buZx1urhc1z7tiBrI31HVwF8YZ1SbW
 3A52Xac3s5thoZJD+yIRcFGybj6clds0+PPQI2nIde0wy5Qby6xiRI9O3OgFGJ+Ye2R0
 oWKuhZTevWRokbITEXODc+rgwC21zviYMv4jby1Rw6zRRPzr67ZX2v6e6I5boHJuYga4
 WE/dJ/dyr7K+xbLJCvB+5D2a2Vf2SS0w482x7Y7cOxjeYC2hacM7hLfkxSlnhHpXe8TI
 ppcA==
X-Gm-Message-State: AB4q+uFqGzuZb/FdfTEpLkN10ekG3F4vk4Sa7MXpOZyJP/PZK6RHfhPr
 eInY3EyXXwZTDszMXGO/ZB4tmQlKQV0s0PQo9VYkhBneGufFg9kPyp/s
X-Gm-Gg: AZFdTZdmNK5DzTRYBahppFbfqPeHY1XU38RswT364gbG7qd5C5OlpIAc5bfJLWBXCTC
 O7Hywo5eQ77vNoGZkEcLZRybZBgpcbNd0CcLZGDwoLLIrmAMeIdh0DgrxlLHX6EJT5Sv+4ihPUE
 m8DJRZEHiKAZyTjnjqRIec2Crzf+76phnVieQKVEeWdrRFZmueXi2S6n8qClcMFbLGqtVOHEPdp
 BAi6rvqGPHjBJaopqOFjayyJEOQ3fpgDDUrZl+JA13jDunQpcB/suPFNytK2SIdiuumTwbJ1sWE
 szZ52C8n1R/PW06ClkjGUpWCgLDjJN0651VkvCEr6EQwW9aAbznC+yV3XgMZOzWjoMbgPcbYXkR
 4bqkm2RDsmPw6m7l1glHu02f0fkf6uarX8sJOAMEjUAYQn8ufSRcoEDnIGM4fNwMRHJllL5v14V
 LZnrUjBcP8SaMazpchoYADeUpp3rpP6uBetsNOkNvMwlyixXyy0OlHkZDFxGDUX4hjAqyXxd+ZL
 1Rk69QYEp1pmG7Fj+6VJTJXeNm61aOTqhejfNbEjGAAo8xuYeb4dIMPYJVK/dLxneSY0zSkdUO+
 4UFXnGwBycFV9TUhKpBCN+fEPKZjbZUiKq7X7nwagRFwSlTCpzWozbqK2Jk+S5JxTxPaauwJfE/
 ir/9Xy0sHUT0NK52xDXPSGxWY9Q85m41mW9wZ
X-Received: by 2002:a05:693c:a8c2:20b0:38a:ca28:64b6 with SMTP id
 5a478bee46e88-38ad46fd89bmr225793eec.9.1797864804115; 
 Mon, 21 Dec 2026 06:53:24 -0800 (PST)
Received: from ub-linux711.fyre.ibm.com ([170.225.223.17])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a394418sm25013011eec.27.2026.12.21.06.53.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 06:53:23 -0800 (PST)
From: Chelsy Ratnawat <chelsyratnawat2001@gmail.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Date: Mon, 21 Dec 2026 06:53:07 -0800
Message-ID: <20261221145307.195339-1-chelsyratnawat2001@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xfelW-000000005Ba-040I
Subject: [f2fs-dev] [PATCH] f2fs: document @need_check in
 f2fs_issue_discard_timeout()
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Chelsy Ratnawat <chelsyratnawat2001@gmail.com>,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 6af249c996f7 ("f2fs: fix to do sanity check on
dcc->discard_cmd_cnt conditionally") added the need_check parameter to
f2fs_issue_discard_timeout() but did not update its kernel-doc comment,
so scripts/kernel-doc warns:

Warning: fs/f2fs/segment.c:1893 function parameter 'need_check' not
described in 'f2fs_issue_discard_timeout'

Describe @need_check, which makes the function trigger f2fs_bug_on()
if any discard command remains pending.

No functional change.

Fixes: 6af249c996f7 ("f2fs: fix to do sanity check on dcc->discard_cmd_cnt conditionally")
Signed-off-by: Chelsy Ratnawat <chelsyratnawat2001@gmail.com>
---
 fs/f2fs/segment.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/f2fs/segment.c b/fs/f2fs/segment.c
index 788f8b050249..f7f915750670 100644
--- a/fs/f2fs/segment.c
+++ b/fs/f2fs/segment.c
@@ -1885,6 +1885,7 @@ void f2fs_stop_discard_thread(struct f2fs_sb_info *sbi)
 /**
  * f2fs_issue_discard_timeout() - Issue all discard cmd within UMOUNT_DISCARD_TIMEOUT
  * @sbi: the f2fs_sb_info data for discard cmd to issue
+ * @need_check: trigger f2fs_bug_on() if any discard cmd remains pending
  *
  * When UMOUNT_DISCARD_TIMEOUT is exceeded, all remaining discard commands will be dropped
  *
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
