Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58AF0606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:13:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=d6Y4XlyV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=LNeYmHl3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=kTjWJneF;
	dkim=neutral header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RyCe+fTs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hsYu4eBrikQvJKH1A3Ax4M1lwdRUIlRzG0K83c1PEX4=; b=d6Y4XlyVuxRDqKFEGmZRecFWJF
	k7FVOAOUxSvvoJ6ky+tl/Fy2udKelvxYaraLz1meNEJ7IX1HpuNzYcPKchkkpl4bOfUNXfvbo8YQg
	RnKJ3aX1pJuaafEvXLs4ZPn8mQAcGUSnxy7/a/B98MIDL7TNXkm4CIt6btE1JC/yf8bc=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaZTL-000000000De-2qpJ;
	Mon, 07 Dec 2026 14:13:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1) (envelope-from
 <3_L4WawwKADUagiljRbfnjbZXffXcV.Tfd@flex--jprusakowski.bounces.google.com>)
 id 1xaZT2-000000000CJ-2sVB
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:13:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:From:Subject:Message-ID:
 References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=hb/dBXxx8Jd7I33lzcXqJmIPheKCcvVYsG1ZsbXytzo=; b=L
 NeYmHl3FMiZK7RQp4PPrXaFwooKDj/Ko2uB1H1MX+k4L4rhQqJML70/SLt1KnQORJdSxpocuU/R62
 sSg2YMawhS9mUByAPsKhwDmx9s4pvkUNM73QUbDmue15i6YlSid0vduH+6mVm6NIrNsCqRpEXkDBM
 u73+eZAh1J0Hfnhg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
 In-Reply-To:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hb/dBXxx8Jd7I33lzcXqJmIPheKCcvVYsG1ZsbXytzo=; b=kTjWJneFbdkVl7bxkDI2MLaZki
 KC0E5IqtaclxfFmjfaVkUSA6oCFDKX31+FCR1GXt4cVvPo2I3rfVfl5rk7zV7sUuWzQ2BPZpoeEDL
 tLdBQQUzO0uGe2cd87CZa22upEcOJcGVU+U+/Mi71Ul+H2kUgiaqOb9WfjKsPLuABfQA=;
Received: from mail-ej1-f71.google.com ([209.85.218.71])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaZT1-000000001zL-1LIf
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:13:24 +0000
Received: by mail-ej1-f71.google.com with SMTP id
 a640c23a62f3a-c554807b1ccso33372066b.2
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 06:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796652797; x=1797257597;
 darn=lists.sourceforge.net; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=hb/dBXxx8Jd7I33lzcXqJmIPheKCcvVYsG1ZsbXytzo=;
 b=RyCe+fTsHWwtz/ipLwJV5iguy/7MT+wlTpfM1Ld++Kabhpjw7dSLeA447vOzlr5Kef
 HVCDks/VarPqn0x+YGEBIRBbGgB0XKcTe9xJc3axKDITqlJGhyTXJJdS8IlgSgLqpSyj
 ko5kezQGEdww+EFv6WM3j2w7C1Bzsod9qnSXiKO2zgoZFEjsTekE7gnDVdVekB+pZvW4
 jfBNzuGebhR66md3Pe5HslQEUhXHnwwCNcucMqUApUjKkDpxVKZHkWXIkJfLrWW3X+vj
 45fENuvhhbadXyFsNY2GRi0vTwl6PsSLZBiokV0jft1cruGNxnqWOHkA9nMNGT4LOKpp
 BimA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796652797; x=1797257597;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hb/dBXxx8Jd7I33lzcXqJmIPheKCcvVYsG1ZsbXytzo=;
 b=vDnkmcuN+1PF0Kw4Em9LPyhPUD5/J5zYqMq9Wu53D7soE4CxNvJaEMEe/RLCDz83am
 a5XrZJvJSL2Imp7zzXjZ4OuPjVsyFRev5IdhgdQ45uRm+hv/l53HBbfs0LOpG6FFdEqp
 K18y2CCod15Y0uIaaVEGe2vGbuWsunzivGIZTEtZPtb845wmZlV5n578c7Z1Ej5/yFwJ
 VSD9vFpb/afUYIlYpB7SmINqiW4KeDfoMq5Dw4RydFkoBHEXYRh0qaCwS8irANJvJOoY
 LX7di4n1zeOiE43dJfS3gYmtgBaKOTvagGvDqUx/qI6795EM/w0iFUVnClLDHQF2kmvB
 YNFA==
X-Forwarded-Encrypted: i=1;
 AL+hErEsDYOZ26jg0oPRbVwR6h24Op88uyxZ2FqFy5C+1YCgttQEo5Hx8YtCljuVY5Xq5OBfOQlO+K3DFTw56Vthkr6a@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8EcbuXlSrM7Jr6nyuYFRJRSJH6WWJl+k8jj2o+K3MmjORYJo2F
 dHLjrhvcXhqN13+HFjzcnkrq/+7B3Is4vnM/7owDghfG/agoPMO/ZvYmblSQcumpb4yT49jmUZJ
 hazMlxBCu/WpK8jZd8EwUW1lwtmEieg==
X-Received: from ejblz5.prod.google.com ([2002:a17:906:fb05:b0:c50:acd2:1dde])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:60c9:b0:c51:c6e1:3cf4 with SMTP id
 a640c23a62f3a-c5261ecb436mr676115666b.6.1796652796319; 
 Mon, 07 Dec 2026 06:13:16 -0800 (PST)
Date: Mon,  7 Dec 2026 14:12:54 +0000
In-Reply-To: <20261207141258.4085122-1-jprusakowski@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207141258.4085122-1-jprusakowski@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207141258.4085122-2-jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Spam-Score: -7.6 (-------)
X-Headers-End: 1xaZT1-000000001zL-1LIf
Subject: [f2fs-dev] [PATCH 1/5] f2fs: compress: avoid sleeping in atomic
 context in f2fs_decompress_cluster()
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Jan Prusakowski via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Jan Prusakowski <jprusakowski@google.com>
Cc: Daeho Jeong <daehojeong@google.com>, Eric Biggers <ebiggers@google.com>,
 linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

f2fs_decompress_cluster() can be invoked directly from bio completion
(softirq/IRQ context) when in_task is false. Passing GFP_NOFS to
fserror_report_file_metadata() in that context can sleep and trigger a
scheduling-while-atomic bug.

Use GFP_NOWAIT when !in_task, matching f2fs_sanity_check_node_footer().

Fixes: ccc6436abb84 ("f2fs: support to report fserror")
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/compress.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/compress.c b/fs/f2fs/compress.c
index d0e989254ffe..ecaabc19a98c 100644
--- a/fs/f2fs/compress.c
+++ b/fs/f2fs/compress.c
@@ -792,7 +792,8 @@ void f2fs_decompress_cluster(struct decompress_io_ctx *dic, bool in_task)
 
 		/* Avoid f2fs_commit_super in irq context */
 		f2fs_handle_error(sbi, ERROR_FAIL_DECOMPRESSION);
-		fserror_report_file_metadata(dic->inode, ret, GFP_NOFS);
+		fserror_report_file_metadata(dic->inode, ret,
+					     in_task ? GFP_NOFS : GFP_NOWAIT);
 		goto out_release;
 	}
 
-- 
2.56.1.915.g69d5ec7298-goog



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
