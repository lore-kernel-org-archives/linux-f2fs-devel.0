Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB8C606A320
	for <linux-f2fs-devel@archiver.kernel.org>; Tue,  1 Dec 2026 11:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PHs9dfY7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=KxRtJ9yT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=aY0IDRym;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNM3UYe2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JIHVfq/1xAx3ir+GdXgj8TZT9hpxeXpgw4YdxPmGom0=; b=PHs9dfY70fdWqoswMcdmmxl0ph
	rzX9jz+ISowCtiheUQO47WMe/ZYb8VDA/hfht9wPwhfiX4rjEA+4UfVq/PN1UWgZbF0iBbsYkEqBX
	WQPJHAz8fwGEbYkTin0sUdod/15D2j7BTQW9wXuXnQ13CSqOxHIvxsz+1pN2LLvSw5UE=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xYLjc-000000001M3-0vjQ;
	Tue, 01 Dec 2026 11:09:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xYLjK-000000001Lb-0F74
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 11:09:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GsZcNskpnDbZCiB4qmfHi5+z8jh03+qeWxVx4mF3tVM=; b=KxRtJ9yTeEGd+y3bfi684B91y+
 UbJXUyClzsE96Svmc+pT+UNQoW4lItEACn8SKrAIbX4dV1XpLTA3UagjtqgYyDywF1clwW0rJWyMT
 nYSY5Abur0ExZSAFEyA1u1zOgBfGN2OhdPVUc6BBQROgR4RfyH4At3wSJNm0rIh+URuM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GsZcNskpnDbZCiB4qmfHi5+z8jh03+qeWxVx4mF3tVM=; b=aY0IDRym87dEGBQxQ2e55aLHsn
 NsKjmABsuictuT6UrZp3N95zzLIQTeUDR1heqf7PiHuufXEnivDCXlMSKCtVgfsYsIZ/8XI5f34Mu
 wOCk08+J5clqgA7q447h2kNmx9FMs/o5TmnGbFtJ7PEPSVVv9UB0CRd0t98eYp4UYZig=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYLjE-000000001Ja-3FdU
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 11:09:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 227A161EC4
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Tue,  1 Dec 2026 11:08:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED5E21F000C1;
 Tue,  1 Dec 2026 11:08:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796123330;
 bh=GsZcNskpnDbZCiB4qmfHi5+z8jh03+qeWxVx4mF3tVM=;
 h=From:To:Cc:Subject:Date;
 b=hNM3UYe2ak4nSGR71eWfx0KaV7GGhH80TBIch66Fbq1HMWxOXkjgNR1LY8VMgjiaA
 kGYIdcCLj43Ibunlc7CxSlyivRcGK0/rv1XKloxfORoXKOaB+ck3Gxhskvx1plGtJt
 guYYhpk48FmblXlbeCRY/X78JuB9DKm4G+LFkn8JRhHINdmIrYqTTobHlEOui6YEa5
 PO2wafWCK6cv8DptxMqhRByWvrUrpz9FOKVLepuKrnIU3yFA/wwxQU8ittxjMRdpCH
 Y6bupdZzuTAgZdMOyFhHlkliRDggryuR2r9YZww1R3HFrx+xisFp02zChD4XAMqNC3
 WO29mwtgTfubA==
To: jaegeuk@kernel.org
Date: Tue,  1 Dec 2026 11:08:43 +0000
Message-ID: <20261201110842.1825797-7-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYLjE-000000001Ja-3FdU
Subject: [f2fs-dev] [PATCH 1/6] f2fs: fix to clear SBI_IS_CLOSE in
 __f2fs_remount()
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Chao Yu via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Chao Yu <chao@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

If f2fs_sync_fs() failed during remount ro, we need to clear SBI_IS_CLOSE,
even filesystem has already shut down.

Cc: stable@vger.kernel.org
Fixes: dafb84f092a6 ("f2fs: fix to propagate error from f2fs_sync_fs()")
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/super.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index 659b646284b9..c1233800f7ba 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -3032,9 +3032,9 @@ static int __f2fs_remount(struct fs_context *fc, struct super_block *sb)
 		set_sbi_flag(sbi, SBI_IS_DIRTY);
 		set_sbi_flag(sbi, SBI_IS_CLOSE);
 		err = f2fs_sync_fs(sb, 1);
+		clear_sbi_flag(sbi, SBI_IS_CLOSE);
 		if (err)
 			goto restore_wb;
-		clear_sbi_flag(sbi, SBI_IS_CLOSE);
 	}
 
 	/*
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
