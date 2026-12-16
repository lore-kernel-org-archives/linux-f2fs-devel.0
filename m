Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 052B8606A321
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 16 Dec 2026 12:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=gyK8dSmt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XEN7LxWT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RINtyqaG;
	dkim=neutral header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=q4ZH8Zht
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=PSNPFZWQT76xpDw3Aoy98DmIFoBxexJV1CZh8xzgaMM=; b=gyK8dSmt+i+oQPWKBMYRGmyNTp
	eToFzjAOgKcUm4EdYiQH63eobn9PEavMO6vQoVSc6tukduq86UKJVrlXfTIhY4Wh79Rf7SGFozI/1
	DU0OZX7ry7BcuW/+j/rphB+xsG0g4FNZDxIc05CoaKcAMYaQAEcqL/NNvlcjiYNP8b3Q=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdnlN-000000007Ic-1aAl;
	Wed, 16 Dec 2026 12:05:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <adilger@dilger.ca>) id 1xdnlL-000000007IP-1oSB
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 12:05:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=I36iAQbdTu2EEgoHHNnoOGOMD6BHnhXupK6Cnxr14QI=; b=XEN7LxWTpbrPSlXHZxx9s+2hVO
 TlqKLd5iObd93rVRn3jLwDSBC2nm6QH52ue/5bzSxMtNHXOt/ZfUFs6Ixxw8uEvPH7VcKVWDFZZZX
 USIGvFpQH02tDVHqXeU/RhLIsEBdok4N7QPmboY+whMu3oarDjEQzCb1FE5jcnF2dBoY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=I36iAQbdTu2EEgoHHNnoOGOMD6BHnhXupK6Cnxr14QI=; b=RINtyqaGLtnw+Zqp1fUaC6LiTD
 AC2YStx3dzN0FEAZM7xMrq5TU1jtWs3a2ism3N3eD1Y0XIW4RzKfNuRo5Y4kKed6FK/6J0f+b/RIT
 ChktJIb43jocRaHIGJtU9/rm9W0XwAA26i09eFADhGBWlf+mblons2/FvdyuOwGaqJWY=;
Received: from mail-vs1-f44.google.com ([209.85.217.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdnlI-000000005iV-3iUN
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 12:05:39 +0000
Received: by mail-vs1-f44.google.com with SMTP id
 ada2fe7eead31-7db2037c561so947100137.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 16 Dec 2026 04:05:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797422731; x=1798027531;
 darn=lists.sourceforge.net; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=I36iAQbdTu2EEgoHHNnoOGOMD6BHnhXupK6Cnxr14QI=;
 b=q4ZH8Zht7TLMdcEUZUlnv6Gpg7QlJ6C+ZT0KwGmOrna78jdRG31v5eu3QUUxXxIsyj
 BCBJCmcLfO7bmpeG49cH8GzV2C0QLUY958AOX/c8vWAZgrE1wnFBluvWo2zp1/JORT7T
 UzFbh3+2/lqe1BGZbyWhLBoHEqz58JVIUG+F3932bQwWJBZD/i1SL7oWqz27ZgF60p7i
 WQ5H2W2rVre8Sj1DNar5Cu5cGAbXzRMFSbZA4kgpyFLPqha+elj05Dpr3o5gipKLvxSw
 4yI4v9GEVV3VonUTxSP7KDCqt8Y54cJoupgDn5HR+mFO6nqly+35iymEX9VTMlEdwrCX
 Ybbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797422731; x=1798027531;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=I36iAQbdTu2EEgoHHNnoOGOMD6BHnhXupK6Cnxr14QI=;
 b=fMqz2rj1nwm61ea3hfCXME2BZ3tlqZvm7JR0VIR5b5gkutN3aP8e64XbjAnBQ8+ozd
 gtB3Qb1n/JcKaDjvGPtP9x2mnwuhUpScHlAFKcRs4u/3jJ9rmqSTpQN0b+HnSkC+8dQc
 ZweZG7rv60h/LjBIkzp1Qff4yXpyzvhI9qdVsqbTWfWEsqgwgKGly1xhM0vOquOcBUCh
 Q4xPFY3oCZa+Bb0p0lh7ThOpm59jxOmXAnUmerLgOJRoScazDAKkY5mpS2oUkTbMDYNQ
 b32PcHx81mGiEAIXeSCY0WHpI0Tn3v7aG7gXGRw1s6HLKPXpjDboQQIGz7pNKtP9HVDo
 dYdQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFyDo3SB8G2kspaFp8DRNvdB4HHDMPeiQClmHKHXZT5jz65FHIDPUg71g4aD4cc39L5/myA6Mss6ibLRNJIkd37@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFRaw/QvtWEU8fstGTHUIPcQDO3UwACcICqgO2+TJvZRZnZAmPP
 YUyrfabqGMWNS9gOWf0ls9MNMtvgXQs32hsiqdWSaOfIOLUm3BMiwphiaD6gDWUWIFvNbJdz7IO
 HBH2r0/H6FQ==
X-Gm-Gg: AZFdTZcVvj0KIC1t9MyHl6MASB+wDlYvy0ov4Qr/vNI0bA6fy/rEXNPy7sfbBeDiE37
 quehLSKhZXNuhMtKu4y72i2RtE0a1PCuM9OE65KgIpdXZ3ScN3Kq4Fm/TT99RSVBcPR5Vwat9gr
 jAHeteDioEBz2vUWQGVpoC7DT31NaDYO+oDXKWioopdcw3OVO4l1ZLzGqVO0DZ89l/spTSJcNuq
 UrwfjkiTxj3806D5I6bTQWMPPQvUEIIaIJb7shJd6hXU3YLekhyJcgk1kvnNdjKvPbWQC1e+Tuj
 IZJiy3q58gD5OZTgVSqOLeKPy2yDDQUPB+qbPlG1SCXXHYzK2ZCBX5UVHQgrZUOy8FroG6/CwHf
 jMiWPCuSsvHcw2aeJfedG+Lw9EFAaEg55c/1EbHYspjMKVDdfNxWRerI6yZQVd2BLmIVMUfzS55
 hVHSXeGVLW9C75VLdY9uBlaFCouSAzmtxVXN3Gk2lPlif07bP1EqVXjTHoA6pog4N7tLixfq/cY
 AjlNZREQs3MMulVNBHNRAroV6mGSbNwgO83+PClED1NMQmm5H5G13rPLeJYx7+JKdgM5+TpvSK3
 PZ9QFFnhdIus6r+ib6Y31i78dCFbeQ7Nvdxa0icJXmzyPsaQVv9yOGpygPhnYVtgOlNNJ8+oHNU
 PVTYONbtephzWugM=
X-Received: by 2002:a05:6a00:4309:b0:8e2:75e1:47a0 with SMTP id
 d2e1a72fcca58-8f08d1eaddamr1388182b3a.40.1797418487805; 
 Wed, 16 Dec 2026 02:54:47 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net.
 [24.64.171.237]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a5ad101sm4761873b3a.53.2026.12.16.02.54.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:54:47 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: fstests@vger.kernel.org
Date: Wed, 16 Dec 2026 03:52:37 -0700
Message-ID: <20261216105434.1376465-3-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216105434.1376465-1-adilger@dilger.ca>
References: <20261216105434.1376465-1-adilger@dilger.ca>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xdnlI-000000005iV-3iUN
Subject: [f2fs-dev] [PATCH 2/2] generic: test statx() project ID reporting
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: David Howells <dhowells@redhat.com>, Christian Brauner <brauner@kernel.org>,
 Zorro Lang <zlang@kernel.org>, linux-f2fs-devel@lists.sourceforge.net,
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-ext4@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check that statx() returns the project ID with STATX_PROJID and the
PROJINHERIT flag as STATX_ATTR_PROJINHERIT, that new files and
directories inherit them, that the full 32-bit range works, and that
the value matches FS_IOC_FSGETXATTR before and after a remount.

The test is skipped if the kernel or filesystem does not return
STATX_PROJID.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 tests/generic/812     | 104 ++++++++++++++++++++++++++++++++++++++++++
 tests/generic/812.out |   2 +
 2 files changed, 106 insertions(+)
 create mode 100755 tests/generic/812
 create mode 100644 tests/generic/812.out

diff --git a/tests/generic/812 b/tests/generic/812
new file mode 100755
index 0000000000..9eba8c8a9a
--- /dev/null
+++ b/tests/generic/812
@@ -0,0 +1,104 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Andreas Dilger.  All Rights Reserved.
+#
+# FS QA Test No. 812
+#
+# Check that statx() returns the project ID (STATX_PROJID) and the
+# project inherit flag (STATX_ATTR_PROJINHERIT), that new files inherit
+# them from the parent directory, and that the project ID is the same as
+# the one returned by FS_IOC_FSGETXATTR, including after a remount.
+#
+. ./common/preamble
+_begin_fstest auto quick quota
+
+. ./common/quota
+
+_require_scratch
+_require_statx
+_require_test_program "stat_test"
+_require_xfs_io_command "chproj"
+_require_xfs_io_command "lsproj"
+
+STATX_ALL=0xfff
+STATX_PROJID=0x40000
+statx_mask=$((STATX_ALL | STATX_PROJID))
+
+_scratch_mkfs >> $seqres.full 2>&1
+_scratch_enable_pquota
+_scratch_mount
+
+# The new root directory has the default project ID 0.  This fails if the
+# kernel or the filesystem does not return STATX_PROJID.
+$here/src/stat_test -m $statx_mask $SCRATCH_MNT stx_projid=0 \
+	>> $seqres.full 2>&1 ||
+	_notrun "statx() does not return STATX_PROJID on $FSTYP"
+
+# Check the statx() fields of a file, and that stx_projid matches the
+# project ID returned by FS_IOC_FSGETXATTR.
+check_projid()
+{
+	local file=$1
+	local projid=$2
+	local inherit=$3
+	local fsx
+
+	$here/src/stat_test -m $statx_mask $file stx_projid=$projid \
+		attr=${inherit}projinherit || echo "$file: stat_test failed"
+
+	# xfs_io would open the target of a symlink
+	[ -L $file ] && return
+
+	fsx=$($XFS_IO_PROG -r -c "lsproj" $file)
+	[ "$fsx" = "projid = $projid" ] ||
+		echo "$file: lsproj '$fsx' != statx projid $projid"
+}
+
+check_all()
+{
+	check_projid $SCRATCH_MNT 0 -
+	check_projid $SCRATCH_MNT/dir 42 +
+	check_projid $SCRATCH_MNT/dir/file 42 -
+	check_projid $SCRATCH_MNT/dir/subdir 42 +
+	check_projid $SCRATCH_MNT/dir/subdir/file 42 -
+	check_projid $SCRATCH_MNT/dir/symlink 42 -
+	check_projid $SCRATCH_MNT/dir/other 7 -
+	check_projid $SCRATCH_MNT/dir/big 4000000000 -
+	check_projid $SCRATCH_MNT/noinherit 42 -
+	check_projid $SCRATCH_MNT/noinherit/file 0 -
+}
+
+mkdir $SCRATCH_MNT/dir
+$XFS_IO_PROG -c "chproj 42" -c "chattr +P" $SCRATCH_MNT/dir
+
+# New files and directories inherit the project ID, and directories also
+# inherit the PROJINHERIT flag.
+touch $SCRATCH_MNT/dir/file
+mkdir $SCRATCH_MNT/dir/subdir
+touch $SCRATCH_MNT/dir/subdir/file
+ln -s file $SCRATCH_MNT/dir/symlink
+
+# The project ID of a file can be changed, and uses all 32 bits.
+touch $SCRATCH_MNT/dir/other $SCRATCH_MNT/dir/big
+$XFS_IO_PROG -c "chproj 7" $SCRATCH_MNT/dir/other
+$XFS_IO_PROG -c "chproj 4000000000" $SCRATCH_MNT/dir/big
+
+# Without PROJINHERIT, new files get the default project ID.
+mkdir $SCRATCH_MNT/noinherit
+$XFS_IO_PROG -c "chproj 42" $SCRATCH_MNT/noinherit
+touch $SCRATCH_MNT/noinherit/file
+
+echo "check before remount" >> $seqres.full
+check_all
+
+echo "check after remount" >> $seqres.full
+_scratch_cycle_mount
+check_all
+
+# Clearing PROJINHERIT is reported, and the project ID is kept.
+$XFS_IO_PROG -c "chattr -P" $SCRATCH_MNT/dir
+check_projid $SCRATCH_MNT/dir 42 -
+
+echo "Silence is golden"
+status=0
+exit
diff --git a/tests/generic/812.out b/tests/generic/812.out
new file mode 100644
index 0000000000..d8dbb15dc7
--- /dev/null
+++ b/tests/generic/812.out
@@ -0,0 +1,2 @@
+QA output created by 812
+Silence is golden
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
