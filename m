Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F5E606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:55:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZAubU7xM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FJLpSMvZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VYT1B+3s;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isxZ6MCZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Message-Id:
	MIME-Version:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b4gYgmT7sb3snD2QgorZ2p6lxAobUHl5PF3eGABsthU=; b=ZAubU7xMDIHiDPzPNSE8Hk4aXM
	wofVtXZYwPkdONjvSkiXHyAINNGFMKtB46lkK7wCaoT0mTg7fo0heqkFhIKcsjCbgZgT8GmlWTpGs
	y2h25puPdE3S0wctin5JekohBnI97I7CTyffxZp3tke5VHJqjP06Gt1G/XXTIhrZicT8=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiC8T-000000000Pq-2YfY;
	Mon, 28 Dec 2026 14:55:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <asj@kernel.org>) id 1xiC8L-000000000N4-15p3
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 14:55:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Message-Id:
 Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GTlia1+rGkxRYhsPOsHu+GNNd82WW5Z4pWA9HFiTdSk=; b=FJLpSMvZYPRz6TE2oBUXEQ4zvt
 ImKgUHJq7RhELK+rdwIL2Ck97jzcQuyeCPYCuQVVKuxqYRgvHBC65In8HmYqsJqKh6aAcnirHwaQy
 BhVCWYaGcA6fsc7xbznbFEzNdvdswgsPNCdGMKOxohbz6LUd88TZznyBZ+VtBK+c2SA4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
 Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GTlia1+rGkxRYhsPOsHu+GNNd82WW5Z4pWA9HFiTdSk=; b=VYT1B+3sl7gIHt5LjMTSHVIEnm
 tvsG3UgWGpRRIQX2Qe7OXsbiHq5Nav0IcLIXCytaZ7fjqn07LZJeilN7/+voLWuXK2AU3FdUb/gKs
 5XQv8oB4MxmzECtDqzVyCzXbUoIiKUBqNCkrcOl7+vhDUa+3mUsWLH/6VAMBg+JW0qmM=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiC8J-000000003ic-3wIK
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 14:55:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6241A6133E
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 14:55:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9D2E1F00AEC;
 Mon, 28 Dec 2026 14:55:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798469726;
 bh=GTlia1+rGkxRYhsPOsHu+GNNd82WW5Z4pWA9HFiTdSk=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=isxZ6MCZR7S6/+2VgkB5Agma95UT/mONIu6z4aUFbl8s0jiURy2poo8AA77LZNMzG
 JMP5DrtRb5V5wBMVk/yzi6y6GAMSDfnczbBz3XQ+bGEtj83gpREbGgg2fOnYzhVugS
 3B3nNHZ2nnROSSX25PqDbiK6FN7qa7WVoMYAAapJgZ6JojvSUmcbZxtGjHuKoUTvTO
 a/rDkjFsF0jd2bw3scIkzkTYs+ytUzjTLZ4HSXyFEspuk49n6ebJ5wzgbba3QxTOzj
 JQLSGOwZHVMWC87mw/WRwqGvi2FPKoZ8V8i3fiX4RDiHHKuY3T0lcjtpaJqg2z2CL+
 HNfeOsvJCWlAg==
Date: Mon, 28 Dec 2026 22:54:54 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261228-f_fsid-v4-18-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=449; i=asj@kernel.org;
 h=from:subject:message-id; bh=7kD3AQ94WvPbJj8zgKl694d77WxqpMobn6WJ05QliZs=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKqyWb+54svCqJ0vb1ZJYL3YBZ7kmzb7oqY1BS0WvF
 8t9lu3pKGVhEONikBVTZJn70Tj+Xc+MRqvzE2/AzGFlAhnCwMUpABNpjGZkmBdlwyOgxnPadEsz
 u/GeBS+UlE9LnzmiGj3lY9ispsX3bRkZPrm5vtZ5wr7zc4Vam0jCK49wJqVgqRustQVcbiJNi3L
 ZAA==
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiC8J-000000003ic-3wIK
Subject: [f2fs-dev] [PATCH v4 18/19] fstests:
 _create_loop_device_like_bdev() remove unused variable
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

Remove unused local dev.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc | 1 -
 1 file changed, 1 deletion(-)

diff --git a/common/rc b/common/rc
index 1c243e322228..942d3d63e9a2 100644
--- a/common/rc
+++ b/common/rc
@@ -4829,7 +4829,6 @@ _create_loop_device_like_bdev()
 {
 	local file=$1
 	local bdev=$2
-	local dev
 	local blksize
 
 	test -b "$bdev" || \

-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
