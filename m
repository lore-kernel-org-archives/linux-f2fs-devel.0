Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86090606A689
	for <linux-f2fs-devel@archiver.kernel.org>; Fri,  4 Dec 2026 02:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=mpU9js6g;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Yvan449T;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Cw113GMO;
	dkim=neutral header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CIej6aG3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=9LJuY09teLi5BCjCBMceeKeQgMOiaKI0Z9b4zyC/zQ8=; b=mpU9js6gHoFQzuAWN+MOjISau2
	1Gy85yU1EsZzHIGqcEgz0c5xlSN3+/CoZ4oJ5t1ei+xUih273UXAy/FVVukiy7sngj0pBPna8lSgK
	WCoPPuvAkoMyiADZGOJ581AqompHMJZeOHBmkhd9jmU5sYIn0cmUmAXjstVhvhDaBeD4=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZIpA-000000002GM-3w23;
	Fri, 04 Dec 2026 02:15:00 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <hppiscas@163.com>) id 1xZIp8-000000002GD-45cb
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 02:14:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Eo/F5y15279DQ/l8IdtKwNOC3ut0lqC+bv9XX9pK3fE=; b=Yvan449T1BJKppR1IKcDMkzWXw
 BDeug8GrBrpce6zAJBcO1TR+5Q1OpN6W7r9flsMQkNXdtd4APTq3yLKcUFRrAq4d84IRVD+zF+kCl
 HSLqc/Xg5+JtuhSNxgD9rwYLfDJsJwTV+u2n8vWFAzzqVL8HdUzH7Ra+9uZlZOsxf2Hg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Eo/F5y15279DQ/l8IdtKwNOC3ut0lqC+bv9XX9pK3fE=; b=Cw113GMOPIvPzFmghRTpx6AMkD
 okdMtfjrVR9Il7PPqKKDoTp+oZTOhYp1QzAcmuwoVkq8AfT3EWZvtXvDEBYyW6XI42N8VKWLTS0bp
 S5eJ1IbZbLF2YJc9KeQ99Tqn1bAhQoOGCbjWWDBoXBow1iBJFrHx/tXenMcdS+eRcgsk=;
Received: from m16.mail.163.com ([117.135.210.2])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZIp7-000000002HG-0KvQ
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 02:14:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Eo
 /F5y15279DQ/l8IdtKwNOC3ut0lqC+bv9XX9pK3fE=; b=CIej6aG33EDM8gOX/a
 YvQqJjvODRj7uxbl9JHFkMrQtAqaLkvtxGk893d0XwcJprUV2v6hSBcv7YVna7Vy
 d2cd15s+Egf9SnhHcdP5Vkmj8EWgjyrRp2hL2u7KFq7f9C3BNl0eLvg/K/ZTv9tx
 ki3Ts216ZtmsWC92e8mcEINfc=
Received: from localhost.localdomain (unknown [])
 by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id
 _____wD31wASIhJredcnNA--.65339S2; 
 Fri, 04 Dec 2026 10:14:42 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Date: Fri,  4 Dec 2026 10:14:40 +0800
Message-ID: <179635048007.74470.5060779512776858670@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD31wASIhJredcnNA--.65339S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFWDWr1xXFyDJr1kuF48JFb_yoW8AFyrpr
 Z5KFW8KwnrWr18Ja97AFy7WrZ8W34rAF4UWF4kK34jv3ZYgF9ayrySka9FvFy8Jr4xXw4x
 XrWjywnYvF4Y9FDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRuOJ8UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7RPrtGsSIhPFfwAA3T
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xZIp7-000000002HG-0KvQ
Subject: [f2fs-dev] [PATCH] f2fs: sysfs: use IS_ENABLED(CONFIG_UNICODE) for
 linear_lookup
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Pengpeng Hou <hppiscas@163.com>, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

F2FS provides the casefold linear lookup feature with modular Unicode
support, but the corresponding sysfs attribute and its table entry are
guarded by the built-in spelling of CONFIG_UNICODE.

Use IS_ENABLED at both sites so the advertised feature matches the
lookup capability.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 617e0491abe4 ("f2fs: sysfs: export linear_lookup in features directory")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built sysfs.o on x86-64 with GCC and W=1, F2FS_FS=m and UNICODE=m. With
the same configuration the f2fs_base_attr_linear_lookup symbol was
absent before the change and present afterwards. No filesystem was
mounted.

 fs/f2fs/sysfs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/sysfs.c b/fs/f2fs/sysfs.c
index 430356e500afd63a6c5fc4a1e9d7c0144cba0908..f453999f490355ea7b4fa5e18aaa1b0599cd7987 100644
--- a/fs/f2fs/sysfs.c
+++ b/fs/f2fs/sysfs.c
@@ -1421,7 +1421,7 @@ F2FS_FEATURE_RO_ATTR(readonly);
 F2FS_FEATURE_RO_ATTR(compression);
 #endif
 F2FS_FEATURE_RO_ATTR(pin_file);
-#ifdef CONFIG_UNICODE
+#if IS_ENABLED(CONFIG_UNICODE)
 F2FS_FEATURE_RO_ATTR(linear_lookup);
 #endif
 F2FS_FEATURE_RO_ATTR(packed_ssa);
@@ -1597,7 +1597,7 @@ static struct attribute *f2fs_feat_attrs[] = {
 	BASE_ATTR_LIST(compression),
 #endif
 	BASE_ATTR_LIST(pin_file),
-#ifdef CONFIG_UNICODE
+#if IS_ENABLED(CONFIG_UNICODE)
 	BASE_ATTR_LIST(linear_lookup),
 #endif
 	BASE_ATTR_LIST(packed_ssa),

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
