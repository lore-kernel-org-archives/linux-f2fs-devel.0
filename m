Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3640A606A338
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SLJ0OS9A;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DQVuRUIu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lAT/27fD;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYovKIUr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eF8Zsaq/tU+B5Qy0S/LSWVnzOnHMeG7FvY/n2CquWtA=; b=SLJ0OS9Ars4K+JnBqxWVBdzyVY
	r9j0zxKq30ektLIVp8cAKsoReYvloVrWKZtRtD3YXKyrcoaStPl6Svy0RqWicjS48HC9nSGxPPcTm
	2WxmK5I/3wq47Len0HHANiS9KtfJdyQ5Tap92GysA4OGeNAs/79uiHNX+0O3EJVtZCj8=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xXzAr-000000000Iw-4047;
	Mon, 30 Nov 2026 11:03:57 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <asj@kernel.org>) id 1xXzAp-000000000Ij-3oKP
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:03:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:MIME-Version
 :References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=M4QNzhTJJuKRJyPXq/p8t81gpfMmhKQRcmO8F6IRTgU=; b=DQVuRUIuruRlCU4YVHB9HV9vtH
 WoGCLcbjz6yls2Arv+OIojO4hGrlzvCbgg8zCr43s6E4EC7uYsNtghqGMn3R4mpR+3/1dyBWQKzOo
 Ebh4nnopDyHvWsVoYViW0OkCIPR1OxPHBQN80RRPhxcIxor9qKMxcgopQK8AOEwkNvi8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=M4QNzhTJJuKRJyPXq/p8t81gpfMmhKQRcmO8F6IRTgU=; b=lAT/27fDIdpKFVv1Lu1ft9AFId
 j0IvrJSbLtNQIVqVglhlhq0J/HXxVBA4FOURaJUKecI2Ue/egL07mXNH+d2jxpSkySMcUcomTOEf2
 B6YnL2hExXdv/2cC/MWt3Q+8VxoxM6FkYeIIU39pOZysxl+WlRTiaaZE7+FPNOIKK4Jg=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xXzAl-00000000313-2vHq
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:03:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 26DFF61156
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 11:03:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE6311F00897;
 Mon, 30 Nov 2026 11:03:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796036625;
 bh=M4QNzhTJJuKRJyPXq/p8t81gpfMmhKQRcmO8F6IRTgU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=eYovKIUrhlsXbF/OKvT8P2dAiSQVwoaWrBHjkCFhV8iI3u6pakEz0CAQ37STjl/S0
 3CBnBBDX2KaVgoj64oI6aIXoovTLF3G0fAj/PumWa+JKZa1LzauDR4Uz+ETrUajhPS
 RgHSAX8S3pq57FIQKb7FaGnXF0HWv26Mfr3bwNxCp0frD21sXBah2N+S7w/6p9vaCZ
 K8J+91Fvi8YHlfOBaeqFiuE4rJZU91QeZUOgF9UyAeYsVgmNt0YxehQNqatMayJEdP
 ITXxLQX3afLuDQxMcxCXb4FFMquDEw7h/Ov+wdaI1WoE3nqQstK+X1L2jC7kdlZEQ9
 ODzfLU2NWGEow==
To: fstests@vger.kernel.org
Date: Mon, 30 Nov 2026 19:03:05 +0800
Message-ID: <20261130-f_fsid-v2-3-c11fd1a5eaeb@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
References: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xXzAl-00000000313-2vHq
Subject: [f2fs-dev] [PATCH v2 03/20] fstests: add _clone_mount_options()
 helper
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Anand Jain via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Anand Jain <asj@kernel.org>
Cc: linux-xfs@vger.kernel.org, linux-ext4@vger.kernel.org, zlang@kernel.org,
 linux-btrfs@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adds _clone_mount_options() helper function to handle filesystem-specific
requirements for mounting cloned devices. Abstract the need for -o nouuid
on XFS.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Reviewed-by: "Darrick J. Wong" <djwong@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/common/rc b/common/rc
index 02d9a3562c3d..83a371fd7f48 100644
--- a/common/rc
+++ b/common/rc
@@ -428,6 +428,19 @@ _scratch_mount_options()
 					$SCRATCH_DEV $SCRATCH_MNT
 }
 
+# Return filesystem-specific mount options required for mounting clone/snapshot
+# devices.
+_clone_mount_options()
+{
+	case "$FSTYP" in
+	xfs)
+		# Allow mounting a duplicate filesystem on the same host
+		echo "-o nouuid"
+		;;
+	*)
+	esac
+}
+
 _supports_filetype()
 {
 	local dir=$1

-- 
2.43.0


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
