Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF2B8606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 12:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DrKMlT8Y;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=M4io87Pd;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YsUQRzaG;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RwUjsEhm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-Id:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=DtjUiLnd0I74RIbRqXHaKTIC2B2rFOS7Uo6FUhESTNM=; b=DrKMlT8YE7j0s41o7ASa8KecmJ
	M1ORBOJ6U1Ut/rGZ3O0FTYVfWp3eg3UBCugy9d/AOcMmAfkjbHKjenCj4dY5ZXQ4c7Zr1sBrZpaWF
	Dz4SAL0ILm30uBNCzukGR2P97q+3mmC2zoObxnt0KW1RzGo754hF8Bm5Tonl3MitsqJ8=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xc033-000000006Db-2ck0;
	Fri, 11 Dec 2026 12:48:29 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <yifeichu24@gmail.com>) id 1xc031-000000006DU-337q
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 12:48:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=VdQGng5O+phJrjH7vwj2Mv+5/qvDoegINKM5s4fxpHA=; b=M4io87Pd4+AJ6haQCxqdgk/TYc
 jV8MaEAgqACTdkS2vW6++OCxvAymJLKAnAPWzI4Z8gC9RLBPWDZTGBhtN1cLVl/ZliegOHQl5OtWn
 fIA91Zwyq0EB9nKssq4xo1LP269V+rm5RYBhRsPXUDqJqfVEB7IzeLty8pxiRBpL7fLs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-Id:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=VdQGng5O+phJrjH7vwj2Mv+5/qvDoegINKM5s4fxpHA=; b=YsUQRzaGY59x2puflfPOArmJaa
 xYCiLSBblwkwxauTiwSYS4OsUIFFaLeZpHgugBpJOSyZVsDHTqPuhoP5Wsa/zjAK4a3ARO3oVUGXQ
 1y5R2pMQvEVtmTaqMXaiGBJLmaxCeB2AAHH7byJ2xvPDUG7gATy9kB2a98PwMalk1XGs=;
Received: from mail-pi2-f11.google.com ([74.125.227.203])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xc030-0000000072o-1gMM
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 12:48:27 +0000
Received: by mail-pi2-f11.google.com with SMTP id
 41be03b00d2f7-ce13884dcbfso356387a12.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 04:48:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796993301; x=1797598101; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VdQGng5O+phJrjH7vwj2Mv+5/qvDoegINKM5s4fxpHA=;
 b=RwUjsEhm3FbmbUSkrWK77Biklzu7jtxVpWHNGwJ6FAcFZJ/FLTcHZP3puJMNs+DOuh
 /AywrTtbD95PnAzo7MWUEFpT3oI0y7gatwZi9fs51fed9BkSMbNH3A/+YE2EJlasmbk4
 pxNpNuo96s1N2KwoznrmxMNQCnwkDoA1S6mII6LO6HOmFT6FoSDglNiMTtVHCFT8RZRO
 guChtvdoEC9HaJcEIuDvUiqg4SLdfg5mYRPQYirUAtxsV7ZzSdrQqgy+8Ep/YsZ452z0
 lWbYSgieKR4nxSV4XABLl8kIO++M9HsP4OCr3ypdbbQwd5GvrViAY23Loh0icN2AoJdw
 OnbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796993301; x=1797598101;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VdQGng5O+phJrjH7vwj2Mv+5/qvDoegINKM5s4fxpHA=;
 b=dwRXMfbw4cKgA7CAu2y/tiWhLY0r29k+Y/ucTRI9l4+jn5n2godyKuPlQRbW5zqZUc
 4WTXTZZ8nMn4F8+2WOQybyLIvDBpp66o750KEioby7f+XeDfBwhYkCOEjhvwfOu6wVkR
 v6SC0PXRdDK4V96kH1U8LMNJQTCUpmC63f64gwwuzx56A1zkY3uzLikqyzOr7wo0HVIY
 /NJRc0dvKq0uD7ZEkXWGhystvA1yRrSgzYUyRsmz8+/i0Tnyjz5P4c/q9qHxtd9EMs3G
 nAcGaG/xpl8waLWbC+tGD6KYLgG7z6wgM2VVzwOC2u1LMt2NljUTlMGe/8ohyLEKgjgS
 4VQg==
X-Gm-Message-State: AB4q+uHtZEmOww0lAzbGJBCqM9mRkjvpZJpbRRKb+J0EcG+1cF+VXsUQ
 L0Ltcv34kK+XDg/BsOK6gbheCMxmPYqbi3G6fvkoTif5lAZL6FJZqnPT5yyZeKq5vm4=
X-Gm-Gg: AZFdTZdGDCYZdsakc5U40CZxqaN3QjMDHAMsHBcEKK4gr812Lw53v+1AFd/AkLDGi37
 aNbZPM/gFIrFMs5wz/gaooD6BDmjbk5vh+5mIXVKQRxoCTZcNoHqW2e6OKitmp4t3p0txa4WKOk
 42DZfVw/Fqkl0HAKRlzUQw23z6v3sNSTJTmm8UipEBMsfsikSZsdhworQc1ELDTG9TUId6ewkkw
 m0WLTVFHaMBWNjDT58EIkvvyfC4CW3l/IGfi7yGnq42YGlm9HvMtaka3jkYGh5+IN3gaoxvCPjS
 CHs6EWfw8mjVWg8Oixdi5Lw/uBTcEsCd3XSjNI8sbe3dUIxNNkSn0HvI1Rd8xTMdQMw1Btgfizv
 sg90V8ITZoUyqXllkPW7Wv9fAQHLiERe+aRxhTUf1hc/mabJZxlz5xuAqlfsM6tWKYNySUFhWKV
 crW4FnGRfWLwew6yTgRNfclstqRP9AV7jSMRVE4BnK4uHOUSFO8LmK4uWplNDbrnAAkXyu16VK2
 L39NPqcjPsMdRWyPQd7IOAt9BW9gwiSSTVqPxE7i9WrCalT6XjXB0UdtpvVL8CocYSwHjdupHp8
 Y9ZY5wa1GhtSjnV0aDeJwT3lY3UbgN21l4TnWzeuPg==
X-Received: by 2002:a05:6a00:2e07:b0:8e3:beab:f56d with SMTP id
 d2e1a72fcca58-8e7c5d2f2ddmr2629851b3a.41.1796993300673; 
 Fri, 11 Dec 2026 04:48:20 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e8be0859casm551981b3a.27.2026.12.11.04.48.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 04:48:20 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-f2fs-devel@lists.sourceforge.net
Date: Fri, 11 Dec 2026 12:48:12 +0000
Message-Id: <20261211124813.719943-2-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211124813.719943-1-yifeichu24@gmail.com>
References: <20261211124813.719943-1-yifeichu24@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xc030-0000000072o-1gMM
Subject: [f2fs-dev] [PATCH v2 1/2] f2fs: return an error when the entry to
 unlink is not found
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, linux-kernel@vger.kernel.org,
 Yifei Chu <yifeichu24@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

f2fs_find_entry() can return NULL with a folio that is not an error
pointer, and in that case @err is still the result of the previous
f2fs_dquot_initialize() calls, so f2fs_unlink() returns 0 without having
removed anything.

That 0 is indistinguishable from a successful removal for the caller.
Through ->unlink() it is hard to reach, because the VFS looks the entry up
first, but f2fs_symlink() calls the function directly and the rollback
added by the next patch has to tell "the removal was performed" from
"there was nothing to remove": return -ENOENT when the entry is not found.

This says nothing about whether an entry may be left behind; that is what
the rollback path in f2fs_symlink() deals with.

Signed-off-by: Yifei Chu <yifeichu24@gmail.com>
---
 fs/f2fs/namei.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
index cac03b8..4f93e1e 100644
--- a/fs/f2fs/namei.c
+++ b/fs/f2fs/namei.c
@@ -582,8 +582,12 @@ static int f2fs_unlink(struct inode *dir, struct dentry *dentry)
 
 	de = f2fs_find_entry(dir, &dentry->d_name, &folio);
 	if (!de) {
-		if (IS_ERR(folio))
-			err = PTR_ERR(folio);
+		/*
+		 * f2fs_symlink() uses this function to roll back a name it has
+		 * just created, so a missing entry means the removal did not
+		 * happen and must not be reported as success.
+		 */
+		err = IS_ERR(folio) ? PTR_ERR(folio) : -ENOENT;
 		goto out;
 	}
 


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
