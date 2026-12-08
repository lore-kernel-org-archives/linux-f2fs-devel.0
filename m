Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1FB3606A33C
	for <linux-f2fs-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=XmibXKQW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fXAp0JNM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=hxFfnwoV;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nejJ6h8g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SIVaLbRsiGsrfNm3B7c++gQuR8qG6knS8dPaHDw6xoc=; b=XmibXKQWqShAh+YiaDZ4rm87U5
	po1iVveGhZbIf+It84lDRUcKZZCc/Z3KD8xCvmFsVJQHe2KRogHW9TzTWPqU9+WJhokgPpNljTrET
	GL1KgR5DS4dpoOvGosApvWsKAr6k2SZEHJYc/1teJCF3DPpoW/WBcN78zNWB3D1N9HnY=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xar1t-000000007Br-1Z3v;
	Tue, 08 Dec 2026 08:58:33 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xar1q-0000000079j-0olK
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 08:58:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=66Vejo86ck39J7ve9uXdcKoorSAwHwLxvuCNV+kllKk=; b=fXAp0JNMefUqlD5CBLrXPcf0aO
 HB9GH4rQtKqPsIV3Gy3i1t/6ffklyPJyOJMfE10gJFbXCXywmeRtBPks9GcLa1uWklLa9ERByu6UF
 g378KTalkekuSBdDdpGpMdryo5OwtKFCWUOouVzTmxy6NrFPo/s+ItLZdLR8NutEb7ZI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=66Vejo86ck39J7ve9uXdcKoorSAwHwLxvuCNV+kllKk=; b=hxFfnwoV3q4fY5bxPq6zVJ+xZO
 H4ko+if3dJcJeydKtSvkPPiXyrlmH4sEQCzZEkjFTpcJccp3xHluOksRSGM48DUvVKvz8s9KfH7y2
 i0EOYFMTugzD0Rmxwvg1pRvrLP3s6YeMSnV1rFxvCn4rs6kb9J8bbGRR2Mc7yNi6So/o=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xar1n-0000000051X-1hKm
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 08:58:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C249A61918
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Tue,  8 Dec 2026 08:58:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9532A1F00A11;
 Tue,  8 Dec 2026 08:58:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796720301;
 bh=66Vejo86ck39J7ve9uXdcKoorSAwHwLxvuCNV+kllKk=;
 h=From:To:Cc:Subject:Date;
 b=nejJ6h8goZoHVAN6V0K0BYIayQSXd5nfNkiJbtLJCQBKX/E3OhloyCwJVOTxa1uLw
 0eQQTwWZadVMss5dhGaGEuUKeqYdexnRoGgjlULN2FVTfeg1JUtdYOInAR0J0BdnkH
 HViXpknZNKzTmRjtFls2ab0f2mrXDM3amUNQwkXe46h7qFQe6iZUeN7SUu9j4D5HTp
 i82xXHfsQgB75UlqSAYN4YMsgekZ2ZL80NY4aeIc+p3eVSPtVD2rOxPWZDXTSQsq/9
 Ddn1FPf8K8FDr8E40SPiExfynjH0p96SuhQ2Ym/Jy0OZoVKYKlAakBYgvWt7yqlBY9
 +maGjkSlavbRA==
To: jaegeuk@kernel.org
Date: Tue,  8 Dec 2026 08:58:15 +0000
Message-ID: <20261208085814.1779213-7-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xar1n-0000000051X-1hKm
Subject: [f2fs-dev] [PATCH v2 1/6] f2fs: fix to clear SBI_IS_CLOSE in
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
v2:
- no changes.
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
