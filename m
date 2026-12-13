Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C114D606A331
	for <linux-f2fs-devel@archiver.kernel.org>; Sun, 13 Dec 2026 17:50:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HUP2Jrt6;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=TWqr+Kmo;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=KY8coOfV;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BaOG+IaV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:MIME-Version:Message-Id:Date:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=g2vZKHSNR7hMHOpQkVj4XccOmbFCtn4MqjxZc06n25A=; b=HUP2Jrt6ZUIQpqbQwMdk3axpAx
	89Rj3OMMuTbkNb3TZ+mXz2t/y6m/2mMbtn8U7cYvOdlQ/eu9fxXPCfnBhTmdjamp4y6jc1JNfBvEq
	v5gng54k9drGOki0oPoecvGZmZnGpKFYNNUrKrRUhalDH1xVDTGBsIPLgki0W0y48GRM=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcnih-000000003fR-47of;
	Sun, 13 Dec 2026 17:50:47 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <asj@kernel.org>) id 1xcnig-000000003fL-41HO
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 17:50:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:Content-Transfer-Encoding:Content-Type:
 MIME-Version:Message-Id:Date:Subject:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=EmB7/5ClHqgjjhnzytUf3f/JpCClJc3FFQ+MlUR3/Ts=; b=TWqr+KmoDWDWoLN7bSQ3occO1L
 Airpp2IfGUN0/t3bqdTRKEZ5jHCwPXJhXpyANIlePc4Toqd9Hr+Sga+fT+2JhV7yl8uyKDEoZJ7cl
 Hj9GyuKefVMgZjxE4Ct7JC+Wp6vQ+aP/5LVEm4tNEILuMCzDyUF+1z4nHKx70e3lQjEA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date
 :Subject:From:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=EmB7/5ClHqgjjhnzytUf3f/JpCClJc3FFQ+MlUR3/Ts=; b=KY8coOfVDuoqplGdgNvGKVJCCj
 WDdcmSLebBhZI4Qye/pGHFX/zb4Bx13J3gIGHiVGWVB+Dnq11upLjpVRYjI3D0sUnL5bi1tVEglU0
 /jOhKFg5ZTUem0W+lLwBqYhIZnUyOgqWOxrNDR3yjOYJzR8pFaW2mcOylNTsRn23EOQo=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcnig-000000000KR-1H4I
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 17:50:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A142B611BF
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sun, 13 Dec 2026 17:50:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EDC61F0156C;
 Sun, 13 Dec 2026 17:50:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797184240;
 bh=EmB7/5ClHqgjjhnzytUf3f/JpCClJc3FFQ+MlUR3/Ts=;
 h=From:Subject:Date:To:Cc;
 b=BaOG+IaVsTG0sY0ST8nqPNjYLjcZTZeG/fpixPiQ1r1jZJvTutmwUAKeAOks1hamQ
 wz82gRJY1dhbr7nKxuhZ8R6XbUMJjON+WusJKa4FWap2njiXB7MPmkKOZNjBukVoDo
 MywT+NT6OUGeFLcELifGGDX8Emi/aapG7j5esK4hiGD4uf8ZkP96oyh2y94Gy4Mt1V
 zXzcnopRf7maknTSyeevTidGiKljKgRw8qzdv7p6TnsGIkvItnvX6kEGjjscsRBVv8
 Y7CRtyfPBWduFifi/nivev/wj3brVo/ELac91HaF1S9O+oEdl0FkFxdHgJNuT00cGt
 ik7MCb5QmXEdQ==
Date: Sun, 13 Dec 2026 23:20:03 +0530
Message-Id: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAMzaHmsC/2XMQQrCMBCF4auUWRvJpFrBlfeQImkz0w5KKhMJS
 sndjd26/B+Pb4VEKpTg3KyglCXJEmu0uwbG2ceJjITa4KzrEFtr+MZJgjkMneeTRY/soJ6fSiz
 vDbr2tWdJr0U/m5vdb/0jsjPWjIgc0B/J03C5k0Z67BedoC+lfAEGeb66nQAAAA==
To: fstests@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3336; i=asj@kernel.org;
 h=from:subject:message-id; bh=mKOeJ5dDwmfeym4K0m2kSsvjVnB7clgoDSs1iujuDI4=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLLlbj3dK53Q7mj34kK2w4s77jaawX+ePlAv4QtPZXtv9
 zLJRsWzo5SFQYyLQVZMkWXuR+P4dz0zGq3OT7wBM4eVCWQIAxenAExk7zSG/ymT3929lnhM/nuy
 7+YpU3+XT3HOMZDe9er3H95z19TUhOMZ/ukfuHhm3qXcE80WYkeXe6pOWKmV0PLGpW6BzTpjq8Z
 nt5kB
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcnig-000000000KR-1H4I
Subject: [f2fs-dev] [PATCH v3 00/20] fstests: tests for cloned filesystem
 validation and f_fsid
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

This series adds tests validating cloned filesystem behavior and f_fsid
handling across filesystems and VFS/notification/security interfaces.

Changes in v3:
- Patch 5 ("fstests: add _require_fanotify_fid"):
	- Rename _require_fanotify() to _require_fanotify_fid() and change the
	  _notrun message to "fanotify FID not supported".
	- Check fanotify_init(FAN_CLASS_NOTIF | FAN_REPORT_FID, O_RDONLY) in
	  src/feature.c and treat both ENOSYS and EINVAL (kernels < 5.1) as
	  unsupported.
- Patch 8 ("fstests: verify fanotify isolation on cloned filesystems"):
	- Use _require_fanotify_fid instead of _require_fanotify in generic/901.
- Patch 20 ("fstests: verify f_fsid for cloned filesystems"):
	- Use _unmount and clean up $TEST_DIR/$seq in _cleanup() in generic/908.
	- Fix swapped $mnt1/$mnt2 variables when reading fsid_mnt1/fsid_mnt2.
	- Fix btrfs f_fsid check after reverse-order remount and separate ext4
	  (UUID-only f_fsid) validation from xfs/f2fs.
- Add Reviewed-by tags from Zorro on patches 2, 4, 12, and 16.

v2: https://lore.kernel.org/fstests/20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org
v1: https://lore.kernel.org/fstests/awSPgGGZv7u6_SGM@zlang-mailbox/T/#t

Signed-off-by: Anand Jain <asj@kernel.org>
---
Anand Jain (20):
      fstests: introduce _require_clone_mount() helper
      fstests: introduce _create_cloned_loop_devs() helper
      fstests: add _clone_mount_options() helper
      fstests: add FSNOTIFYWAIT_PROG
      fstests: add _require_fanotify_fid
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
 src/feature.c         |  46 +++++++++-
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
 tests/generic/908     | 103 +++++++++++++++++++++
 tests/generic/908.out |   2 +
 17 files changed, 840 insertions(+), 62 deletions(-)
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
