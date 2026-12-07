Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3883606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bMGtNxBt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mrfXVgPy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=W5tO1LAF;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tork9ya+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SoLjprcjYuwFLRoi9c0hJ/1qkRAsqZdFBf4FqSNOWP8=; b=bMGtNxBtBX3KYbVUOISfKECPdv
	En+C1zZbbhRNqiM4jaaaJ83PStBpE1deCVToqib0WTHN6v2jOYLYGMsjafbWpHXk7++OqQPwzc2Jq
	pYxi66ALTPhsKqAW+BQYrbIiyjJMnevBqcN+g6Encio8CZGWEemh/fLht3JJsxwpCqpU=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xabZB-000000006Or-25hp;
	Mon, 07 Dec 2026 16:27:53 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <zlang@kernel.org>) id 1xabYt-000000006Oa-21lO
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 16:27:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=s5MCo71bb4n05WpMbG8o9DsVi2nPwaBSbimSP27FIEk=; b=mrfXVgPynNLMSOopSS6y8oSvq8
 tTueGJFpVWltwIt6o+M4C9YPN7AyKA3Gj9cd3AA4BnfNmzD2teGZNG5IEkljo1xdrv26T8Loh3nOX
 e7P6N0RccsIR6nsXX31VVkPlAWW0WCtH5GoorGQcarz8EANgJKGjCrOfeQvTnGx3C0ic=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=s5MCo71bb4n05WpMbG8o9DsVi2nPwaBSbimSP27FIEk=; b=W5tO1LAFbYHZD9fbHHHKeGFiFR
 Jh33k/Vq8hEg3TlsatEIx8vCrTUfHYZSRDuLEa7XeONziX4Fso4y7COYK6sahYmlG4HdiSMvZ0UMf
 F9hwL74J3i+2nL7oIj+BeRKj5WJ5KzrG8uH3oFwEwlcxyoTLW22iii2CDk21zlJ/2gFk=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xabYs-000000000m6-3sUc
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 16:27:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8E07143D1B
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon,  7 Dec 2026 16:27:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 247A41F00936;
 Mon,  7 Dec 2026 16:27:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796660849;
 bh=s5MCo71bb4n05WpMbG8o9DsVi2nPwaBSbimSP27FIEk=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=Tork9ya+aXWEM9nlUGlJms2jTX0cz8cd6WVBnB0dd18iaBQunx2ImBEa9NFLtSxp7
 3qpgMypqjh3ow6sCkI4z9AEoKd6EgkT/g66d69EX4m9PyeYWUI4hXKU8A8AjnVymS2
 4ShZXX537qlvWtc4g9Mgbn7ebvGI5UQXPbkcaSFgDxTCWJqRJOjXTyvr32zmFlAaYm
 O1djD7CytMFS7mlskEyuUWUAdJZK+4RZhh+qwfAM0ElocI10RQ/hENmm4YM1vk3qrL
 KI60In/cT6ijI3dIMB9hkASNBr+9L51stOSa7PYzUlURaH7d9z17pbGj9fKlWlmwhc
 68ZGXP8zQ6BsA==
Date: Tue, 8 Dec 2026 00:27:17 +0800
To: Anand Jain <asj@kernel.org>
Message-ID: <axbeTXL-HzZifSxv@zlang-mailbox>
Mail-Followup-To: Anand Jain <asj@kernel.org>, fstests@vger.kernel.org, 
 linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org,
 linux-xfs@vger.kernel.org, 
 linux-f2fs-devel@lists.sourceforge.net
References: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
 <20261130-f_fsid-v2-12-c11fd1a5eaeb@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261130-f_fsid-v2-12-c11fd1a5eaeb@kernel.org>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xabYs-000000000m6-3sUc
Subject: Re: [f2fs-dev] [PATCH v2 12/20] fstests: verify libblkid resolution
 of duplicate UUIDs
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

On Mon, Nov 30, 2026 at 07:03:14PM +0800, Anand Jain wrote:
> Verify how findmnt, df (libblkid) resolve device paths when multiple
> block devices share the same FSUUID.
> 
> Signed-off-by: Anand Jain <asj@kernel.org>
> ---

Good to me,
Reviewed-by: Zorro Lang <zlang@kernel.org>

>  tests/generic/903     | 71 +++++++++++++++++++++++++++++++++++++++++++++++++++
>  tests/generic/903.out |  6 +++++
>  2 files changed, 77 insertions(+)
> 
> diff --git a/tests/generic/903 b/tests/generic/903
> new file mode 100644
> index 000000000000..915a0a07f476
> --- /dev/null
> +++ b/tests/generic/903
> @@ -0,0 +1,71 @@
> +#! /bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (c) 2026 Anand Jain <asj@kernel.org>.  All Rights Reserved.
> +#
> +# FS QA Test No. 903
> +# Check if the mountinfo based findmnt would resolve to the common uuid
> +# as per the blkid (libblkid based).
> +
> +. ./common/preamble
> +. ./common/filter
> +
> +_begin_fstest auto quick mount tempfsid
> +
> +_require_test
> +_require_loop
> +
> +_cleanup()
> +{
> +	cd /
> +	rm -r -f $tmp.*
> +	_unmount $mnt1 $mnt2 2>/dev/null
> +	_destroy_cloned_loop_devs "${devs[@]}" 2> /dev/null
> +}
> +
> +# Normalize pool devices and mount points names
> +filter_pool()
> +{
> +	sed -e "s|${devs[0]}|DEV1|g" -e "s|${mnt1}|MNT1|g" \
> +	    -e "s|${devs[1]}|DEV2|g" -e "s|${mnt2}|MNT2|g" | _filter_spaces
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
> +# Get the uuid from the source device
> +fsuuid=$(blkid -s UUID -o value ${devs[0]})
> +
> +# Mount both identical UUID filesystems simultaneously
> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[0]} $mnt1 || \
> +						_fail "Failed to mount dev1"
> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[1]} $mnt2 || \
> +						_fail "Failed to mount dev2"
> +
> +findmnt --noheadings -o SOURCE,TARGET,UUID "${devs[0]}" | \
> +				sed -e "s/${fsuuid}/FSUUID/g" | filter_pool
> +findmnt --noheadings -o SOURCE,TARGET,UUID "${devs[1]}" | \
> +				sed -e "s/${fsuuid}/FSUUID/g" | filter_pool
> +
> +# Btrfs assigned a random uuid for the clone fs before the fix.
> +# Cycle mounts and reverse the initialization (source and clone fs) order.
> +echo "**** mount cycle ****"
> +_unmount $mnt1
> +_unmount $mnt2
> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[1]} $mnt2 || \
> +						_fail "Failed to mount dev2"
> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[0]} $mnt1 || \
> +						_fail "Failed to mount dev1"
> +
> +findmnt --noheadings -o SOURCE,TARGET,UUID "${devs[0]}" | \
> +				sed -e "s/${fsuuid}/FSUUID/g" | filter_pool
> +findmnt --noheadings -o SOURCE,TARGET,UUID "${devs[1]}" | \
> +				sed -e "s/${fsuuid}/FSUUID/g" | filter_pool
> +
> +_exit 0
> diff --git a/tests/generic/903.out b/tests/generic/903.out
> new file mode 100644
> index 000000000000..7683506e1c94
> --- /dev/null
> +++ b/tests/generic/903.out
> @@ -0,0 +1,6 @@
> +QA output created by 903
> +DEV1 MNT1 FSUUID
> +DEV2 MNT2 FSUUID
> +**** mount cycle ****
> +DEV1 MNT1 FSUUID
> +DEV2 MNT2 FSUUID
> 
> -- 
> 2.43.0


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
