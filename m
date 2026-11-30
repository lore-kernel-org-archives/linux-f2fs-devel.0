Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 231A0606A682
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dsZ1gha5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=i1CvFbFl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=LQ33yAE2;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oYpghWhs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yqFV6W2BHxdiMjpOrFej70x137irV/vWZd9Q0ubd6Yg=; b=dsZ1gha5JUSD5iPKD0aevTLxFH
	u3FjcxVfzxlV+K0mzpKOxtoPPjzUSK7vAO5A54/CU9pJgrVlqdInrDsLXTpzrW1lEi+NwqJ0/yq/j
	/tirTLKMxarY1NFBoZHF/dFGMUE/9qTPhxiRGUpdrWZi/WMdU/KNo10HYzNdwG7VDMHE=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xXzAl-000000003YV-3ZmP;
	Mon, 30 Nov 2026 11:03:51 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <asj@kernel.org>) id 1xXzAj-000000003YC-2K1o
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:03:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:MIME-Version
 :Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OsSPDslWQHNtHcZO1U+vbU5tYftjT+vUHKtvRRxVTQk=; b=i1CvFbFl1boK1ZPz0dxABxzmzI
 VfOSe04USIfvvOKxBl8mWGoLc1e86rqeSquOqkUTivZVXQ0QLEC7yEsg2jFMJJNgqbIy9Yi65WJ3w
 geUnc08of0fYrZP0RdaEymdUoHCoDznbyUGojFhqWUVR7oHffi0fRl3NDgMkgXt1UFjw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:
 Subject:Cc:To:From:Sender:Reply-To:Content-ID:Content-Description:Resent-Date
 :Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OsSPDslWQHNtHcZO1U+vbU5tYftjT+vUHKtvRRxVTQk=; b=LQ33yAE24hzt8zr0Lc0YbKPtlC
 z0tUd17MBjYS9SsbKjNiztfw/HnBaLkqgDgTNvVG4+C5JV1isS3X5/rd40Z1eqyTy2bj1wgMlIIzZ
 vEGQse5vRpbIKKdmfZO341bilfoH6JpYEGIFotGayCTue6n6v42OzTqbflHghUt0+aSU=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xXzAf-0000000030x-11k4
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:03:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9C62D60EEB
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 11:03:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0E2E1F00896;
 Mon, 30 Nov 2026 11:03:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796036619;
 bh=OsSPDslWQHNtHcZO1U+vbU5tYftjT+vUHKtvRRxVTQk=;
 h=From:To:Cc:Subject:Date;
 b=oYpghWhsLGXYNf3rzULC+/05RgmN9UyBV+6yssY0YVq1MMZFjIDi7bweX/u/KTXQ6
 DJJ36bu+291q1k01a/wpSTV9ZDuJBoa6NU/drIp0tg/VfOfO72BCQIr+tHLUdRpTaK
 8o+N+6yxnNb0jlGGa2Ku2+jIV0GcZ4/WDYsQK/qmkeWQretck7nzWaH35qLx3jLH/q
 gGhNzkR/OTdCcGmtSYmpgj+3R4HJNXYNJGLXJr0S1XnimZzA6p8XzuQgjhpqrG9Tu+
 IsA0lk+ZUkaYVc+gFEsuQkcmcRSBfhmt5C2SMj5LO9pyMHVT7FxDR90NJ1coauAanI
 zXHYdcUliYlng==
To: fstests@vger.kernel.org
Date: Mon, 30 Nov 2026 19:03:02 +0800
Message-ID: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xXzAf-0000000030x-11k4
Subject: [f2fs-dev] [PATCH v2 00/20] fstests: tests for cloned filesystem
 validation and f_fsid v2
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

This series adds tests validating cloned filesystem behavior and f_fsid
handling across filesystems and VFS/notification/security interfaces.

Changes since v1:
- Addressed Zorro's review comments:
  - Replace umount calls with _unmount.
  - Fix whitespace/spacing issues.
  - Drop the IMA patches ("fstests: introduce _require_security_ima()
    helper" and "fstests: verify IMA isolation on cloned filesystems").
  - Rename _require_fanotify_function() to _require_fanotify().
  - Remove the temp_dev=() array in _create_cloned_loop_devs().
  - Check kernel support via fanotify_init().
  - Use $SEMANAGE_PROG instead of a hardcoded binary.

v1: https://lore.kernel.org/fstests/awSPgGGZv7u6_SGM@zlang-mailbox/T/#t

Signed-off-by: Anand Jain <asj@kernel.org>
---
Anand Jain (20):
      fstests: introduce _require_clone_mount() helper
      fstests: introduce _create_cloned_loop_devs() helper
      fstests: add _clone_mount_options() helper
      fstests: add FSNOTIFYWAIT_PROG
      fstests: add _require_fanotify
      fstests: add _require_unique_f_fsid() helper
      fstests: add SEMANAGE_PROG
      fstests: verify fanotify isolation on cloned filesystems
      fstests: introduce helper _scratch_mkfs_uuid()
      fstests: add helpers to verify the expected f_fsid
      fstests: verify statfs f_fsid is derived from the filesystem UUID
      fstests: verify libblkid resolution of duplicate UUIDs
      fstests: verify exportfs file handles on cloned filesystems
      fstests: introduce _require_metadata_uuid() helper
      fstests: add _change_metadata_uuid helper
      fstests: test UUID consistency for clones with metadata_uuid
      fstests: generic/744: use new helper _require_clone_mount()
      fstests: generic/744: migrate to _create_cloned_loop_devs()
      fstests: _create_loop_device_like_bdev() remove unused variable
      fstests: verify f_fsid for cloned filesystems

 common/config         |   2 +
 common/rc             | 248 +++++++++++++++++++++++++++++++++++++++++++++++---
 src/Makefile          |   1 +
 src/feature.c         |  42 ++++++++-
 tests/generic/744     |  72 ++++++---------
 tests/generic/901     | 143 +++++++++++++++++++++++++++++
 tests/generic/901.out |   7 ++
 tests/generic/902     |  38 ++++++++
 tests/generic/902.out |   2 +
 tests/generic/903     |  71 +++++++++++++++
 tests/generic/903.out |   6 ++
 tests/generic/905     |  79 ++++++++++++++++
 tests/generic/905.out |   2 +
 tests/generic/906     |  74 +++++++++++++++
 tests/generic/906.out |   6 ++
 tests/generic/908     |  88 ++++++++++++++++++
 tests/generic/908.out |   2 +
 17 files changed, 821 insertions(+), 62 deletions(-)
---
base-commit: 71641219a506ac62bfa231592394265ca812670e
change-id: 20261130-f_fsid-4b6af701a1f2

Best regards,
-- 
Anand Jain <asj@kernel.org>


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
