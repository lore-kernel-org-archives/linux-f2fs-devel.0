Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E0B2606A33F
	for <linux-f2fs-devel@archiver.kernel.org>; Sun, 13 Dec 2026 17:51:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=eBnxMsPh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=bS2nAXHs;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=GTU0PlQ2;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kFcpmMup
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Message-Id:
	MIME-Version:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ThnHYdhnrMNV6cCFnR7AKwIyU9AZz3Abdhq1ooS0xv0=; b=eBnxMsPhxtwJxf/ZgglRCJZjfR
	iYJ2g3LfxBpH0I/ubZGeM74ymG40BPzc5BgUpXXpfdOq6bUc9OVJROnm8w4a0//eYr08wXjB/l5da
	fxEPPjCptCukxlsXhEG6qW2fTas22m6rrfGCigozVSeM0KODIZHKJ4bi2XOjgvdtaIj8=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcnj8-000000003k5-1YeU;
	Sun, 13 Dec 2026 17:51:14 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <asj@kernel.org>) id 1xcnj6-000000003jq-35Vy
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 17:51:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Message-Id:
 Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/LDhiLd38xsZJ7uJorV0dZuUslkQYaTgUOfYs6UMpl0=; b=bS2nAXHsVKsOtdTH80dE+aLnf5
 36Bf5koH4/FS/7/erxVzbhIIT0TcdfP5abyERt0RhNn8ugsNTHVHhQk3eQpl1d+J57pRJz7gpFu09
 ejFdhM3ZHld0D3DhPAlfO8qQltd7nxufMirLWqpkJaLZg5ZA8rR9ad8+ITprPezVNicg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
 Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/LDhiLd38xsZJ7uJorV0dZuUslkQYaTgUOfYs6UMpl0=; b=GTU0PlQ2g4iNylfEkRLrlTUIp0
 DDrDqcP5Sc9l/juohMwhO1YUIqKDF8CQ4mqKgspqSaA17v2ePWCDJVWIpK9tv67XaL7U8wSdDHVmU
 jgUyR3B6HGea4680a76//+PvLQT+tLAcspUN4aOECGpKwguvuG1dGH5agJrasEDy1Cbs=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcnj6-000000000MN-13JP
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 17:51:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E739E4188C
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sun, 13 Dec 2026 17:51:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF1CA1F01570;
 Sun, 13 Dec 2026 17:51:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797184266;
 bh=/LDhiLd38xsZJ7uJorV0dZuUslkQYaTgUOfYs6UMpl0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=kFcpmMupjLmtqaRBVQTKiGbXjMzwJm2x50yzsvRqiaiZ9YFK5ZFyHVfejWMp4QjOw
 RXQNkQHQcXSzv8plF1eECAesY6CFLS3qALKCDW6umikWJ+xgvfSsrMAGAVp6W0pogF
 ECJihuQSfiqH2hNangoY0jKh1q8+NW44TytajBMjbYLodCDoeWosH9LTq/7h7ga8/f
 I/eJ5n1hM2uINsKs+k7TtxK5HgDSKPZfPTMc4DHnXbh653Fzc6Q9rCKlsDsE5yCkB1
 77Wz3Adc6j6zI64/JoDUrRs4BDgKVOjzLos1fE7HGxynEtqlgXPpeclzlV22wqllos
 M8VJJnlG14n4A==
Date: Sun, 13 Dec 2026 23:20:14 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261213-f_fsid-v3-11-528f214bf54b@kernel.org>
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
In-Reply-To: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
To: fstests@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2030; i=asj@kernel.org;
 h=from:subject:message-id; bh=Qq2ePhu+kSUlv9YFHldZTWLeCulqNpgOhbqa53l3F98=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLLlbr1cH2L96rCHdcLdBUdCPY+2lG/2YbU5Uxf39Plj0
 0svSxdWd5SyMIhxMciKKbLM/Wgc/65nRqPV+Yk3YOawMoEMYeDiFICJTLvN8L/SRLX5jOxB67Xe
 33W9pVnDZkyXV+/c1eiZGbG6cs9GvyKG/wE9O9/4Su3RjAicqn1tQv4ZEyPhskOn/RSf3lSTDcr
 i5wAA
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xcnj6-000000000MN-13JP
Subject: [f2fs-dev] [PATCH v3 11/20] fstests: verify statfs f_fsid is
 derived from the filesystem UUID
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

On btrfs and ext4, statfs f_fsid is computed from the filesystem UUID,
so a filesystem created with a known UUID must always report the same
f_fsid. Userspace relies on this, for example fanotify and file handle
users that identify a filesystem across mounts.

Guards against f_fsid changing across kernel versions, which would break
userspace that relies on it.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 tests/generic/902     | 38 ++++++++++++++++++++++++++++++++++++++
 tests/generic/902.out |  2 ++
 2 files changed, 40 insertions(+)

diff --git a/tests/generic/902 b/tests/generic/902
new file mode 100644
index 000000000000..44dd685a887b
--- /dev/null
+++ b/tests/generic/902
@@ -0,0 +1,38 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Anand Jain <asj@kernel.org>.  All Rights Reserved.
+#
+# FS QA Test No. 902
+#
+# Verify that statfs f_fsid is derived from the filesystem UUID.
+# Create a filesystem with a fixed UUID, mount it, and check that f_fsid
+# matches the expected value. Applies only to filesystems that derive
+# f_fsid from the UUID (btrfs, ext4).
+
+. ./common/preamble
+
+_begin_fstest auto quick
+
+_require_scratch
+_require_uuid_based_fsid
+
+_fixed_by_fs_commit btrfs 72de4807ba84 \
+	"btrfs: derive f_fsid with dev_t only when temp_fsid is active"
+
+_scratch_mkfs_uuid >> $seqres.full 2>&1 || _fail "mkfs failed"
+
+_scratch_mount
+
+blkid $SCRATCH_DEV >> $seqres.full
+f_fsid=$(stat -f -c "%i" $SCRATCH_MNT)
+expected=$(_scratch_expected_fsid)
+
+echo "f_fsid=$f_fsid expected=$expected" >> $seqres.full
+
+[[ $f_fsid == "$expected" ]] || _fail "f_fsid mismatch"
+
+_scratch_unmount
+
+echo "Silence is golden"
+
+_exit 0
diff --git a/tests/generic/902.out b/tests/generic/902.out
new file mode 100644
index 000000000000..e20395365cb5
--- /dev/null
+++ b/tests/generic/902.out
@@ -0,0 +1,2 @@
+QA output created by 902
+Silence is golden

-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
