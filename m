Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B8E606A6AF
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=UMVHoyLJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=WMWZfqta;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JIE027nu;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdSo9I8d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:MIME-Version:Message-Id:Date:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=FoK28N521w5sf4fdR8q39Aen85PNEP2c6Mex+JFX/Nc=; b=UMVHoyLJoT9GH9FqpvEGV5GbJ0
	n7WJAk0zTFjBGUXauUNh8M1GTpUz/sAOrVSnyXF/U7dCWPoj7LoeiEtjNWTwktQg8HKEAtKz/nywY
	kvf641fCKXUJsKGGOYJo4oaS9iauMdJ42yqLUO78tRZH9+G0w7+JeyZcp7UTA+Ai2UrU=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiC7s-000000001py-1Bij;
	Mon, 28 Dec 2026 14:55:04 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <asj@kernel.org>) id 1xiC7n-000000001p4-3QBl
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 14:54:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:Content-Transfer-Encoding:Content-Type:
 MIME-Version:Message-Id:Date:Subject:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=abSubY5j70mnW6XoUqATVLMv21HMRecnGOXwi5NNzTY=; b=WMWZfqta4QozFweEEmsz5AIiuH
 fZqPMj8lAHPMo08mxgAwi/GlL2BtwW2dOpvAz2tW3gLmHyEtVGeeozCDZLpW0hrZhyfYZxqvcOfaM
 Oe5lSowNubWn8wLzUpcLRyXY/Lyu5dvH5XJI6SVGxw5y4gBMKu/Fbd0xJGl/rx1H+GTE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date
 :Subject:From:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=abSubY5j70mnW6XoUqATVLMv21HMRecnGOXwi5NNzTY=; b=JIE027nuPHyfzRBmOB9UIio5mF
 XJukZkGQMUxi0b49jkqAoHyhwCj6fNsrIS0nwyJ8nuPDql2MaQPoPxjPq9lkQzMamJgmO9gIllNm7
 5nCdR+mnyd68sw2fmR5zHIc0BNiYPaeH9XbJurW4f6M4pSBxtQragvL2WDbYnZODC7Eo=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiC7m-000000003j9-1cH2
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 14:54:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 085CB40706
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 14:54:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86B3F1F000E8;
 Mon, 28 Dec 2026 14:54:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798469692;
 bh=abSubY5j70mnW6XoUqATVLMv21HMRecnGOXwi5NNzTY=;
 h=From:Subject:Date:To:Cc;
 b=DdSo9I8dsP+1Rp2rVs5aKU2ggI0wawJXvHrZGPy5IRsM5faUHD7npeD1KGlyQdf6w
 SnUlLQEGphCETWAGZNaoRfsuscK4fMs2ioqZxxhXaZ06Ki6di5EjvSNGbZw9cxUUpB
 pNOMTkgtI/R9aVZRSkdbyUNOEl0ubt+wmLTguKdOR9j9J96QTysl86WmRAN6UWrKnc
 f6KVm6jBhzgTgVfz66KvCqp7n2eCc0gNz8DTdOUNcs2CVGbGqpDMgtWcpRL8Um5WLg
 he47zDN1fhDNe+3xRtnk2cp/5PZFxHKc1dR1a14UbcXjmnU6Lxi6Kn6K24LTQgLE5E
 5sSlgU4yrtlJw==
Date: Mon, 28 Dec 2026 22:54:36 +0800
Message-Id: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIACx4MmsC/2WMQQrCMBBFr1JmbSQzSau48h4ikrYzbVBaSSQop
 Xc37UIRl+/z35sgcvAc4VBMEDj56Mchg90U0PRu6Fj5NjOQpgrRaCUXib5Vtq6c7DQ6FIJ8vgc
 W/1xDp3Pm3sfHGF5rN9Gy/iUSKa0aRGnRley4Pl45DHzbjqGDpZHM1yM0H89kr6S9ENpaSvvrz
 fP8BowoqmfVAAAA
To: fstests@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3522; i=asj@kernel.org;
 h=from:subject:message-id; bh=Ul6pkwIdT1LRqgNF03uFddKce2u5EYjOvQP7w28j0ZQ=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKvQ2JNi8Y/s8T+mxxoMrD7JOxMwOaX9dwcaWwLTw6
 6opLFvTO0pZGMS4GGTFFFnmfjSOf9czo9Hq/MQbMHNYmUCGMHBxCsBEin4yMvx/XbxTsuHoi2KW
 HNOsj9NPvJkUKqhXbSqo+VRU5XB/xTWGv7I+LatP/jutcHmGKlP3042vfvsvksh+1fucV9IxNX9
 LMAMA
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xiC7m-000000003j9-1cH2
Subject: [f2fs-dev] [PATCH v4 00/19] fstests: tests for cloned filesystem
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

Changes in v4:
- Patch 5 ("fstests: add _require_fanotify_fid"):
	- Unify remaining "fanotify" naming, comments, and error message to
	  "fanotify FID" (rename check_fanotify_support() to
	  check_fanotify_fid_support() in src/feature.c, update comment and
	  _fail message in common/rc).
- Drop v3 patch 7 ("fstests: add SEMANAGE_PROG") since it is no longer used.
- Patch 7 (v3 patch 8, "fstests: verify fanotify isolation on cloned filesystems"):
	- Drop _require_command "$SEMANAGE_PROG" and stop modifying global
	  SELinux state; _notrun when SELinux is enforcing instead.
	- Launch fsnotifywait directly via stdbuf so $! tracks the real PID
	  instead of a subshell PID, and silence wait stderr in _cleanup().
	- Add wait_for_watcher() to poll for "Watches established." instead of
	  relying on sleep 2 and kill -0.
	- Remove $TEST_DIR/$seq in _cleanup(). 
	- Mark tests/generic/901 executable (0755).
- Patch 19 (v3 patch 20, "fstests: verify f_fsid for cloned filesystems"):
	- Add Reviewed-by from Zorro Lang.

v3: https://lore.kernel.org/r/20261213-f_fsid-v3-0-528f214bf54b@kernel.org
v2: https://lore.kernel.org/fstests/20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org
v1: https://lore.kernel.org/fstests/awSPgGGZv7u6_SGM@zlang-mailbox/T/#t

Signed-off-by: Anand Jain <asj@kernel.org>
---
Anand Jain (19):
      fstests: introduce _require_clone_mount() helper
      fstests: introduce _create_cloned_loop_devs() helper
      fstests: add _clone_mount_options() helper
      fstests: add FSNOTIFYWAIT_PROG
      fstests: add _require_fanotify_fid
      fstests: add _require_unique_f_fsid() helper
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

 common/config         |   1 +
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
 17 files changed, 839 insertions(+), 62 deletions(-)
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
