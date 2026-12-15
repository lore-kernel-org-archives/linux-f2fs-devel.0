Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF4C2606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=gOKv+r0L;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=e2GhU+GZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=SONYJwAj;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYu/ibOG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QIRkeCrx4cI8iUSS9WRCw8DTim4OAWZC2C9EDAjd7Fw=; b=gOKv+r0LhDzAE6MWZTGVWTg/TZ
	n4zxc2cJXNdlhD0JGjtRFFrUPrRsHkEx1raE7MHr0wG6spF/3G4fWRSonSOegyFmIqZAnEXXB4r2l
	EfiiL+h2aoKdL95OT5FAz4qOPjGhRfyW+ONlaFRka47n0a9RVRY7VC3Yygmy+KtAby0A=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdK0x-000000000pS-1ibF;
	Tue, 15 Dec 2026 04:19:47 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <jaegeuk@kernel.org>) id 1xdK0v-000000000pJ-2roE
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 04:19:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6y2szWs6NvgzwNRv5glSLdgO1UuBahcgV8mVAefAh8I=; b=e2GhU+GZrZdtIItLHs7Zo1GCDp
 D1De049oICfFXz+gJAab9KfbEkUAT7P2lo6RzOo3bNJ0BXuIryuUHZIc/bJlqKbAEJLZ1fhrTLPVq
 fZPpg0n9dccVfGxKQks+VzkOV3UeMm/PECTKpWx++P+PFcCTdaiuLudeM6ZD09YiPdgs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6y2szWs6NvgzwNRv5glSLdgO1UuBahcgV8mVAefAh8I=; b=SONYJwAjliqpQZ3MzxdU/4BDAL
 pvBUIEVIvAGKvmZp1X4dxvWfcYCtTQ+/HSpxFpbViMcoiAjTNf2xfE9C+CimOFFnOjhvKxj46lzO2
 0BdPRqAR0uGrnXsCLrz6R3WZOGpfx4uw5xnvp2t5ytWXQ7um8d6LF6TsAXPviYHdGPrw=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdK0v-000000001VL-0xVg
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 04:19:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8A4D0601CA
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 04:19:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28FB41F00936;
 Tue, 15 Dec 2026 04:19:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797308379;
 bh=6y2szWs6NvgzwNRv5glSLdgO1UuBahcgV8mVAefAh8I=;
 h=From:To:Cc:Subject:Date;
 b=FYu/ibOGP+1CMb15x7UZW/MsND5WmUf64JuDWMwQTwmegMjffn7WGZEioynsRzEPz
 onoBfnoVtxdUoNuLLlXgmALjSkuFx1E27dZY1kkY1Tm/gNF/vTP6Cjj0T/pIgssOZZ
 BUCFJSrKO973RKFdwGEA28i3AqOe4nposdWmGpJ+8yHqhmvSKB3T3/BvUMdOKuhBiG
 BHVeP84pfv1O9Tdcr6lgM29GmuifPTPZ3nWBLhSzOwD3VF0FbWNQQc0uwzg0lv0aRB
 3aiwU+vd4rlBqduf4qW9SvhG4ZB6UWUCvB9IUtzveaqgaj0AkD0jO+Na1IwNkBx3pD
 UC3aXfv9EJwXw==
To: linux-kernel@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net
Date: Tue, 15 Dec 2026 04:19:35 +0000
Message-ID: <20261215041936.1504826-1-jaegeuk@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdK0v-000000001VL-0xVg
Subject: [f2fs-dev] [PATCH 1/2] f2fs: fix swapped arguments in
 __get_secs_required()
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Jaegeuk Kim via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Jaegeuk Kim <jaegeuk@kernel.org>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

get_additional_blocks_required() takes (sbi, total_node_blocks,
total_data_blocks, total_dent_blocks, separate_dent), but
__get_secs_required() passed &total_dent_blocks and &total_data_blocks
in reverse order.

When active_logs != 4 (including the default active_logs=6),
separate_dent is false, so min_free_dent_blocks stays initialized to
CAP_BLKS_PER_SEC(sbi) and is subtracted from the caller's
total_data_blocks instead of total_dent_blocks, underestimating the
required free sections by up to one full section. When active_logs == 4,
the remaining space in the dentry and data current segments is applied
to the wrong block totals.

Pass &total_data_blocks before &total_dent_blocks to match the callee
signature.

This patch and changelog were drafted with AI coding assistant help
(Jetski) from bug investigation and verified by compiling fs/f2fs with
W=1 and booting an arm64 16KB-page kernel in QEMU.

Fixes: 4a210a5be279 ("f2fs: improve check for enough free sections")
Signed-off-by: Jaegeuk Kim <jaegeuk@kernel.org>
---
 fs/f2fs/segment.h | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/segment.h b/fs/f2fs/segment.h
index 22e590ac668c..47335a47d9ba 100644
--- a/fs/f2fs/segment.h
+++ b/fs/f2fs/segment.h
@@ -687,8 +687,9 @@ static inline int __get_secs_required(struct f2fs_sb_info *sbi)
 		separate_dent = false;
 	}
 
-	get_additional_blocks_required(sbi, &total_node_blocks, &total_dent_blocks,
-			&total_data_blocks, separate_dent);
+	get_additional_blocks_required(sbi, &total_node_blocks,
+				       &total_data_blocks, &total_dent_blocks,
+				       separate_dent);
 
 	return DIV_ROUND_UP(total_node_blocks, CAP_BLKS_PER_SEC(sbi)) +
 			DIV_ROUND_UP(total_dent_blocks, CAP_BLKS_PER_SEC(sbi)) +
-- 
2.56.1.987.g2ec0ab4260-goog



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
