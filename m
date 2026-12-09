Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B576606A32D
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=U1R8O/k9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IoWKcmuE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ZsE60kIw;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVw7lUzz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=facRYdHQ8TNPPf1O9Sy+vkY4MjZ2sHZ6bPwoiJOGPck=; b=U1R8O/k9cDnSs2
	yWN2fpFreNiMjgPgL8kSnTohKYxx07HUh91Ip4n9lyUlPtCWriZ+JtCP3Q/yAJ7t8X671Gip2yO4/
	tTdAu+6SdTOQ7/dAY0bDEgKPoHQzCIftLzhzsGUzGiCxc9DQZmCq8H+rLKJ1R1q6Z+ZKZT8uBhrbK
	j3g=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbGJV-000000004ZH-41XP;
	Wed, 09 Dec 2026 11:58:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbGJK-000000004Z4-2Vmi
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 11:58:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eUFSqLVnbLjt/yTd8s5ufiBAZ5Jcnl/D3i2qWA99BTY=; b=IoWKcmuEdTxvx64zfY8fm0oSZK
 mYxkej1skXhnP5KSpJuwMzYTs52+5mLPINwCzL+J+yZDWqbsvgDbRMta8JWRlPnaPgopG3SIUgUgm
 k14ACjnUbnvhCzZzIE64vXkQLGUA/wtIcfx5N4qGH/IqI3zILbclB+ECQSElJzSoThaI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eUFSqLVnbLjt/yTd8s5ufiBAZ5Jcnl/D3i2qWA99BTY=; b=ZsE60kIwYryaSC+KgqMa6UuAcE
 snZDSTAVZEBd3ScT1j4+/J9ZXJ8txUmB8hYhD9le0TxzNlLirdc1Ik71nSzEOlx3i2Jfvi5u62B8v
 WfjcbKF97RQBaXLoNN5LaDo6MC5ec/+brnE4ZqQqeqC0X2wYAnT+w34o/VqFOqVXh78s=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbGJJ-0000000009a-3cwS
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 11:58:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 35392605DE;
 Wed,  9 Dec 2026 11:58:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8AF91F0092B;
 Wed,  9 Dec 2026 11:58:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796817487;
 bh=eUFSqLVnbLjt/yTd8s5ufiBAZ5Jcnl/D3i2qWA99BTY=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=jVw7lUzzd4qmBv09ZqTzwolP/srfFLw3V2MHgFDQxk2IUkQuzZWpxwW77HcQiwe69
 7zMuuC2AoNQ5fHNg1JyCaZfUBHXluNhqRyF6zTlVzswaCYVa/oPXE8wq8Ht3Kkv4hL
 EV9h/AshyGv393fItZ+fWD0TCSELBWzZXuaGaO6Gm0OwFsIooNBtCpEeCw06J4co2U
 rxRavwbdxaOZX8cxLe5iUnR32L3Yov01Sm36Eoo28DXHQY8tv4nz5CPHtjCelQRLnS
 wLPTspOzkTPEteN8EqeKSif3+cqC95RZ2BzD880EnUivEsx4jQTQANDS6J9lmVY971
 tSWfRyOs4CiSQ==
Message-ID: <c6a54061-f98a-44ac-8240-9d0bec63b192@kernel.org>
Date: Wed, 9 Dec 2026 19:58:05 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Zhijun Li <zhijunli.leo@gmail.com>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261022120833.1698722-1-lizhijun3@xiaomi.com>
 <20261127011231.1564680-1-zhijunli.leo@gmail.com>
Content-Language: en-US
In-Reply-To: <20261127011231.1564680-1-zhijunli.leo@gmail.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbGJJ-0000000009a-3cwS
Subject: Re: [f2fs-dev] [PATCH v2] f2fs: stop checkpoint on pinned segment
 allocation failure
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Chao Yu via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Chao Yu <chao@kernel.org>
Cc: Zhijun Li <lizhijun3@xiaomi.com>, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 09:12, Zhijun Li wrote:
> From: Zhijun Li <lizhijun3@xiaomi.com>
> 
> f2fs_allocate_data_block() updates SIT before rotating the current
> segment, since SSR needs the latest valid block information:
> 
> 	update_sit_entry(sbi, *new_blkaddr, 1);
> 	update_sit_entry(sbi, old_blkaddr, -1);
> 
> If the rotation fails, it jumps to out_err without reverting the SIT
> update. This is fine as long as checkpoint has been stopped by then,
> because the stale SIT will never be persisted. do_write_page() asserts
> this with f2fs_bug_on(!CP_ERROR_FLAG), and every failure in the
> rotation path satisfies it: get_new_segment() stops checkpoint on
> -ENOSPC and -EFSCORRUPTED, and change_curseg() only fails after
> f2fs_get_meta_cache_retry() has stopped checkpoint.
> 
> Pinned allocation is the exception. Since
> commit 48ea8b200414 ("f2fs: fix to avoid panic once fallocation fails for pinfile"),
> get_new_segment() does not stop checkpoint for pinned allocation, and
> since commit c966d29e01bb ("f2fs: support resizable tail section and unify pinned allocation"),
> it may also return -EAGAIN for it.
> 
> That is intended for f2fs_allocate_pinning_section(), which fails
> before any SIT update. But when a CURSEG_COLD_DATA_PINNED segment
> becomes full in the middle of a section, f2fs_allocate_data_block()
> calls new_curseg() after SIT is updated. If it fails, fallocate()
> returns an error and the filesystem keeps running, with a block marked
> valid in SIT that no node refers to, while __allocate_data_block() has
> already reverted valid_block_count. The next checkpoint persists the
> SIT, and the next mount fails in build_sit_entries():
> 
>   F2FS-fs (vda): SIT is corrupted data# 513 3 vs 515
>   F2FS-fs (vda): Failed to initialize F2FS segment manager (-117)
> 
> fsck.f2fs also reports "SIT valid block bitmap checking [Fail]".
> 
> It can be reproduced with CONFIG_F2FS_FAULT_INJECTION:
> 
>   mkfs.f2fs -f -s 4 /dev/vda
>   mount -t f2fs /dev/vda /mnt
>   touch /mnt/pin; f2fs_io pinfile set /mnt/pin
>   echo 0x100000 > /sys/fs/f2fs/vda/inject_type   # FAULT_NO_SEGMENT
>   echo 2 > /sys/fs/f2fs/vda/inject_rate          # fail the 2nd segment
>   fallocate -l 64M /mnt/pin                       # fails with ENOSPC

Oh, alright, in reality, we won't encounter such case, right? failed to
allocate next free segment in current section for pinned file.

I just want to ask have you hit this in product?

>   echo 0 > /sys/fs/f2fs/vda/inject_rate
>   umount /mnt
>   mount -t f2fs /dev/vda /mnt                     # fails with EUCLEAN
> 
> Fix it by stopping checkpoint when the rotation fails after SIT has
> been updated. The early -ENOSPC return for curseg->segno == NULL_SEGNO
> is not affected: it happens before any SIT update and is the expected
> path once a pinned section is used up. Pinned allocation failures in
> f2fs_allocate_pinning_section() still don't stop checkpoint.
> 
> Fixes: 48ea8b200414 ("f2fs: fix to avoid panic once fallocation fails for pinfile")
> Co-developed-by: Chen Zhangqi <chenzhangqi@xiaomi.com>
> Signed-off-by: Chen Zhangqi <chenzhangqi@xiaomi.com>
> Signed-off-by: Zhijun Li <lizhijun3@xiaomi.com>
> ---
> v2:
> - Drop the SIT rollback. v1 claimed that change_curseg() may fail with
>   -ENOMEM without stopping checkpoint, which is wrong: the summary read
>   retries on allocation failure, and f2fs_get_meta_cache_retry() stops
>   checkpoint on any error. The only gap is pinned allocation.
> - Stop checkpoint instead of partially reverting SIT, which also left
>   ckpt_valid_map, discard_map, mtime and curseg state behind. This
>   matches the existing assumption in do_write_page().
> - Fix the Fixes tag, drop Cc: stable.
> - Add a reproducer. Tested in QEMU on top of f2fs/dev b61a029304bb with
>   and without this patch: 200 rounds of pinned fallocate with
>   FAULT_NO_SEGMENT at random rates (1..12) and sizes. Without the patch,
>   138 rounds left an image that failed to mount; with it, the same 138
>   rounds stopped checkpoint and the images passed fsck and mounted.
>   Rounds that failed in f2fs_allocate_pinning_section() did not stop
>   checkpoint either way. No lockdep/KASAN report with the patch.
> 
> Alternatively, we could check that the next segment can be allocated
> before updating SIT for the pinned curseg, so that fallocate() fails
> without shutting down the filesystem. I'm fine with either way.
> 
> v1: https://lore.kernel.org/linux-f2fs-devel/20261022120833.1698722-1-lizhijun3@xiaomi.com/
> 
>  fs/f2fs/segment.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/f2fs/segment.c b/fs/f2fs/segment.c
> index 066b7cf813d7..5499f20d6428 100644
> --- a/fs/f2fs/segment.c
> +++ b/fs/f2fs/segment.c
> @@ -4051,8 +4051,18 @@ int f2fs_allocate_data_block(struct f2fs_sb_info *sbi,
>  			stat_inc_seg_type(sbi, curseg);
>  		}
>  
> -		if (ret)
> +		if (ret) {
> +			/*
> +			 * SIT has already been updated above, stop checkpoint
> +			 * so that the inconsistent SIT won't be persisted.
> +			 * Most failures have stopped checkpoint already,
> +			 * except pinned allocation failure.
> +			 */
> +			if (!f2fs_cp_error(sbi))
> +				f2fs_stop_checkpoint(sbi, false,
> +						     STOP_CP_REASON_NO_SEGMENT);

For fallocate() path on pinfile, for enospc case, shouldn't we return error
number directly? rather than stop checkpoint?

Thanks,

>  			goto out_err;
> +		}
>  	}
>  
>  skip_new_segment:



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
