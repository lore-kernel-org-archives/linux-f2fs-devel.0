Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 967E2606A334
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 23:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Z2GzKCzL;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=cIKleJ+Q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=X1bSZZ2v;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Juxjt/nw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=W6m/ATICWKQTEKJr2pAKTKIdYSZbyKPgxLtC4W6Vxdo=; b=Z2GzKCzLFVbvYfRHdjf89lezqw
	wlAyqmqFWkg6EpSWcaaYXyysUk7xC2K8RvpIOYQhQrnOeI0dPCAyWPx4iioBWAEYOOByBSKqYuTx1
	YFn553yl7s1nwmy/Kt2iZFX9TI6Z7VnL4gnk/wOtR39IgUfM1O+O3OkjBQJjw1eO1RmQ=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaiVr-0000000054v-1QlV;
	Mon, 07 Dec 2026 23:52:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <dennylin0707@gmail.com>) id 1xaiVp-0000000054m-2hyJ
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 23:52:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=M6fq7p14U+tYgRDdS9W71/l4cxPwKXbIldK0rYG2pfM=; b=cIKleJ+QHfVL//5CacGUla0dKt
 AgRmTLOByTymERtG61KLbLTapovaXnaacmL1vkhvs8VaJ5buAkk24OoUo/hd0shN1tA+axPkZ4mJL
 RpFN4yTKVbRpyiHCYsWPPOQ5I4uyjOr4z1Ng6o5ee18Vh6rV1hH3eFTFXssQx9BrrY3Y=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=M6fq7p14U+tYgRDdS9W71/l4cxPwKXbIldK0rYG2pfM=; b=X1bSZZ2v+s8KwXWXFmGUrsPrRh
 2eAPNSixkXxQyEfaRZoTb8bS64636frZ9sSFghrw1r9FkR8A/VY4lAp9wIuZlgxbrLB+r32LRpA49
 W/V8HhhxJcTRZIV70G1YBeTA/xndnbz6GBEdSSCHKAwkhn0qWbpYUpfBRFl2SDWEyAkk=;
Received: from mail-dl1-f68.google.com ([74.125.82.68])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaiVl-000000001a7-1rRN
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 23:52:53 +0000
Received: by mail-dl1-f68.google.com with SMTP id
 a92af1059eb24-18818daa3e7so231556c88.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 15:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796687564; x=1797292364; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=M6fq7p14U+tYgRDdS9W71/l4cxPwKXbIldK0rYG2pfM=;
 b=Juxjt/nwYdD0bm8ZvLLfu0Q7OcUemwV42j7nALzjkFKn56Q8+O01JmE0kY6aYxBeBa
 yysNfkoNku82kEokE6wGKuXRp/jVxyy/GFG3jpEL6KnBq8PoGyRK98WTG7MzW0CC+8xS
 yXTcxas19mjY7jBYfblRHxQ6g50x7tjr/wmEFPwMdxwf8V03g+6e1b7we3ZiLLQZF4gO
 qvlASmLe2qDn6WuzskrpBMJouV/8amRFhWYJ7KaZf/qsib3tXc93LhxTidHegf+GGj1P
 O7cn3lMTdQ0E0HVoivL3gz0xwZ36tn3UVCefhBkMxpP9xl/6p8evuwomo7McSmAsCd3N
 RcsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796687564; x=1797292364;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=M6fq7p14U+tYgRDdS9W71/l4cxPwKXbIldK0rYG2pfM=;
 b=v5A2ioQqGscKXR/l+R1H2HhokwSHtUOPdqhmnj++n8lsX+9tEK06viNRsC+Vzn4iMN
 nuWhFlW/CEqaWYjHCZQA+YmfmSjRRo0PdG1vs9psSyoiBQ76aKotVEK9YdMPOhPn2U5Z
 f2sB1qk/wIxhjFljPrZdFCyYW6/fv5c+gCyRDvjnEFpFWi/o4ROE275wLdo6u4q5Fo7z
 0c+JkY/PRxJ2VzW/Vycuah+1qIJfeyBbwVsiABs/BfJsEKk98ILMsALI9MIOZ13/rkav
 LyvJROy8aByy489CjAsPJ1qmI42yPpt62f+py2i3Ej0XDApLt3MZsXs6Bd63jjj23BHC
 g4wA==
X-Forwarded-Encrypted: i=1;
 AL+hErGkLUAMal01kZSl916VDBX+DO+F4Ck7AQxXPyLVZhCNxSVKQTqNsxWPVyLuKRODVhVPSLdR7o93iQpExYzlHjc8@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8nxEzWnVR0ok/inJkwWy4AvCYzyXOwSKGHgpK7nWEPNZMJzAiI
 uXlxVkaXYNUSvXERC1vMG8s9ryKCXJHHzgw0bgGNQqODMjf1CFVlR5U+
X-Gm-Gg: AZFdTZeyAx+XhPUw5ZPMxoS0PRFHMAY5YCTK3tl96I9LzXZrCsy1TW2DE3O0NCss4/M
 /6a6I+kr529/3M80YBnMPj5iwWgk2PG4cht9AwhCeaNhXPUNFIMkoIlWk/G0ribR485f63jh1Uu
 WossrtDbKsnCWBQHxDdyMB9oeofzDkzzpoUIi4UKgHBKNojBILdsamY6oK8z7S9GguGNvJiIYRb
 U0ZRGxAJuW4uZGEND3MJnYp4Qp14P3ZKvL2fxjd+rbeld9JoMLwEzfsPTIaSa+jrNLbfTtSdgFG
 TSaITm28K819c3P2iOOz4hEozJaeTio7MKqBifMpfGP0EHHNRvZt7a1uTi6tk6Z5cJr9qjucaGe
 3SlmVAAzkTvENUFG+WMsmd6m9vqR3XhrOcP6vJS3lHFO+af6otiruJPcVtBxpO/fufEawKzOLZ0
 rKUraZQ/kH5s9rYa5Z074XcLReqVwzXX0l8SYwvNTru6zELwWG8BvSTB3Bhw552yrXSR5hV8Z6U
 U+UDhV7QF5rIFt2dzRNgA7gDHmcHu2LxNUWClkOzbyjsyDPCFUAbu4ezo4B0Q1IbPviIGiaCbyr
 k65/hDOU4CjEjtr8P5Z3QGIAGtDnKm43J3HfbBFUFggNUeWfP5bdDBgpLzwDbb/9n3kbr18dBK1
 rLGkqEpFvJmeE4Jo6A0eQKWM2ahXsH4fzYLOQYfI5
X-Received: by 2002:a05:701b:4306:10b0:1b5:337a:6456 with SMTP id
 a92af1059eb24-1b5f37e0c5amr838145c88.5.1796687563825; 
 Mon, 07 Dec 2026 15:52:43 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d63d04e7sm39328319c88.1.2026.12.07.15.52.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 15:52:43 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Date: Mon,  7 Dec 2026 23:52:32 +0000
Message-ID: <20261207235233.26615-3-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207235233.26615-1-dennylin0707@gmail.com>
References: <20261207235233.26615-1-dennylin0707@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.1 (+)
X-Headers-End: 1xaiVl-000000001a7-1rRN
Subject: [f2fs-dev] [PATCH v3 2/3] f2fs: require write permission for
 F2FS_IOC_RELEASE_COMPRESS_BLOCKS
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: linux-kernel@vger.kernel.org, dennylin0707@gmail.com, daehojeong@google.com,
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

F2FS_IOC_RELEASE_COMPRESS_BLOCKS does not check who the caller is, so
any user who can open a compressed file, even read-only, can release
its compressed blocks. After that, writes to the file fail with -EPERM
until the blocks are reserved again or the file is truncated to zero.

Require write permission on the inode. inode_permission() does not
depend on how the file was opened, so a caller with write permission
can still release the blocks through a read-only file descriptor, as
f2fs_io and Android do.

Fixes: ef8d563f184e ("f2fs: introduce F2FS_IOC_RELEASE_COMPRESS_BLOCKS")
Suggested-by: Chao Yu <chao@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/f2fs/file.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index cfd24a5fa271..93f892b11915 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -4238,6 +4238,9 @@ static int f2fs_release_compress_blocks(struct file *filp, unsigned long arg)
 	if (f2fs_readonly(sbi->sb))
 		return -EROFS;
 
+	if (inode_permission(file_mnt_idmap(filp), inode, MAY_WRITE))
+		return -EACCES;
+
 	ret = mnt_want_write_file(filp);
 	if (ret)
 		return ret;
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
