Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC35606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HZ1JV+iK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=A6pP5eeT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Tqe7qTGc;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVn3sCQ7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yasCWBOzvSt16i6J+E7MHtEf/TmhT0+oCYl/+LqkyjY=; b=HZ1JV+iKDiXiTnBRklq2lY1fcX
	XcCtE882bLab9/jcg3OR7/y2xXBur7iu3LI4LDbuunviPu1EyLMa3Rz3ePGEUY+k47XM7RefwRiQm
	Q7uwn/NHTKikhFSAwORWLRDRtaPf3WChoIEcrRI6wTRMXS0u87xQr+aX5uk3xGlRzYZg=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xg199-000000005et-3qmk;
	Tue, 22 Dec 2026 14:47:23 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <zlang@kernel.org>) id 1xg198-000000005eg-1xRw
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 14:47:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=I2zjOG2Fuf+6ymov05weGR/aDftlPxkw85y9hIMprkw=; b=A6pP5eeTKzV33xFoiXkbLU0ze2
 zYUOWFDSFpWozqF8pupbv4mXQ0VjJDv7C0pu8uR8QEFVLZQ0vKAZ5mFqBojdOlvdi2UFLcAJ189xy
 zZwF3IXsX50yRVJFnHaj5y4PLZi1JFbqHqFDZCTZNGJzkNU2clxntCDz9pdxfnDIKw/c=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=I2zjOG2Fuf+6ymov05weGR/aDftlPxkw85y9hIMprkw=; b=Tqe7qTGcDZ4Dqvn9Hhc2+OqCsH
 4VZEA7Q5ytmBKeMhkwTg1XnvM87iU27aGMXUplv8Erb+7sDThINQcWT74wtjqAa/wQkK89vm2sqZB
 O69OOlv82Etrp5DlQ/U3XvfyYo9VoqJM4LPXJEKZymBDUygelCb2Vpc3ujugvElmhG2U=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xg197-000000003ra-3ixp
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 14:47:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 84C73439CB
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 14:47:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E020B1F000D9;
 Tue, 22 Dec 2026 14:47:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797950836;
 bh=I2zjOG2Fuf+6ymov05weGR/aDftlPxkw85y9hIMprkw=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=OVn3sCQ7httdFHvCHdM8Xj3HT1HDlYqxOyQldlDvDuAsTkCzKhQtBwfIpLlNJhQ6c
 qOh3tV0VOJSOPp8vwg9VJfRJPQRaSdroeu5yd4/zuu/GchpKIRSCnIVMrIuqTW4ouf
 gB7xLb+JURcAWDP3aZyZRdvvnJv3Gj31+omKweumDdHTfIFeo/YVoqMbFljPtIYm2o
 xiOwAwFZsmfLIXI3dWTbkwyxTwH1mT4AZAETl/bqPErYkvPgSzsU0BCaJSE5NcCghf
 tbNLXBAxpahKHuaX6KN7npgZtT+pHtl9Wl6MRrtQCD1/1VgJcuJMouvAqqPTmCtYcL
 CSZsqNKKxmppA==
Date: Tue, 22 Dec 2026 22:47:10 +0800
To: Anand Jain <asj@kernel.org>
Message-ID: <ayqNXUEx4LG-vhSs@zlang-mailbox>
Mail-Followup-To: Anand Jain <asj@kernel.org>, fstests@vger.kernel.org, 
 linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org,
 linux-xfs@vger.kernel.org, 
 linux-f2fs-devel@lists.sourceforge.net
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
 <20261213-f_fsid-v3-20-528f214bf54b@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261213-f_fsid-v3-20-528f214bf54b@kernel.org>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xg197-000000003ra-3ixp
Subject: Re: [f2fs-dev] [PATCH v3 20/20] fstests: verify f_fsid for cloned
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
From: Zorro Lang via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Zorro Lang <zlang@kernel.org>
Cc: linux-xfs@vger.kernel.org, linux-ext4@vger.kernel.org,
 linux-btrfs@vger.kernel.org, fstests@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 11:20:23PM +0530, Anand Jain wrote:
> Verify that the cloned filesystem provides an f_fsid that is persistent
> across mount cycles, yet unique from the original filesystem's f_fsid.
> 
> Signed-off-by: Anand Jain <asj@kernel.org>
> ---

This version is good to me,
Reviewed-by: Zorro Lang <zlang@kernel.org>

>  tests/generic/908     | 103 ++++++++++++++++++++++++++++++++++++++++++++++++++
>  tests/generic/908.out |   2 +
>  2 files changed, 105 insertions(+)
> 
> diff --git a/tests/generic/908 b/tests/generic/908
> new file mode 100644
> index 000000000000..cbbf11288cdc
> --- /dev/null
> +++ b/tests/generic/908
> @@ -0,0 +1,103 @@
> +#! /bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (c) 2026 Anand Jain <asj@kernel.org>.  All Rights Reserved.
> +#
> +# FS QA Test No. 908
> +# Check that the cloned filesystem provides an f_fsid that is persistent
> +# across mount cycles if the block device maj:min remains unchanged.
> +#
> +# Currently, there are three different approaches for deriving statfs f_fsid:
> +#   - XFS and F2FS: f_fsid is a hash of the uuid and dev_t.
> +#   - Ext4: f_fsid is a hash of the uuid only.
> +#   - Btrfs: f_fsid is a hash of the uuid for the original filesystem,
> +#            and a hash of the uuid and dev_t for cloned filesystems.
> +#            Mount order determines which is identified as the original
> +#            versus the cloned filesystem.
> +#
> +# For Btrfs and Ext4, use external tools to update the uuid
> +# and ensure a unique/consistent f_fsid for cloned filesystems.
> +
> +. ./common/preamble
> +
> +_begin_fstest auto quick mount tempfsid
> +
> +_require_test
> +_require_loop
> +
> +_fixed_by_fs_commit btrfs df84f6c77377 \
> +        "btrfs: use on-disk uuid for s_uuid in temp_fsid mounts"
> +_fixed_by_fs_commit btrfs c2a74ed0494c \
> +        "btrfs: derive f_fsid from on-disk fsuuid and dev_t"
> +_fixed_by_fs_commit btrfs 72de4807ba84 \
> +        "btrfs: derive f_fsid with dev_t only when temp_fsid is active"
> +
> +_cleanup()
> +{
> +	cd /
> +	_unmount $mnt1 $mnt2 2>/dev/null
> +	_destroy_cloned_loop_devs "${devs[@]}" 2> /dev/null
> +	rm -rf $TEST_DIR/$seq 2>/dev/null
> +	rm -r -f $tmp.*
> +}
> +
> +rm -rf $TEST_DIR/$seq 2>/dev/null
> +mkdir -p $TEST_DIR/$seq
> +# Setup base loop device and its clone
> +devs=()
> +_create_cloned_loop_devs devs
> +mnt1=$TEST_DIR/$seq/mnt1
> +mnt2=$TEST_DIR/$seq/mnt2
> +mkdir -p $mnt1
> +mkdir -p $mnt2
> +
> +# Mount both filesystems simultaneously using mandatory clone mount options
> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[0]} $mnt1 || \
> +						_fail "Failed to mount dev1"
> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[1]} $mnt2 || \
> +						_fail "Failed to mount dev2"
> +
> +# Capture baseline filesystem IDs for comparison
> +fsid_scratch=$(stat -f -c "%i" $mnt1)
> +fsid_clone=$(stat -f -c "%i" $mnt2)
> +
> +# Verify that the fsids remain stable after a mount cycle, even when the
> +# mount order is reversed.
> +_unmount $mnt1
> +_unmount $mnt2
> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[1]} $mnt2 || \
> +						_fail "Failed to mount dev2"
> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[0]} $mnt1 || \
> +						_fail "Failed to mount dev1"
> +
> +# Compare post mount-cycle values against the baseline
> +fsid_mnt1=$(stat -f -c "%i" $mnt1)
> +fsid_mnt2=$(stat -f -c "%i" $mnt2)
> +
> +case "$FSTYP" in
> +btrfs)
> +	# First-mounted btrfs device gets a consistent UUID-based f_fsid;
> +	# subsequent mounts get a dev_t-based f_fsid.
> +	[[ "$fsid_mnt2" == "$fsid_scratch" ]] || \
> +		_fail "Original filesystem f_fsid is inconsistent"
> +	;;
> +ext4)
> +	# f_fsid is always derived from the UUID for both the original
> +	# and cloned devices, they all same.
> +	[[ "$fsid_mnt1" == "$fsid_scratch" && \
> +	"$fsid_mnt2" == "$fsid_clone" && \
> +	"$fsid_mnt1" == "$fsid_mnt2" ]] || \
> +		_fail "f_fsid is inconsistent"
> +	;;
> +xfs|f2fs)
> +	# The f_fsid remains the same (UUID and devt based) regardless of the
> +	# mount order.
> +	[[ "$fsid_mnt1" != "$fsid_scratch" ]] && \
> +		_fail "Scratch filesystem f_fsid is inconsistent"
> +	[[ "$fsid_mnt2" != "$fsid_clone" ]] && \
> +		_fail "Cloned filesystem f_fsid is inconsistent"
> +	;;
> +esac
> +
> +echo Silence is golden
> +
> +_exit 0
> diff --git a/tests/generic/908.out b/tests/generic/908.out
> new file mode 100644
> index 000000000000..e07ef7c28d50
> --- /dev/null
> +++ b/tests/generic/908.out
> @@ -0,0 +1,2 @@
> +QA output created by 908
> +Silence is golden
> 
> -- 
> 2.43.0
> 


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
