Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 721E5606A693
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jl5Hl6we;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=WJTPyv1V;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=F8bKgtue;
	dkim=neutral header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=a9eP8yT8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-Id:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=UgLMqisBoQdT+EeDc1ZR50h+juWRDp6YS3BnGQ+CqyA=; b=jl5Hl6we9lxOMTyFjHVWOBHXc8
	xXuq0hdc+Ge88DwehSCG66d8+z9rqYV6XkOWb1eTzHESRK+qcxJx/kKFD4R2zAPIgru+vt0N2DKWX
	gfR/AtQFJ3X21GFuBlRFwiM5yBwcA9MctNTeeydgl2jZQZCWWJxVjBO/APBiMvABhNNw=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiBN2-000000001Zh-2830;
	Mon, 28 Dec 2026 14:06:40 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <shawnq1@163.com>) id 1xiBN0-000000001ZR-2kAV
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 14:06:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-Id:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OfXrMvfvl9WvSYs+qa1DfvD162d4CqZH4Pk+A3hx95s=; b=WJTPyv1Vr/tzReKsjugMALYMJ7
 LV8O84AykpeyQtRGjRYRGhCsocys04BTmIFJ4q2b765S+qJ89gr/fdhvWmmRmjxF7BPhtK1HpALcZ
 ALPuAEwhHWU/XLZSq8xjTy6zfwzfCX9xSEVnXzs51uB+jS5G2Z9V8/doXLC+F9R3afqk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OfXrMvfvl9WvSYs+qa1DfvD162d4CqZH4Pk+A3hx95s=; b=F8bKgtuenD359Eyy6wS/sSS1MP
 jIziBqIaOOZGcZdutinIX42fWB3vEB/xpnP99HHkYUuLCg3ataPMJ8iJla3x3ZAryKWzdGFd3jXIY
 VW08B2Lat5RyMiigjo7YQ8kmZxoehO3kv9iDMgbR5fWUCthQO/w5lPNizI6p5pn1U9Ys=;
Received: from m16.mail.163.com ([220.197.31.4])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiBMy-000000002gb-2CSM
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 14:06:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Of
 XrMvfvl9WvSYs+qa1DfvD162d4CqZH4Pk+A3hx95s=; b=a9eP8yT89qpkV8Nqdz
 Lr+xzflcqE6dJwn6A9N0/8C2LegRY6MuzzlT/gkXFY0QAXn88LWKspIum9NJ5ViP
 uvqJiKb1HsuNBybKoHFo+G2tQCGAdybYTE43ty/6BTjg3fHUBk8yjRQ4FgeQC3/5
 wJWj32lR11NXpJfzCU8oE6PfU=
Received: from shaos.localdomain (unknown [])
 by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id
 _____wDXP17bbDJrpLOKRg--.20208S2; 
 Mon, 28 Dec 2026 22:06:20 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: jaegeuk@kernel.org
Date: Mon, 28 Dec 2026 14:06:19 +0000
Message-Id: <20261228140619.3605736-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wDXP17bbDJrpLOKRg--.20208S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zr17Wr17tF47ZFWfXFW3GFg_yoW8GrW3pr
 yUGF1UG398uFy7WFyvyF18XryF93s8CFZ0qa15Krs5AF1DXw48Kr15t345ZF10yrWrZa4j
 vF45uFn7uanxJaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j5jjgUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzxy5x2sybNy9cwAA3K
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xiBMy-000000002gb-2CSM
Subject: [f2fs-dev] [PATCH] f2fs: reject inline data inodes with blocks
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

f2fs_sanity_check_inline_data() returns false when an inode marked for
inline data has blocks. The caller interprets false as a successful
sanity check, so the inconsistent inode bypasses the remaining
inline-data validation.

Return true when inode_has_blocks() detects blocks so the caller rejects
the inconsistent inline-data inode. Valid inline-data inodes are
unaffected.

Fixes: c240c87bcd44 ("f2fs: fix to do sanity check on blocks for inline_data inode")
Cc: stable@vger.kernel.org
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
Tested: The supplied QEMU evidence reports that the baseline accepted the
        malformed inline-data inode. With the patch, the guest logged that
        the inode should not have inline_data and rejected the later access
        with EUCLEAN. The log identifies Linux 7.4.0-rc7+ but does not
        record the source commit.

fs/f2fs/inline.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/f2fs/inline.c b/fs/f2fs/inline.c
index 273b6428c9f9..ffeb0732a339 100644
--- a/fs/f2fs/inline.c
+++ b/fs/f2fs/inline.c
@@ -53,7 +53,7 @@ bool f2fs_sanity_check_inline_data(struct inode *inode, struct f2fs_cached_block
 	if (!f2fs_has_inline_data(inode))
 		return false;
 
 	if (inode_has_blocks(inode, ientry))
-		return false;
+		return true;
 
 	if (!support_inline_data(inode))
 		return true;



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
