Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B4A606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=c8jPIQG7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Pg0jU6xw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=g++K/Tyx;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=npB4Cc//
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rAkJEm1K1ibkq0rNceEOl83Xm9VHu24w1HFoFZJeaUg=; b=c8jPIQG7ojNnD9HzhGb7Lty1l3
	UFsqxGlZiygMSK71Ok1uLIQDOeHJeTTg7k6vDxs45ma25J0N8NYiVaO5rzBiPtJK5Nkuo9zVcClV+
	HYItJR2bG5te8+hzcJXsWijm7gxXGljycBIj+wZRdoJwBqaEG43g9GnHSqKz/lp5/HPU=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xacnl-000000006BS-3GY6;
	Mon, 07 Dec 2026 17:47:01 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <zlang@kernel.org>) id 1xacnk-000000006BB-1uA9
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 17:47:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=e6BpEZFbG4YHGikiLTRUl6D3VGxFz2I3XShVq/VupxU=; b=Pg0jU6xwA8tNfoAXtwSQvhDMeI
 OoU4S5CDp+TyoRzcvvpDRf3TQof+epUwC+GR0lyfro3mzdZ/CiaKTzlP1NBaxKQC8qZ0tuMUt3mnN
 cvLZqNAnJ74JmwmBKSGYA0rkl5FjMGJAg68jYRCO7wr6wuUUYngwjBmxDVv89erueMsI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=e6BpEZFbG4YHGikiLTRUl6D3VGxFz2I3XShVq/VupxU=; b=g++K/TyxyaKsq4uC5zPJ9mjLtv
 78rQCG5IrBcPQ1X7cDaVGZGXJ6uEYWRu7LAohsNO7BunQteJ8d7IOseK6OY91zBqNkHr77gfVE773
 p0gV0IrrpfGrrHKIQQDu+LVhIjJOt80jT0LeO12bxql+qVtooBwedksls7hHhBzx9PAU=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xacnh-000000008Ci-3Yt9
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 17:47:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7361B42A6D
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon,  7 Dec 2026 17:46:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27A461F00936;
 Mon,  7 Dec 2026 17:46:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796665612;
 bh=e6BpEZFbG4YHGikiLTRUl6D3VGxFz2I3XShVq/VupxU=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=npB4Cc//7eC6LHD9nWhy3mlnKjb5WwiQ0pp1kM6CUHewL7rsuIeaVKfNK765LXolm
 Y4mXPPBL2KrhtldYiohlgzPXzti32xUrz0PTQM5zvmXtGENaLqZqrZ1eZBcElSTgad
 u+KSLwAU/QQmlqlKb4EgaMtRt6giV0aO5wYx72BOWEauXqpCk/HsqO6me5BV0iy45r
 wecDQN2wgytX1XpMSJHYiYeUI2soJzeKDhwgu1OTOZRHo2cGx47KpJ54tV0UbdcQ2E
 q3hO4JkYoKGFcqwyYjEhP89/Ug4sAIx3dsT+EO3+gPAHlpTtgx+WqOJezN0Ofan4c5
 XB//9fa+3bPFA==
Date: Tue, 8 Dec 2026 01:46:43 +0800
To: Anand Jain <asj@kernel.org>
Message-ID: <axbjDFRo6Mfu07xl@zlang-mailbox>
Mail-Followup-To: Anand Jain <asj@kernel.org>, fstests@vger.kernel.org, 
 linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org,
 linux-xfs@vger.kernel.org, 
 linux-f2fs-devel@lists.sourceforge.net
References: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
 <20261130-f_fsid-v2-20-c11fd1a5eaeb@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261130-f_fsid-v2-20-c11fd1a5eaeb@kernel.org>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xacnh-000000008Ci-3Yt9
Subject: Re: [f2fs-dev] [PATCH v2 20/20] fstests: verify f_fsid for cloned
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 07:03:22PM +0800, Anand Jain wrote:
> Verify that the cloned filesystem provides an f_fsid that is persistent
> across mount cycles, yet unique from the original filesystem's f_fsid.
> 
> Signed-off-by: Anand Jain <asj@kernel.org>
> ---
>  tests/generic/908     | 88 +++++++++++++++++++++++++++++++++++++++++++++++++++
>  tests/generic/908.out |  2 ++
>  2 files changed, 90 insertions(+)
> 
> diff --git a/tests/generic/908 b/tests/generic/908
> new file mode 100644
> index 000000000000..ae30c0c263e4
> --- /dev/null
> +++ b/tests/generic/908
> @@ -0,0 +1,88 @@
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
> +	rm -r -f $tmp.*

Do this after _destroy_cloned_loop_devs. And you might want to remove
TEST_DIR/$seq as well.

> +	umount $mnt1 $mnt2 2>/dev/null
    ^^^^^^
_unmount

> +	_destroy_cloned_loop_devs "${devs[@]}" 2> /dev/null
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

Should we check that fsid_scratch and fsid_clone are not equal here?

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
> +fsid_mnt1=$(stat -f -c "%i" $mnt2)
> +fsid_mnt2=$(stat -f -c "%i" $mnt1)

Assigning $mnt2 to fsid_mnt1 (and $mnt1 to fsid_mnt2) is quite confusing.
How about naming them fsid_first and fsid_second (or others you feel better).

Also, it looks like fsid_mnt2 isn't used anywhere later on. Shouldn't we
check it?

Thanks,
Zorro

> +
> +case "$FSTYP" in
> +btrfs)
> +	[[ "$fsid_mnt1" != "$fsid_scratch" ]] && \
> +		_fail "fsid does not match the original filesystem"
> +	;;
> +xfs|f2fs|ext4)
> +	[[ "$fsid_mnt1" != "$fsid_clone" ]] && \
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


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
