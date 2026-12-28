Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 617E9606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TSod3kut;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mRWO9+tE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=BYQcrCCX;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrHrQf4W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Message-Id:
	MIME-Version:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=f74Sq5O2HCqyOhZY9Ts94eGi8+fmH9EgzecrrHbmfWU=; b=TSod3kut8YkagFG4wuolIlnSYP
	Aulm7DWS97ssymkSWZ9RJQ/KiCYQxtHGPsyLikaJQzYVlhOEgzvdlnK0cs7SxRVXw1q2PGJ24IoQP
	cqZ1I7eVy08fL5om27xI5SCWc9ulCuNy8n4Y7Jqpy0ip+z12OsMI6H4qZpjKIy4zXCaM=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiC8c-000000005TO-0SOf;
	Mon, 28 Dec 2026 14:55:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <asj@kernel.org>) id 1xiC8L-000000005Nw-0J07
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 14:55:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Message-Id:
 Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dxamjOIr1iG4N7LVEsgGmXxeVfQbs8abxfAZnkzhBSM=; b=mRWO9+tE228uQeREkMQVWABdvk
 2t6GzSgBfwW0yFM9TEFuFQ3gDQTaK+Rw/FsctEB1PWlNTw8rCXCCbwXEGKCNnBcmVrKuALbfsqOaB
 z7/TKkMRMX3WbJbyxa5r3hJlzA8NPa/U8Ic3mKm4pDaxhQnhakWOjvP+EAuvx5h0geBg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
 Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dxamjOIr1iG4N7LVEsgGmXxeVfQbs8abxfAZnkzhBSM=; b=BYQcrCCXMwFaaodCRax9PtMCte
 46EKzBorQcxTUq52+tU8+JA2r/O7JbRahZz3AZhAdKTwp+eUleT8syxqKaAjFbbYktPUr9oS74667
 lNl8hBxmR7KgZ0Kq1QPsJPZBRcXvdqd/3YcJazgdi9Ksq2SxADSDRiAVgWSShUSnh97E=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiC8C-000000003i0-0TVp
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 14:55:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CCF3242275
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 14:55:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E06A1F000E7;
 Mon, 28 Dec 2026 14:55:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798469718;
 bh=dxamjOIr1iG4N7LVEsgGmXxeVfQbs8abxfAZnkzhBSM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=PrHrQf4W7apLsYHWU3JG61qzDTkxXP+Gwqphngu1bseEDH+I9xJAgJhkk/HZHXXjO
 Fg2sUIr0NrXQlWb8snk1jaa45pYO409L+RAw9KdJYSYCdbrofPElYpKdymNpKjApv0
 GDp/Y1cBgWIXQOivtQMoPNGUlzJYKaHXasCQ1h22KLE6CVZfOJPA19cXFhYiyAdtId
 gtdV1ZF0HGudPFcerbNzZIkdH6mKhIjPo02/M4JQfAfI2Zu0jGapH2sv30aF0+8lQq
 HhBhM/vHrsW7ZkdXLJM4mJzSqiakwLbyXkqQ+R/ZHqSWdfmFuA3s38mtp6o7zA0hg/
 jwunUDbt2eMXg==
Date: Mon, 28 Dec 2026 22:54:50 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261228-f_fsid-v4-14-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=909; i=asj@kernel.org;
 h=from:subject:message-id; bh=vTJQ2AQkCBzoGmS1g8cBPIPw+0+oA8ZL1M+lL7b27fg=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKiyeu21bVKRko5bR9YfVY1ZuRc/xWTb+F/+mZ595e
 Clp0cpVHaUsDGJcDLJiiixzPxrHv+uZ0Wh1fuINmDmsTCBDGLg4BWAiGcWMDEuaVqq0Gy5+kvqp
 3zrl3L3DDV2nTdO9TYyMBTXn2iXxljD8j24IqZ0jcfavVOPCqbpcmm37Pn5/OPlniVa6AncK9/Z
 prAA=
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xiC8C-000000003i0-0TVp
Subject: [f2fs-dev] [PATCH v4 14/19] fstests: add _change_metadata_uuid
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

_change_metadata_uuid changes the UUID of the golden filesystem before it
is cloned.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/common/rc b/common/rc
index d6ddd7464dab..1b69312ad969 100644
--- a/common/rc
+++ b/common/rc
@@ -1577,6 +1577,23 @@ _scratch_resvblks()
 	esac
 }
 
+# Change the metadata UUID of the given device to a newly generated one.
+# Args:
+#   $1: Block device path to modify.
+_change_metadata_uuid()
+{
+	local dev=$1
+
+	case $FSTYP in
+	xfs)
+		$XFS_ADMIN_PROG -U generate $dev >> $seqres.full
+		;;
+	btrfs)
+		$BTRFS_TUNE_PROG -m $dev
+		;;
+	esac
+}
+
 # Create a small loop image, run an optional tuning function ($2) on it,
 # clone it, and attach both to loop devices, returned in ($1).
 # Args:

-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
