Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720C9606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Tue,  1 Dec 2026 04:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kju2a32l;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=NIrdNg09;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=nUANa4MJ;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hbAemNAn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ic5pDDrgNjMNpsa+YG5SU3soLaPICgi3nk6xnGUU6W4=; b=kju2a32lLipaUk
	Gxl7cF86qD2E7Q2LWL7yUDnsfeMEgf2fzA/L6c182yOtSV/x3En+fRJKDHoSiXDDJU98w5wDw9ezY
	juMkj80WclztfBNxW4GtfXp9SGWav7xWHfHgG6+SYt43IeQNnQ2Nzg07PLfS/srBMeUx04JeNs6ut
	INA=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xYFXP-000000001Q3-3uNZ;
	Tue, 01 Dec 2026 04:32:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xYFXL-000000001Pd-0wMO
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 04:32:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fSg0ciY74p8B1zfqOC4VI55KAx80Jv5Mc3s8OdCAUD4=; b=NIrdNg09A3AsaS/VPL4HSiPyK/
 /LxB4L+oPZdiJ0DWos3DcFIU/xxvhRjpok9ylifBPYAxRqR+lZBKsRAfbH3hyxMggpwUnY3r90OoN
 pCv0b3SUA/h3wjtnZ68IDE9jl5+o+ubdsyDuZAELiqh66igPWeFNoH8XQNWB85e1V0f0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fSg0ciY74p8B1zfqOC4VI55KAx80Jv5Mc3s8OdCAUD4=; b=nUANa4MJOYxDeR0lzB6hOZBoSt
 755XK+yL0n4Pet80SjpDMxt8AACZXmwRIOcmIduv/7Nc+s/qmpTo1oLBEIP4EVZPX3OzCyRgdOdHT
 M7cMtBtZ1NFZzbIu4m2Z4hG9G2y88EBstaPBpmZpED4vwDGmw2SUjtIbZJqfMUadKPzc=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYFXJ-000000003Vn-3B1Z
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 04:32:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5DF864092F;
 Tue,  1 Dec 2026 04:32:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12DC51F00897;
 Tue,  1 Dec 2026 04:32:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796099528;
 bh=fSg0ciY74p8B1zfqOC4VI55KAx80Jv5Mc3s8OdCAUD4=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=hbAemNAnPIUf1bD7LQc4gsZTC7UyXJuVAI6LRZW9kM5Hv/eYKtMxepmH/gbvGU0TH
 EpI0GFKxQR3D+wxQPH6E/YgUAruaZIgSk3RjjEwFpbkY0xoALVTnr0dir/JeU4vE09
 2GhCNFpu/+w+4muK3YHyhrQ6Fu0YksBC+XcraVhq30vji58UU20XJjuprtAlLE1GKH
 LWW4rXCdbPhi1sZpx9A9pxIFyIWWePjYUUGah+0WeJwuqFHxgnRVwA0TYJ/gnTwI6l
 bUFsB9R7pE7K5oHkXlBNukYHF8Ye5f3YOkqkch97eYtlGcBC8JGtY/5GYlr+jicPfs
 PKtzo0Q+YHGqw==
Message-ID: <bc777fc6-b6d1-4f57-b259-3cd336534c57@kernel.org>
Date: Tue, 1 Dec 2026 12:32:05 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Daeho Jeong <daeho43@gmail.com>, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, kernel-team@android.com
References: <20261116000019.2299222-1-daeho43@gmail.com>
Content-Language: en-US
In-Reply-To: <20261116000019.2299222-1-daeho43@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xYFXJ-000000003Vn-3B1Z
Subject: Re: [f2fs-dev] [PATCH] f2fs: block checkpoint before moving cursegs
 for device aliasing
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
Cc: Daeho Jeong <daehojeong@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/16/26 08:00, Daeho Jeong wrote:
> From: Daeho Jeong <daehojeong@google.com>
> 
> f2fs_ioc_reserve_dev_alias() moves the cursegs out of the range of the
> alias device with gc_lock only, before it takes f2fs_lock_op(). gc_lock
> does not keep every checkpoint away: f2fs_ioc_reserve_dev_alias() and
> f2fs_ioc_release_dev_alias() write the checkpoint at their end after they
> released gc_lock. So the cursegs can be moved while a checkpoint of
> another alias ioctl is in progress.

Oh, why we not cover f2fs_write_checkpoint() w/ gc_lock like we do for other
cases? should we fix this first?

Thanks,

> 
> do_checkpoint() copies the positions of the cursegs into the checkpoint
> first and writes their summaries later. If a curseg is moved in between,
> the checkpoint does not match it. Commit b4b10061ef98 ("f2fs: refactor
> resize_fs to avoid meta updates in progress") fixed the same problem in
> f2fs_resize_fs() by taking f2fs_lock_op() before the cursegs are moved.
> 
> Do the same here. Take f2fs_lock_op() first, and then move the cursegs.
> 
> Test: two alias files, with a debug patch which makes do_checkpoint()
> of the release ioctl sleep after it copied the curseg positions. A
> reserve ioctl on the other alias file moved the warm data curseg during
> that sleep, and the checkpoint recorded the segment the curseg had left.
> With this patch, the curseg is moved after the checkpoint is done.
> 
> Fixes: eae3faf210bd ("f2fs: support dynamic reserve/release for device aliasing")
> Cc: stable@vger.kernel.org
> Signed-off-by: Daeho Jeong <daehojeong@google.com>
> ---
>  fs/f2fs/file.c | 17 ++++++++++-------
>  1 file changed, 10 insertions(+), 7 deletions(-)
> 
> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> index 05061254c3b2..75c51b3a4118 100644
> --- a/fs/f2fs/file.c
> +++ b/fs/f2fs/file.c
> @@ -3905,13 +3905,7 @@ static int f2fs_ioc_reserve_dev_alias(struct file *filp)
>  	/* Reset the victim information to prevent GC from targeting the range */
>  	f2fs_reset_gc_victim_resource(sbi, start, end);
>  
> -	/* Move out cursegs from the target range */
> -	for (type = CURSEG_HOT_DATA; type < NR_CURSEG_PERSIST_TYPE; type++) {
> -		err = f2fs_allocate_segment_for_resize(sbi, type, start, end);
> -		if (err)
> -			goto out_gc_unlock;
> -	}
> -
> +	/* stop CP before moving cursegs, as f2fs_resize_fs() does */
>  	f2fs_lock_op(sbi, &lc);
>  
>  	if (unlikely(is_sbi_flag_set(sbi, SBI_CP_DISABLED))) {
> @@ -3920,6 +3914,15 @@ static int f2fs_ioc_reserve_dev_alias(struct file *filp)
>  		goto out_gc_unlock;
>  	}
>  
> +	/* Move out cursegs from the target range */
> +	for (type = CURSEG_HOT_DATA; type < NR_CURSEG_PERSIST_TYPE; type++) {
> +		err = f2fs_allocate_segment_for_resize(sbi, type, start, end);
> +		if (err) {
> +			f2fs_unlock_op(sbi, &lc);
> +			goto out_gc_unlock;
> +		}
> +	}
> +
>  	/* do GC to move out valid blocks in the range all at once! */
>  	err = f2fs_gc_range(sbi, start, end, false, 0, false);
>  	if (err) {



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
