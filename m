Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68734606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZsWjq/K3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gD4cW7io;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Mk75eXel;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzvMlKhM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ug5ut12WAL/e89Sq5Qo61ATpWnZQfmVq7SCOpRwOkts=; b=ZsWjq/K38UY/yQ
	Rlc9XHdIVm/8y7oyPWdCKFkX9vs3Nh0xwdsVjV+M4KTTrE51Yc/v2tnDciCzlIXN0M8c9QEJOwTBx
	KsRqfMDmSRjWHTmeBHVX7KYCyuTQ+nieNtJU/9j4kqeF7RAouNyP59ZR7P+waKbZciJ6luqvPeB5J
	gKc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbFyl-0000000049y-1owE;
	Wed, 09 Dec 2026 11:36:59 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbFyk-0000000049s-0Yvi
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 11:36:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ciDEnZhXUl+EISRTr1zXL53Vg0QjrH8MR+i94L+94YY=; b=gD4cW7iojzKanTcZrso+tKum0Y
 xprs6T96mb0MU/76PeW3cimF2L03x/C+Jd5aAdi2CYlUiCNRuR/RBAEhDlQvJBJY2UhiMoNIAzjhA
 gNdnZaRWb1mgoPX932dUNnIiV4vMnO+3GZFuMbgyzVCT+22l7jc3C2bFIPnJjEEjmpdE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ciDEnZhXUl+EISRTr1zXL53Vg0QjrH8MR+i94L+94YY=; b=Mk75eXelFq/nQ/8LL9whFYUvMO
 nveD94AUbD0FlQFZS6paMy/p5IAdXq2G25fZ4SqFs41gM7EONmzqcdv8R5GqfYMtaFNyChPQfjMt5
 B/f7Y1vS9Zf5eCiwCm5kxOgSVVRmexDp3VQjAvXrtz6a4Kr1MP+iyidAm1d8rsS38e9o=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbFyj-000000001e0-21Sc
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 11:36:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1FDA0448A5;
 Wed,  9 Dec 2026 11:36:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96F891F00A04;
 Wed,  9 Dec 2026 11:36:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796816212;
 bh=ciDEnZhXUl+EISRTr1zXL53Vg0QjrH8MR+i94L+94YY=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=SzvMlKhMgOjG+Uayx1Wl6HOICgPEyzW30qvHn+UyvcWbaLG2Pw9Bmg5+yxuchinEK
 BQvxjjix6Ov4rZinwx+mIWbNInB4KBj7G9hdpyesoxdIHcuUikE//dMJL2AFXn1GZf
 AV89WDpjVs6xHszUljfsItPiU+r3AoQs0SJHS/4yKZsf9cvqHqQns5s0LqemB59Yn+
 cusORT1oT9dJfu7KYsfSRf1cCwPlI8rNySwkMsC6qYrXhaHVUHBj44pkOKETJvqiRF
 V0t7bt9TE948ZXU7D3gw/Ul/d8tNYz7riZ1lyp4mxNcHfk0aLP3Gcb4gvBXCowDdgr
 rvWhDijG4iGOQ==
Message-ID: <fd54bc61-e41e-424c-a8ab-15eb08e5255e@kernel.org>
Date: Wed, 9 Dec 2026 19:36:48 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Kirill Vanzha <vanzha.kirill@gmail.com>, jaegeuk@kernel.org
References: <20261130170615.150247-2-vanzha.kirill@gmail.com>
Content-Language: en-US
In-Reply-To: <20261130170615.150247-2-vanzha.kirill@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbFyj-000000001e0-21Sc
Subject: Re: [f2fs-dev] [PATCH] f2fs: flush s_error_work on early mount
 failures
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
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 stable@vger.kernel.org, frank.li@vivo.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-23.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 01:06, Kirill Vanzha wrote:
> f2fs_fill_super() initializes s_error_work early, but the only
> flush_work() on the mount failure paths sits at the stop_ckpt_thread
> label.  Failure exits that jump to labels located after it in source
> order skip the flush while still freeing raw_super and sbi, a pending
> f2fs_record_error_work() can run afterwards and touch freed memory.
> 
> A crafted image with a single-segment checkpoint area and zero-length
> SIT/NAT/SSA areas passes sanity_check_area_boundary(), which makes
> main_blkaddr == cp_blkaddr + 512.  f2fs_get_valid_checkpoint() then
> reads checkpoint pack 2 at cp_blkaddr + 512,
> f2fs_is_valid_blkaddr(META_GENERIC) rejects the address and calls
> f2fs_handle_error(ERROR_INVALID_BLKADDR), which schedules
> s_error_work.  Both checkpoint packs are unusable, the mount fails
> with -EFSCORRUPTED, and the cleanup frees raw_super/sbi with the work
> still queued.
> 
> Flush s_error_work at free_sb_buf before raw_super and sbi are freed.
> Also move INIT_WORK() above read_raw_super_block(), the
> sb_set_blocksize() failure path jumps to free_sb_buf before the
> current INIT_WORK() site flushing a never-initialized work.  On these
> early failure paths no background threads are running and the error
> worker does not requeue itself, so a plain flush_work() is sufficient
> and preserves pending error recording.
> 
> Found by Linux Verification Center (linuxtesting.org) with Syzkaller.
> 
> Fixes: ca8b201f2854 ("f2fs: fix to avoid potential deadlock")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kirill Vanzha <vanzha.kirill@gmail.com>
> ---
> The patch is based on the bugfix/common branch of the f2fs development
> tree:
> https://git.kernel.org/pub/scm/linux/kernel/git/chao/linux.git/log/?h=bugfix/common
>  fs/f2fs/super.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
> index 0cbcc1bc9c42..e300e5445641 100644
> --- a/fs/f2fs/super.c
> +++ b/fs/f2fs/super.c
> @@ -5245,6 +5245,7 @@ static int f2fs_fill_super(struct super_block *sb, struct fs_context *fc)
>  	init_f2fs_rwsem(&sbi->quota_sem);
>  	init_waitqueue_head(&sbi->cp_wait);
>  	spin_lock_init(&sbi->error_lock);
> +	INIT_WORK(&sbi->s_error_work, f2fs_record_error_work);
>  
>  	for (i = 0; i < NR_INODE_TYPE; i++) {
>  		INIT_LIST_HEAD(&sbi->inode_list[i]);
> @@ -5268,7 +5269,6 @@ static int f2fs_fill_super(struct super_block *sb, struct fs_context *fc)
>  		goto free_sb_buf;
>  	}
>  
> -	INIT_WORK(&sbi->s_error_work, f2fs_record_error_work);
>  	memcpy(sbi->errors, raw_super->s_errors, MAX_F2FS_ERRORS);
>  	memcpy(sbi->stop_reason, raw_super->s_stop_reason, MAX_STOP_REASON);
>  
> @@ -5702,6 +5702,12 @@ static int f2fs_fill_super(struct super_block *sb, struct fs_context *fc)
>  	/* no need to free dummy_enc_policy, we just keep it in ctx when failed */
>  	swap(F2FS_CTX_INFO(ctx).dummy_enc_policy, F2FS_OPTION(sbi).dummy_enc_policy);

Hi,

     stop_ckpt_thread:
         f2fs_stop_ckpt_thread(sbi);
    -    /* flush s_error_work before sbi destroy */
    -    flush_work(&sbi->s_error_work);
         f2fs_destroy_wq(sbi);
     free_devices:
    +    /*
    +     * f2fs_record_error_work() may access sbi->devs via
    +     * f2fs_hw_is_readonly(), so flush s_error_work before
    +     * destroying the device list.
    +     */
    +    flush_work(&sbi->s_error_work);
         destroy_device_list(sbi);

We should relocate flush_work() right after free_devices label, because if enqueue item
in the work, and goto free_devices label and call destroy_device_list(sbi), then sbi->s_ndev
is still old value (maybe 2), but sbi->devs is freed. Then it can be used in below path:

- f2fs_record_error_work
 - f2fs_commit_super
  - f2fs_hw_is_readonly
   - bdev_read_only(FDEV(i).bdev)  ---> FDEV(i) is freed.

If we goto free_compress_cache label or later labels, it should be safe, becuase sbi->s_ndev
is 0 by default.

Thanks,

>  free_sb_buf:
> +	/*
> +	 * s_error_work may be scheduled on early error paths that bypass
> +	 * stop_ckpt_thread's flush, make sure it is flushed before
> +	 * freeing raw_super
> +	 */
> +	flush_work(&sbi->s_error_work);
>  	kfree(raw_super);
>  free_sbi:
>  #ifdef CONFIG_DEBUG_LOCK_ALLOC



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
