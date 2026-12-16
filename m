Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA94606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Kw333u9S;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MbnxCIaB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=cXnRChX8;
	dkim=neutral header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=puY0n1Pm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=d9XCNztjhIqNm0rEO+zz4l/ITBIf88xAc3RGr5l3VhU=; b=Kw333u9StA2VteUuvdj7FnBM2x
	2oWq2G29z9HJShU+e7h1vsMks0GjR5t2JQgoCQLke1g48hSshwjJvGXyJJTfx2ZIkOUefkzEQZX6x
	py6tKSTME85IBAeKtVwFy3VTcBhTQkOaKeDEmTxIL4XlLSkJHyAcVgTzp38s3zDc9/vI=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdn33-000000002H7-3sfD;
	Wed, 16 Dec 2026 11:19:53 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <adilger@dilger.ca>) id 1xdn2a-000000002GZ-0NY7
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 11:19:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Kpp6c5BhXJQVlThKwcgm9vGKIKPZI+3f3Bfn/BGE92E=; b=MbnxCIaBan9Vl/5SmioClzukgq
 +jvU2WAe4GlWkJTqz9x2Y+YRPmUerIgAeyfyWEneHtjS8n3zrnh95zDlbwFWn3Jy85MRBLFBXhx9s
 jPpzLjpv79DTg1wpKkgV1XHbU3GQkBO2CsicAxeG9KtOJVfQCXJCy1yXHIW91FI4EIb0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Kpp6c5BhXJQVlThKwcgm9vGKIKPZI+3f3Bfn/BGE92E=; b=cXnRChX8wx34tw0ZAi/zST6G1k
 noRdX/fooBoqEfRjJqXDCBCNf1rRcsbnRHfIrYsFNRXrO06vboXopQgpdWU9yu+2zQ6fEPEVa3lDU
 DVVbom2IiHabHnrRtOP6in+tHQBRXnvfQt/oUqNvFyJy9NtrWVyI1Oclg1fOJy7rZbME=;
Received: from mail-oa1-f48.google.com ([209.85.160.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdn2Z-000000004Pf-2rMr
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 11:19:24 +0000
Received: by mail-oa1-f48.google.com with SMTP id
 586e51a60fabf-483c607ccb4so1009178fac.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 16 Dec 2026 03:19:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797419958; x=1798024758;
 darn=lists.sourceforge.net; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Kpp6c5BhXJQVlThKwcgm9vGKIKPZI+3f3Bfn/BGE92E=;
 b=puY0n1PmZ85N8rbShFvonwGqFd/lmVqDjT7e5Qsqlp44Po8mhn3UDx/ofAzeL97Is6
 SJfpUGHsoFRdLkMChC6q1SoTbh8vaAWaNU4QeFzoJDIkycR4HjrbHjZ+1njo73zZK6MB
 EnnKSmWsLRbTK7FJ3cERUor3WwEZABuUTboi/pNLektUWdUI1URi+SANh1R/8UqI/G17
 NF14OoAV0ErAtx4UCMbJps77drR29okcEngHB2wwyn/G1R/ceIWgYkfeqhQ2kws/h7lR
 DsfSulqq4/yWlIUqIReZQzlBNGrn061/RClWi+hiXkLWVQruIO14EXoRi+QxDrvAHzwB
 i53g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797419958; x=1798024758;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Kpp6c5BhXJQVlThKwcgm9vGKIKPZI+3f3Bfn/BGE92E=;
 b=1O6OjVY5k4s7HlGcHQQPwClo9cavCdPB5jMWAgz3Mi5t3gHcurJMAXGLb42i6IlIUD
 DJ+V2NI3lGzgOLcjmTSR161OjmTUEC+TdKmyUcKpPZDktgJgJJV08+N0x3XljeoIcqPe
 z8Bcqs7fChO0HN9C95i6TvzRYTByKcXoFoFV5VcwNAwgewhf8+Tz7e69KHQ5AX3A5ufB
 xbUlINxQniAawrTUl30PCqq1qn4S3ACef2m2rMZpM4as21K8Ng/avrvNbEi6x6bmrKFh
 puVP9PU6eGUpsUWklgqivS+qlLLA4oShBizEW1fNuTVNWdqOS505JduCKhBdRESekW4a
 h0xQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGy91POUUV7B+7REDUBS5CHCzKsogZY+hqQjzjpDWagd+TM5YoQq2ccCrTf7FwIbDlY8lHsf+5zymPTEQcrEzkV@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGV/QAw1TG8c2fC2PdPRW+NB16Lf5Rv6w7x+Z+XA6Ek1Y72cTwZ
 /0W0k9f00y/NBSxxA0+lCRMaBlGkAciKYRZxj0gYPp2ZtDfYOgNK94SXxHyb1IbIBLm6O9IaS+a
 QmH/S+EBheA==
X-Gm-Gg: AZFdTZcycZuJb2/XdZV8mKjyGsHvvxGh1CCa1RziaVSbh2Pq5x0RNEITfbWsS62LCxv
 yemEWLz/5KDH8I1Xvj03jYpa2168RrmOlfivHlq+Ia6so0dzRtAWlyxuMLf/3gZ6ADeHRxd4vW7
 zsmjml3LLJYxCusRwIv0FA21Ke0Axck2biBO8cpfF6v17QEl3GhAYABskm9A9MYmWHGD1ATcApI
 GD/njeskIJxO72RuXdvv0S6F5Fm1TdkcLb6co/vtV93sxigIxBP6sFg0B+S0WFvNIP0TBsPolQH
 xZ38gYe6KdvFtHZfkCJgjML4HzJKMvh9P+VgrkErf8/pudrEPEDqHw4s6Ap9AUnOxCKpLB+r6rl
 CyxrvdAccabw6b6NgyTfV7mfJxTveZQlok/EpeChggFxp6TwTO40LNxTBg2QTKjvfMmc5eC+I1R
 pBpV0H0okvUSnQeTwNJKhDNCWq4gTQmb3G/t6X7GANql8Gf63EAZj+yQnuNoDZoVDllF5Xkf/bS
 A1sq7rtUI7a1p5DgDJypi1257Lr2KTJRubhax/I8gbcBOMEauUX0r/zkanybW/ynhaRsLUF1z27
 wXnpE3JmtsZVmLYqk0WzTCZj5+5m4uf05Rk9KpWA61UolsFe4ROuGdGRLwE5LjGwVIP7FQJMU1W
 myN1oce/UOKwbaOuDBvp40f2CEeD/W4Z6bNvk
X-Received: by 2002:a05:6a00:4506:b0:8e4:bdfa:20ef with SMTP id
 d2e1a72fcca58-8f0a3906493mr1481973b3a.38.1797418486021; 
 Wed, 16 Dec 2026 02:54:46 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net.
 [24.64.171.237]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a5ad101sm4761873b3a.53.2026.12.16.02.54.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:54:45 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: fstests@vger.kernel.org
Date: Wed, 16 Dec 2026 03:52:35 -0700
Message-ID: <20261216105434.1376465-1-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xdn2Z-000000004Pf-2rMr
Subject: [f2fs-dev] [PATCH 0/2] add a test for statx() STATX_PROJID
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: David Howells <dhowells@redhat.com>, Christian Brauner <brauner@kernel.org>,
 Zorro Lang <zlang@kernel.org>, linux-f2fs-devel@lists.sourceforge.net,
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-ext4@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a test for the new STATX_PROJID statx() mask bit and the
STATX_ATTR_PROJINHERIT attribute, posted to linux-fsdevel as
"[PATCH 0/5] statx: add STATX_PROJID to return project ID".

The first patch teaches src/stat_test to check stx_projid and the
projinherit attribute.  The second adds generic/812, which sets project
IDs and PROJINHERIT with xfs_io, and checks that statx() reports them,
that new files and directories inherit them, that 32-bit IDs work, and
that the values match FS_IOC_FSGETXATTR before and after a remount.

The test is skipped when the kernel or filesystem does not return
STATX_PROJID.  With the kernel series it passes on ext4, xfs and f2fs;
it fails on all three with a kernel that does not copy stx_projid out,
and is skipped on v6.18.  generic/423, which also uses stat_test,
still passes.


Andreas Dilger (2):
  src/stat_test: check stx_projid and STATX_ATTR_PROJINHERIT
  generic: test statx() project ID reporting

 src/stat_test.c       |  12 +++++
 src/statx.h           |   6 ++-
 tests/generic/812     | 104 ++++++++++++++++++++++++++++++++++++++++++
 tests/generic/812.out |   2 +
 4 files changed, 123 insertions(+), 1 deletion(-)
 create mode 100755 tests/generic/812
 create mode 100644 tests/generic/812.out


base-commit: 71641219a506ac62bfa231592394265ca812670e
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
