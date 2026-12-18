Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F5B0606A32D
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TW0esE89;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=WrKm2HKd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fksQ7PzS;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSRZdDwg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cY/tyxLfqAIbsvpV19mtKpObKD6dx/YUEP4hDzNPYL4=; b=TW0esE89yuP8Gv9lV2o88bHpGO
	7E7sLxFlfU+pvyWrQAIbWX/qZ/UxcH4R3iPZMC2Cpuq7JSjHxRgPUm+TaU9DZxpOHq41wrOCTCScm
	N7pMN8ZUYU+7hAz3S7Km7v1CKX491IMmuUgpDBNf8DkIKZa+cDWVPyuZyevDCEt8QqiM=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xeWif-000000003HA-0Tue;
	Fri, 18 Dec 2026 12:05:53 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xeWic-000000003H1-3c5D
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 12:05:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vrb9l9DbJbWWqALoy3DH8jCPiIL+q+Qokmo3k4TiV3w=; b=WrKm2HKduSWjeVm6muL1hXmivD
 5UlCxNFBg38o1uuyLKoWDogOWLKP2xbjwtKtamM2wVIyAsU7NsH5+JX16aoWbdEKENnqsBTzeJZyV
 ZuYK1THQdzi9IRNcL7Dc3RcZ9zeOGtMXSe4+U/Nn54R4LKah+E51StFW6oeaSm2OIKyM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vrb9l9DbJbWWqALoy3DH8jCPiIL+q+Qokmo3k4TiV3w=; b=fksQ7PzSlTX0AQ8p/GS+wtaCnL
 hV/ui5Pcdzs7xQymTNNTlgVp9inY6U2JpzBqptlgg1hNDxQCN9j+V0pK3/g3W2h1Y3S+zQogUfMwK
 J/3w6SGtC9EyJUBvQMzLTlS7qrsCtyBw3dAh0Pzq/PZsWOpZgrQJig0SAKwkQojjvkDM=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xeWib-000000004zO-1JNN
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 12:05:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EFFE54038A;
 Fri, 18 Dec 2026 12:05:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DF0F1F000D9;
 Fri, 18 Dec 2026 12:05:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797595543;
 bh=vrb9l9DbJbWWqALoy3DH8jCPiIL+q+Qokmo3k4TiV3w=;
 h=From:To:Cc:Subject:Date;
 b=CSRZdDwg2q7Rsw+2EjkNtEeUIglQFcRrXeayawOucqq782//zNUjyhrT8ZpFFqFpj
 1k1GPkQORqSNysvL7CjQg2fkvk0snJrWbtNH4wt3lQIUG0dKMRc2V91iR4IOz71Wmb
 JbuTumzsQBqQxbWOVhLYqteaTYfyTN8hRL0/gFnaRy4xRIqPw8rYApSaWJj2ERM+Yz
 e3BWCEY4HE6yWLVvWhBuQceP3M+EOkIppdGUQ0xWN9PHXX8hdlIMr5BEaMxPZt6ZGL
 NrMkPExXTLgiTKyE5qvZ0qQQKaGF66JpVwHwiwp1fyo9vL1ShV0/f8WVx1YoiJEi6M
 TErcjky2B0fIw==
To: linux-fscrypt@vger.kernel.org,
	Eric Biggers <ebiggers@kernel.org>
Date: Fri, 18 Dec 2026 12:05:34 +0000
Message-ID: <20261218120533.2866891-3-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xeWib-000000004zO-1JNN
Subject: [f2fs-dev] [PATCH 1/2] ceph: return -EPERM on inconsistent
 encryption context in ceph_atomic_open()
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
 linux-f2fs-devel@lists.sourceforge.net, linux-mtd@lists.infradead.org,
 Jaegeuk Kim <jaegeuk@kernel.org>, ceph-devel@vger.kernel.org,
 linux-ext4@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

In ceph_atomic_open(), when fscrypt_has_permitted_context() fails, err is
still 0, so jumping to out_req returns 0 without calling finish_open() or
finish_no_open().  This triggers the VFS warning
"->atomic_open() left file->f_path.dentry unset!" and returns -EIO instead
of -EPERM.

Set err = -EPERM before jumping to out_req.

Cc: stable@vger.kernel.org
Fixes: 94af0470924c ("ceph: add some fscrypt guardrails")
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/ceph/file.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index bbb986781891..49b6e66d2577 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -992,6 +992,7 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 			pr_warn_client(cl,
 				"Inconsistent encryption context (parent %llx:%llx child %llx:%llx)\n",
 				ceph_vinop(dir), ceph_vinop(d_inode(dentry)));
+			err = -EPERM;
 			goto out_req;
 		}
 
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
