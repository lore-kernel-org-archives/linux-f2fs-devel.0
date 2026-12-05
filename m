Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F2A8606A322
	for <linux-f2fs-devel@archiver.kernel.org>; Sat,  5 Dec 2026 08:11:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=P2pC9WUu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fdHkHUsn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=e0kJSILP;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oIJ99eyO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=WwSIp29STtwfv/m+BP9fAdq6tQSq2t66pb4eAjJKLtU=; b=P2pC9WUuc4cXtbRxd7j8BcqZDW
	scn7Srj50OjjM50QxSXIb+fgMy8Ky0CJUnMMRD5ASfvXkbzDjUnSvuOr9QsRtNePSadjO4plWj7tD
	nnXHAuLoPmaWwjZF3w+NoJRxxQgi2euedG9/n++sTFz5t/7PrVeOBroEQDM0tDzA/8Hk=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZkrS-000000004Dv-1fHS;
	Sat, 05 Dec 2026 08:11:14 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <parkhj062@gmail.com>) id 1xZkrQ-000000004Dh-3FIk
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 05 Dec 2026 08:11:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Q91z2uMpC2rU3AWdpa/8aLEdL0fjKKe9LGg7YgYGSfM=; b=fdHkHUsneovY34KRtmkN4tWstO
 cjB40yMakXA0dc1MRRtizIJi+TBP7dWiuPAX/TUemCkrAs56/6WAeeUAvh4TULCouvRT1lOkQjZrN
 Mc+Yd+Nkpv+6Mb+VRYX9BnlbhVz4PS80eCjH7li2ax+edcOqfayZS2YltuBYxR/m/CS0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Q91z2uMpC2rU3AWdpa/8aLEdL0fjKKe9LGg7YgYGSfM=; b=e0kJSILPp2faCoz+nmIZZkdW+i
 uZ/+qS+u2mhh81Li+YqaMAU5FoHaqP6HtqAz+PFQZQMKN9OvXrbnugTlLVlCs0+B+Ze1Jxx+lEeLt
 l1gYiMGWyo53evYcSLu+PN5hUVKCj0fCeHfyjs3iYN6ShZn46tHJC/bVmc4ZmZR8ukos=;
Received: from mail-pf1-f178.google.com ([209.85.210.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZkrP-000000002Ok-1osO
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 05 Dec 2026 08:11:12 +0000
Received: by mail-pf1-f178.google.com with SMTP id
 d2e1a72fcca58-8c70c2ab5a2so833778b3a.3
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sat, 05 Dec 2026 00:11:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796458266; x=1797063066; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Q91z2uMpC2rU3AWdpa/8aLEdL0fjKKe9LGg7YgYGSfM=;
 b=oIJ99eyO1SH4BxA8Cqz2lzVtc7rEK8ifmWW6a/SRJ7C4srHR253Su82jfmwpnC0LXQ
 V7Y3P4xMK5wzSdZ/z8BndRmpvSfJEk0M8K7F12mOK2VSl/J566PUQk/dJSE7EiDJLfJ1
 fZ0y3pwFkq3Gt3tq+baX/WIy1g/QYtvWcNVEoKo0HDg5uMeKUtG6d13HMXe3xmDsrv10
 RKgeTWM+0ClucYocBNs38FNeBBpMn2OAWtMSoFW394+IPv6DjjOVT91rptdh2UUUoYWG
 bY6H/bkT2Im/XyEV2XSE1qTVK01jnmCoVd5tjyrs4UOD+QmgaIeeQeJnQuxO/jqaNbc4
 LEgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796458266; x=1797063066;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Q91z2uMpC2rU3AWdpa/8aLEdL0fjKKe9LGg7YgYGSfM=;
 b=oNVE9Mk0uEjSfO0oFGbUFSf1lcnOBneqtD1dzuzfATcDSfZKDfePoe5LBEyDgnm88W
 6Azjzh+UhbNke748BRgU60E3HpW6eAwktjc7u9RFRzhnbRo6AxF0Z80HkCwz4e4HmJHz
 V2iEtgxZB6dQ1B2PTrUBl+jMkPJxLa2KlC2k7BT7zwb0Zxe7bsCRJFpHdqeFx0rjfg1v
 0hdaX5IvwUbJ3lqGO0NWQMPaw7J5UZhfhVuZni99j+tCh7LKCDfxDf/hdjaOP3zgOgTb
 aQtvgspNWyeH9AX6XmLgblUl5Bw4kGUHwFWqhEydMNzY4G3AaXUwZp5WiUq7UdLbFraJ
 eWlA==
X-Forwarded-Encrypted: i=1;
 AL+hErExT4ZGblShQuneZIqa/Rx1nBtDnr8dUKyjaEJFvnmSa4kT/mIfo/lo2nfRMh4ZKT2fejMrbjUwigz+mPrZiPU9@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9hktyjfDL7kEUIFiYCjP+2XXD0p90AuFFBAlw0WHrbnpV6nmGb
 wv958CVYAi9p+3E5ER+oxfHg0IFFobxg/BugL/1lW2sqnjSoy0tD5FM1
X-Gm-Gg: AZFdTZevC03rRifyXZNpNWUAQmOTnw3XSeqqQtUB28uWB5thvJj/jt5cOLI9fcjaz3/
 4GbygY0IlQADwr16hbfn19IKlP/IcPXxHk0X7OpLsUIxeagGJ1YBaMfB0DzXgk2mUM5MjmFsWsq
 wqva6k3EweEmcalPoP6pg1t4nGY6s7Vh+OrBQUeNYEuL+j2GPKu5qhs/mHPvQls85elnhQw3o2V
 EGP1o7v5jeCdFZh5ynJehKpCFlq2koEANzWf4raz+j0NHRMLFrrXTThRP5mOgHk1GPx+ril1DkZ
 iHsBxjqr31SxQjmCj/PAuZAnEn1Xrd9lIFqGESClGa/L8afMqvkwB7HmNVjMg5Xs+j8reYY+pT2
 jh7UxMbSaf97gdoNYX0nms8Wy82II9ieyp7C2+Vjlt0lyAJa/HC7VdDLUTGt+bHVpYPs5mE/lCA
 5VzZmXmGei3nyRmdqsVVpkLDcmJSajjC/7/pRwcoLqitKOTnGCxT/n7GTEOye/3sTacVuQ/allq
 +u8cCnbJ1xmvNvqbpT6jD1bt7GGokMCY6zu73Io0gxaojmltRHf+L+8Sq+H9v+dqyFiSXq5+4Rk
 6bDvdTMF5K4frXH3+E0VdjDfqs/Dwajbrp7/NtSh+97x/AqRB2mFRoemWu4siakwStyytgqrnmP
 4yOo=
X-Received: by 2002:a05:6a00:10d3:b0:892:a02d:b6c8 with SMTP id
 d2e1a72fcca58-8de2d4266f2mr3318306b3a.22.1796458265638; 
 Sat, 05 Dec 2026 00:11:05 -0800 (PST)
Received: from EVO-X2.tailde7a2d.ts.net ([121.125.111.193])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8dfe398387dsm526494b3a.49.2026.12.05.00.11.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 00:11:05 -0800 (PST)
From: Hojeong Park <parkhj062@gmail.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Date: Sat,  5 Dec 2026 17:10:11 +0900
Message-ID: <20261205081011.64244-1-parkhj062@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xZkrP-000000002Ok-1osO
Subject: [f2fs-dev] [PATCH] f2fs: doc: fix broken Flash Card Survey link
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: linux-f2fs-devel@lists.sourceforge.net, linux-doc@vger.kernel.org,
 parkhj062@gmail.com, corbet@lwn.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Flash Card Survey link returns HTTP 404. Replace it with an
Internet Archive snapshot preserving the original survey content.

Signed-off-by: Hojeong Park <parkhj062@gmail.com>
---
 Documentation/filesystems/f2fs.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/filesystems/f2fs.rst b/Documentation/filesystems/f2fs.rst
index 55798421f2c4..72027197dd07 100644
--- a/Documentation/filesystems/f2fs.rst
+++ b/Documentation/filesystems/f2fs.rst
@@ -626,7 +626,7 @@ start block address of Main area with the zone size by reserving some segments
 in SSA area.
 
 Reference the following survey for additional technical details.
-https://wiki.linaro.org/WorkingGroups/Kernel/Projects/FlashCardSurvey
+https://web.archive.org/web/20171016194250/https://wiki.linaro.org/WorkingGroups/KernelArchived/Projects/FlashCardSurvey
 
 File System Metadata Structure
 ------------------------------
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
