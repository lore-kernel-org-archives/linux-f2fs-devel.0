Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E018606A684
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dCHqxnGY;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=KOpVV1Fq;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NhMQsfuV;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IYde8LqO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M5nlOlnxh3yRHqlXxpRxG2wUgu+BYBNDKYIJvEzSe5Y=; b=dCHqxnGYaxyJUoBFybAN7OtyMK
	cgvcathrJDjP/blPAsrS2CMpGiRJkyRbcF1lbzeFVmGQpjqjeFTMaLnQllh8yIrhaROup7HHzpUfS
	iQGKCsoyJV4bv7yHFPPPOi8iyaHHXE15zLJXoSB6GRMNt/q8aUSY3y6TxYn5zBVnCm3g=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xj5bU-0000000043g-2fZC;
	Thu, 31 Dec 2026 02:09:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xj5bS-0000000043X-3MoB
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 02:09:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6KP0xz8oJJ0COmIHkIxLSxekG9yg5qndIq4sxPeUj/s=; b=KOpVV1FqUJtZNoiTvIc0v2HhJf
 uTqaiebXnWeNm6RBkPQxtw32/4j8jxFgdL+atrl92B+YplyEh99NCcK3s+K54IEEejNq4uRCTaiMz
 1Mqo5Vvqy7K4O5hgXOQqTNlfFVRafd9BG/skJ0JfzWGYM2sFdvdWogK6Y8MJiGpOkdwI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6KP0xz8oJJ0COmIHkIxLSxekG9yg5qndIq4sxPeUj/s=; b=NhMQsfuV5poYKL8Dwa8YPHuQ6I
 55dYC8peqRsrYPZHUxNX6EPCyB+rzrAxKWVP+yHCB0DEnqc2T33csI7L2zru/YMylizU9g+3ZwWGZ
 1h5Upd6fvzwPfOQ1+K5xExlkz3GE8GD9aVVovWiAbmHQu6bUrpk7rq7C76e4LAVexNLE=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xj5bS-000000007XL-0Cwq
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 02:09:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BC35242A8D;
 Thu, 31 Dec 2026 02:09:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00A8F1F000DA;
 Thu, 31 Dec 2026 02:09:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798682952;
 bh=6KP0xz8oJJ0COmIHkIxLSxekG9yg5qndIq4sxPeUj/s=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=IYde8LqOn++uygGstLbERE6DK+MkD46qT88hzHtR6+YZsxtrRBuRL48egTr3FPiGw
 K+NA48VVz7519M5C+nC6OmWcoFadB/KmY0DOz6WAUWN3NbFCcFXmWh/qpfsp/WddMt
 wZJWSykXy79ItnXV1Dzu8abQjdYE5aOXBxk8qLSRVHmEwQxmfwt/0btAPPYhbuOI0W
 5pBJDWmfyJzggChQK71hzQg4I/wiIgvFYHurRO/+GUGMfnjoJ/jDCJCo50vm3159al
 IGAWwQV/+Q0DfXl9WVWy6VTYDbNoNbPagBAgVbhDsENGEKkQcdY+ycGDfTKNaKVzT1
 TAlI+Q5MzagJw==
To: linux-fscrypt@vger.kernel.org,
	Eric Biggers <ebiggers@kernel.org>
Date: Thu, 31 Dec 2026 02:09:04 +0000
Message-ID: <20261231020902.1116488-5-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261231020902.1116488-4-chao@kernel.org>
References: <20261231020902.1116488-4-chao@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xj5bS-000000007XL-0Cwq
Subject: [f2fs-dev] [PATCH v3 1/2] ceph: return -EPERM on inconsistent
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
 linux-f2fs-devel@lists.sourceforge.net, Xiubo Li <xiubo.li@clyso.com>,
 linux-mtd@lists.infradead.org, Jaegeuk Kim <jaegeuk@kernel.org>,
 ceph-devel@vger.kernel.org, linux-ext4@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
---
v3:
- Rebase onto fscrypt/for-current.
v2:
- Add Reviewed-by and Tested-by tags from Xiubo Li.

 fs/ceph/file.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 4a19a00be96f..4e3a5eeb46cb 100644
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
