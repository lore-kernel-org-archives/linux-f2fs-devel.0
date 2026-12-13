Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98059606A327
	for <linux-f2fs-devel@archiver.kernel.org>; Sun, 13 Dec 2026 17:25:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=aKZ8Wytl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=dqmklDi5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=aaOZt2sL;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KMjdZ9Kb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UtjakNY25JxX3CjadWavqgGWz9g+8Arx/+/Yy5MNoJA=; b=aKZ8Wytlchviy1
	ZLyQxKk7C3vmVenV+d982m9D1UWatMLWGG93nuwd3eW0rG+wA1onKJtNQnL4qIn+x3AwRsOeHPHUj
	ix4ER+clDwwjLvR+Y5uNIF2Syh4fatiQAEfAwA+SpmSdBwy3dHYaN+se8Gg/gv9sO9OClVjQSXIZ+
	xvs=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcnJm-000000003DV-22lj;
	Sun, 13 Dec 2026 17:25:02 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <asj@kernel.org>) id 1xcnJf-000000003CW-0rpZ
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 17:24:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:Cc:References:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Ban0nBlxmbfnNTy+shaLH2l5j+Tr293I8ZSGJc9AxUY=; b=dqmklDi5Jvo0nzbxGlQQ+2okyR
 GbDepyqxWYVQcTl2oNhgaJwvwTXwhCqb/O/JtbWrjq1SyYF0UVJdm0bm9kXy2QRAdsBj0XRrCWBSC
 oo1eJdOfYQO9ecK3T49b2H/bvimBpL71WiMs7J09zoyGf8I1QQxQfdjvJ/9waA0T5QMI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:Cc:References:To:
 Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Ban0nBlxmbfnNTy+shaLH2l5j+Tr293I8ZSGJc9AxUY=; b=aaOZt2sLTd617v7bM6BgRewXin
 jNZqjPk4JnaD6286nhcpzCDRPrA9NCH9AAM5r0YNKC8YmK7N0zHuxjAR4Og9qvshvJdC15lWMbV7u
 tg/lGjECRNVQVACqdfQbB8B0FMnBbh1baIHmoq+LLQehqiyeAPMrTClr7FsqMaS7i8hQ=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcnJe-000000007GT-2939
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 17:24:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1C062404B3
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sun, 13 Dec 2026 17:24:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 258491F00936;
 Sun, 13 Dec 2026 17:24:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797182689;
 bh=Ban0nBlxmbfnNTy+shaLH2l5j+Tr293I8ZSGJc9AxUY=;
 h=Date:Subject:To:References:Cc:From:In-Reply-To;
 b=KMjdZ9KbeRUAzPi9bPhDKNiVVY5vSBQA1a6NTZcdKVi+j84MkPAk1qhwa9ZmVYo9e
 v4qp1VvflLsrfPHJDDHOtMoEXYKlVJlsZh6Z16RKlki+406hsgSDpKl+w8zWrcgCFG
 cx7UR6vFlkkC3NdanO+uDEk6FWjtj35WAN78frhiSBsdsI00mzUS5dqJ2mquAwsroV
 prcUp/oTF89doJDpK+GRcP592iKGCVR38+PYw69cTMqnnJRgqxR1vKBLvNPVQRhTA9
 whN65K8JdTgdoUcARRYPEzIVn+K8gbk1S7/SxWeRfytkoOkAQhl653Eu6GnF7V3KBZ
 d0TGptRWwWD9w==
Message-ID: <109d3e10-0b5a-4c07-b19a-e43c3381b6f3@kernel.org>
Date: Sun, 13 Dec 2026 22:54:44 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Zorro Lang <zlang@kernel.org>
References: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
 <20261130-f_fsid-v2-20-c11fd1a5eaeb@kernel.org>
 <axbjDFRo6Mfu07xl@zlang-mailbox>
Content-Language: en-US
In-Reply-To: <axbjDFRo6Mfu07xl@zlang-mailbox>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xcnJe-000000007GT-2939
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
From: Anand Jain via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Anand Jain <asj@kernel.org>
Cc: linux-xfs@vger.kernel.org, linux-ext4@vger.kernel.org,
 linux-btrfs@vger.kernel.org, fstests@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 7/12/26 23:16, Zorro Lang wrote:
> On Mon, Nov 30, 2026 at 07:03:22PM +0800, Anand Jain wrote:
>> Verify that the cloned filesystem provides an f_fsid that is persistent
>> across mount cycles, yet unique from the original filesystem's f_fsid.
>>
>> Signed-off-by: Anand Jain <asj@kernel.org>
>> ---
>>  tests/generic/908     | 88 +++++++++++++++++++++++++++++++++++++++++++++++++++
>>  tests/generic/908.out |  2 ++
>>  2 files changed, 90 insertions(+)
>>
>> diff --git a/tests/generic/908 b/tests/generic/908
>> new file mode 100644
>> index 000000000000..ae30c0c263e4
>> --- /dev/null
>> +++ b/tests/generic/908
>> @@ -0,0 +1,88 @@
>> +#! /bin/bash
>> +# SPDX-License-Identifier: GPL-2.0
>> +# Copyright (c) 2026 Anand Jain <asj@kernel.org>.  All Rights Reserved.
>> +#
>> +# FS QA Test No. 908
>> +# Check that the cloned filesystem provides an f_fsid that is persistent
>> +# across mount cycles if the block device maj:min remains unchanged.
>> +#
>> +# Currently, there are three different approaches for deriving statfs f_fsid:
>> +#   - XFS and F2FS: f_fsid is a hash of the uuid and dev_t.
>> +#   - Ext4: f_fsid is a hash of the uuid only.
>> +#   - Btrfs: f_fsid is a hash of the uuid for the original filesystem,
>> +#            and a hash of the uuid and dev_t for cloned filesystems.
>> +#            Mount order determines which is identified as the original
>> +#            versus the cloned filesystem.
>> +#
>> +# For Btrfs and Ext4, use external tools to update the uuid
>> +# and ensure a unique/consistent f_fsid for cloned filesystems.
>> +
>> +. ./common/preamble
>> +
>> +_begin_fstest auto quick mount tempfsid
>> +
>> +_require_test
>> +_require_loop
>> +
>> +_fixed_by_fs_commit btrfs df84f6c77377 \
>> +        "btrfs: use on-disk uuid for s_uuid in temp_fsid mounts"
>> +_fixed_by_fs_commit btrfs c2a74ed0494c \
>> +        "btrfs: derive f_fsid from on-disk fsuuid and dev_t"
>> +_fixed_by_fs_commit btrfs 72de4807ba84 \
>> +        "btrfs: derive f_fsid with dev_t only when temp_fsid is active"
>> +
>> +_cleanup()
>> +{
>> +	cd /
>> +	rm -r -f $tmp.*
> 
> Do this after _destroy_cloned_loop_devs. And you might want to remove
> TEST_DIR/$seq as well.
> 
>> +	umount $mnt1 $mnt2 2>/dev/null
>     ^^^^^^
> _unmount
> 
>> +	_destroy_cloned_loop_devs "${devs[@]}" 2> /dev/null

 fixed.

>> +}
>> +
>> +rm -rf $TEST_DIR/$seq 2>/dev/null
>> +mkdir -p $TEST_DIR/$seq
>> +# Setup base loop device and its clone
>> +devs=()
>> +_create_cloned_loop_devs devs
>> +mnt1=$TEST_DIR/$seq/mnt1
>> +mnt2=$TEST_DIR/$seq/mnt2
>> +mkdir -p $mnt1
>> +mkdir -p $mnt2
>> +
>> +# Mount both filesystems simultaneously using mandatory clone mount options
>> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[0]} $mnt1 || \
>> +						_fail "Failed to mount dev1"
>> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[1]} $mnt2 || \
>> +						_fail "Failed to mount dev2"
>> +
>> +# Capture baseline filesystem IDs for comparison
>> +fsid_scratch=$(stat -f -c "%i" $mnt1)
>> +fsid_clone=$(stat -f -c "%i" $mnt2)
> 
> Should we check that fsid_scratch and fsid_clone are not equal here?
> 

fsid_scratch and fsid_clone can be the same for filesystem
like ext4.
I have updated the case below to handle filesystem-specific
differences.

>> +
>> +# Verify that the fsids remain stable after a mount cycle, even when the
>> +# mount order is reversed.
>> +_unmount $mnt1
>> +_unmount $mnt2
>> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[1]} $mnt2 || \
>> +						_fail "Failed to mount dev2"
>> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[0]} $mnt1 || \
>> +						_fail "Failed to mount dev1"
>> +
>> +# Compare post mount-cycle values against the baseline
>> +fsid_mnt1=$(stat -f -c "%i" $mnt2)
>> +fsid_mnt2=$(stat -f -c "%i" $mnt1)
> 
> Assigning $mnt2 to fsid_mnt1 (and $mnt1 to fsid_mnt2) is quite confusing.
> How about naming them fsid_first and fsid_second (or others you feel better).
> 
> Also, it looks like fsid_mnt2 isn't used anywhere later on. Shouldn't we
> check it?
> 

Since filesystems manage the original and cloned f_fsid differently,
I will encode that in the case statement below.

Thanks, Anand


> Thanks,
> Zorro
> 
>> +
>> +case "$FSTYP" in
>> +btrfs)
>> +	[[ "$fsid_mnt1" != "$fsid_scratch" ]] && \
>> +		_fail "fsid does not match the original filesystem"
>> +	;;
>> +xfs|f2fs|ext4)
>> +	[[ "$fsid_mnt1" != "$fsid_clone" ]] && \
>> +		_fail "Cloned filesystem f_fsid is inconsistent"
>> +	;;
>> +esac
>> +
>> +echo Silence is golden
>> +
>> +_exit 0
>> diff --git a/tests/generic/908.out b/tests/generic/908.out
>> new file mode 100644
>> index 000000000000..e07ef7c28d50
>> --- /dev/null
>> +++ b/tests/generic/908.out
>> @@ -0,0 +1,2 @@
>> +QA output created by 908
>> +Silence is golden
>>
>> -- 
>> 2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
