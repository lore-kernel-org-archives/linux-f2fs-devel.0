Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA17606A682
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lcCnKMZI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=YdlHtHsh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=HLQUUxNY;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouvCQTgs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Message-Id:
	MIME-Version:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pMfJSqu5GhDMO3/lvZQra26MD8clR6FsOevowFszsuo=; b=lcCnKMZIjAy8yDJDkp55/2xW0c
	cww6Hqkw8v5V5VCk1EEKfd48myM0gNi6ReQeSdW98fB9GUnf+yFLyY/TeJPBCaTl24s6uJA7HqkHh
	Tv83MN0vo/sBIUMOefeJwaz9msgKzIr2tCdu8y/eDd4LGIBLPRrSZ+Aj4XxQJiJZif2E=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiC8X-000000007gk-0u9k;
	Mon, 28 Dec 2026 14:55:45 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <asj@kernel.org>) id 1xiC8M-000000007en-1dzF
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 14:55:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Message-Id:
 Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aDGHttNCbE1ZbxnGjbpYIxuz+zOJoN8mntAtNjhuVwU=; b=YdlHtHshKfROvCsOBrSAuQ7d2T
 SLc2QZoQSaVv+JZcqLrApO2QxAlu0PZCaS7z8wEv7BJ2R2uzheu/ntvjuhgFe72555vqnU0PDSZOd
 ZgG4kgQpqh7MAT4a8y82jn47Zg8gJk2DNxQYHvaLJx2JiKAUAO0c9cDsrQJVGfSg6Y+k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
 Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aDGHttNCbE1ZbxnGjbpYIxuz+zOJoN8mntAtNjhuVwU=; b=HLQUUxNYKqlmdWu0nh6QskoDeG
 UVl5rAa+dAhJtq7ybUoVryZ7hSIfbXRB+nCunXdiXcJh+gM3jwoiFOJmsEczl1TxwPGWpMU8SY62x
 sNrMXWzv6NiBv1QK+DpUo7ic9HFdfCOBqFz25ca/A9ZzmwqbY42QczN02exLKTS/a6rU=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiC8L-000000003ii-1RSv
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 14:55:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0DBD3437A9
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 14:55:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 929301F00AEA;
 Mon, 28 Dec 2026 14:55:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798469727;
 bh=aDGHttNCbE1ZbxnGjbpYIxuz+zOJoN8mntAtNjhuVwU=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=ouvCQTgsXcAssrke2JxT55+64yetPO8dovsgsnWhDi+nadU781MJW/Vs3f6cwGXrt
 LIfCHQPM+75yZBdi78gYecWoLYWqov31EJJrNRfDCKKYXuzQ/fJoFAg4ySaeK/iDrN
 uRiOecHB6uzkkolMsjD1n4iRf+Ty0ohSlndI44cUCfakOqO1iXnJSujFnec28yP9gI
 AIBsw6T7BSRElnbGz2y6olXwSBgcZUvx6yUg8O/hpqVYBKwu1lX20XjYGyaz9RDcmi
 QHfwis7RiEgyVE4gyHdLgOLX3Vwbt9+szD2Bc7YQM9lHiCirBjL5HE3G50VabHq1U0
 qpIipkPIgJyKg==
Date: Mon, 28 Dec 2026 22:54:55 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261228-f_fsid-v4-19-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4402; i=asj@kernel.org;
 h=from:subject:message-id; bh=cT2wZsmPeUNGjLWC6bwjaVoH8uSfK+pvEAjgdD46Dxw=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKqymrOZKf+Z310vnifka/ZdS3bc98swSlC9k3fWKL
 /s+o1uuo5SFQYyLQVZMkWXuR+P4dz0zGq3OT7wBM4eVCWQIAxenAExk+XyG/8Wb5m6Q8D5nUJ5d
 0aJ9ellKSNjR7+WWZV4M265IzGML4WP4H1+z75d/zrmVLi/2pM38/5RxvcKefxG9Vi+FXN7G9+9
 6wgsA
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xiC8L-000000003ii-1RSv
Subject: [f2fs-dev] [PATCH v4 19/19] fstests: verify f_fsid for cloned
 filesystems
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

Verify that the cloned filesystem provides an f_fsid that is persistent
across mount cycles, yet unique from the original filesystem's f_fsid.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 tests/generic/908     | 103 ++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/generic/908.out |   2 +
 2 files changed, 105 insertions(+)

diff --git a/tests/generic/908 b/tests/generic/908
new file mode 100644
index 000000000000..cbbf11288cdc
--- /dev/null
+++ b/tests/generic/908
@@ -0,0 +1,103 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Anand Jain <asj@kernel.org>.  All Rights Reserved.
+#
+# FS QA Test No. 908
+# Check that the cloned filesystem provides an f_fsid that is persistent
+# across mount cycles if the block device maj:min remains unchanged.
+#
+# Currently, there are three different approaches for deriving statfs f_fsid:
+#   - XFS and F2FS: f_fsid is a hash of the uuid and dev_t.
+#   - Ext4: f_fsid is a hash of the uuid only.
+#   - Btrfs: f_fsid is a hash of the uuid for the original filesystem,
+#            and a hash of the uuid and dev_t for cloned filesystems.
+#            Mount order determines which is identified as the original
+#            versus the cloned filesystem.
+#
+# For Btrfs and Ext4, use external tools to update the uuid
+# and ensure a unique/consistent f_fsid for cloned filesystems.
+
+. ./common/preamble
+
+_begin_fstest auto quick mount tempfsid
+
+_require_test
+_require_loop
+
+_fixed_by_fs_commit btrfs df84f6c77377 \
+        "btrfs: use on-disk uuid for s_uuid in temp_fsid mounts"
+_fixed_by_fs_commit btrfs c2a74ed0494c \
+        "btrfs: derive f_fsid from on-disk fsuuid and dev_t"
+_fixed_by_fs_commit btrfs 72de4807ba84 \
+        "btrfs: derive f_fsid with dev_t only when temp_fsid is active"
+
+_cleanup()
+{
+	cd /
+	_unmount $mnt1 $mnt2 2>/dev/null
+	_destroy_cloned_loop_devs "${devs[@]}" 2> /dev/null
+	rm -rf $TEST_DIR/$seq 2>/dev/null
+	rm -r -f $tmp.*
+}
+
+rm -rf $TEST_DIR/$seq 2>/dev/null
+mkdir -p $TEST_DIR/$seq
+# Setup base loop device and its clone
+devs=()
+_create_cloned_loop_devs devs
+mnt1=$TEST_DIR/$seq/mnt1
+mnt2=$TEST_DIR/$seq/mnt2
+mkdir -p $mnt1
+mkdir -p $mnt2
+
+# Mount both filesystems simultaneously using mandatory clone mount options
+_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[0]} $mnt1 || \
+						_fail "Failed to mount dev1"
+_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[1]} $mnt2 || \
+						_fail "Failed to mount dev2"
+
+# Capture baseline filesystem IDs for comparison
+fsid_scratch=$(stat -f -c "%i" $mnt1)
+fsid_clone=$(stat -f -c "%i" $mnt2)
+
+# Verify that the fsids remain stable after a mount cycle, even when the
+# mount order is reversed.
+_unmount $mnt1
+_unmount $mnt2
+_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[1]} $mnt2 || \
+						_fail "Failed to mount dev2"
+_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[0]} $mnt1 || \
+						_fail "Failed to mount dev1"
+
+# Compare post mount-cycle values against the baseline
+fsid_mnt1=$(stat -f -c "%i" $mnt1)
+fsid_mnt2=$(stat -f -c "%i" $mnt2)
+
+case "$FSTYP" in
+btrfs)
+	# First-mounted btrfs device gets a consistent UUID-based f_fsid;
+	# subsequent mounts get a dev_t-based f_fsid.
+	[[ "$fsid_mnt2" == "$fsid_scratch" ]] || \
+		_fail "Original filesystem f_fsid is inconsistent"
+	;;
+ext4)
+	# f_fsid is always derived from the UUID for both the original
+	# and cloned devices, they all same.
+	[[ "$fsid_mnt1" == "$fsid_scratch" && \
+	"$fsid_mnt2" == "$fsid_clone" && \
+	"$fsid_mnt1" == "$fsid_mnt2" ]] || \
+		_fail "f_fsid is inconsistent"
+	;;
+xfs|f2fs)
+	# The f_fsid remains the same (UUID and devt based) regardless of the
+	# mount order.
+	[[ "$fsid_mnt1" != "$fsid_scratch" ]] && \
+		_fail "Scratch filesystem f_fsid is inconsistent"
+	[[ "$fsid_mnt2" != "$fsid_clone" ]] && \
+		_fail "Cloned filesystem f_fsid is inconsistent"
+	;;
+esac
+
+echo Silence is golden
+
+_exit 0
diff --git a/tests/generic/908.out b/tests/generic/908.out
new file mode 100644
index 000000000000..e07ef7c28d50
--- /dev/null
+++ b/tests/generic/908.out
@@ -0,0 +1,2 @@
+QA output created by 908
+Silence is golden

-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
