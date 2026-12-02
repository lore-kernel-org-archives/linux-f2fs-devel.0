Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35283606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  2 Dec 2026 01:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=iziZVYXd;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=THL0EGEo;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=IRpd0y+f;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHWozIVl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8ccUrKMBMolxgp+QUCpgsi2DnjXfxqQbJebvb0ZGIYA=; b=iziZVYXd2X05OV
	WpH4ggocafSucpHgzKGebNxZjhTqcoHJBKjMFjc5B4UhRj97Lj+LfJdFk9pKFqsVoNWwzHq2FmNN0
	s8M4xNtBa6O4l/LsSPcPWsxrxbCzTtSfhFCtRgTJ1BYDSwg2LQ22zjGFjR6Wl4vkRL33URcUGRbPJ
	hbs=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xYZMg-000000001EZ-3xna;
	Wed, 02 Dec 2026 01:42:34 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xYZMf-000000001ER-0xWN
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 01:42:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+FxIMvA5FD8x/RtKoQbzf3t47j7s1zGaWjn5YTxfB5Y=; b=THL0EGEomJjnfCOUXh14eejyf/
 6mI45S9uYmrnZPeOz2vMixXAR62Mhq04bdP7+FZAk8O3S2mdNwfVoKclkNltdcw/soQnHpDzQA+Y6
 yscStzcZ6RdJ6INllvgfIw8qTCgodM/7V6XDcgPE/aG7CpiafsYhfake3zxTxlTklZEY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+FxIMvA5FD8x/RtKoQbzf3t47j7s1zGaWjn5YTxfB5Y=; b=IRpd0y+fw2l0FwjEqky6uLlH3N
 ZBjLE/US8fXXd91iHF8fv5y5R6tF/zHsCdFCg1TkkJ9ueloIe+jQ1BrdPl8TDvXMNrDZmDpAXJWln
 gffsUwnBLL+RdxOGu1EKnhgT/3DK7mi6SSjkqYj8EWmSLtrDV85UFDHizEKzfPOdmTcE=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYZMd-000000002sl-3qvr
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 01:42:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 45EA660E1D;
 Wed,  2 Dec 2026 01:42:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8AB21F000C1;
 Wed,  2 Dec 2026 01:42:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796175746;
 bh=+FxIMvA5FD8x/RtKoQbzf3t47j7s1zGaWjn5YTxfB5Y=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=kHWozIVlvQ+SK5vt7USNckD06fDTQYJrfG0kbU7d3qmRKbTvtEZD4Lo8iH0KQTXLe
 tZrFIyjBKs3N0Kz5JPpyzCOGmjNQ57pU6wC8ecVFAOdRAjYebIJa5+laMGmrznEVMz
 sYDoG1Z9VY+5A9mo7wXaQkuHHzk7VO5F3adhy0oX41C/0+TuUzAiYy5AvX/m1wUOIm
 nmO3dGwO+cwzMfvBlejCeIwa5wTOlmwFPWRSIadJm1uzrjhkwED6Zxsb5551lXSaVV
 sVI/sNWvWFbCjI8AzlixeCHGsbHzi7o3MnTXIosQVKfUOIJ9xuiNgNzcacd1NHPMDF
 4mS2cb1BWoxrw==
Message-ID: <fe72530a-bda9-49b3-8a80-fcbf1bd56dc4@kernel.org>
Date: Wed, 2 Dec 2026 09:42:23 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Daeho Jeong <daeho43@gmail.com>, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, kernel-team@android.com
References: <20261201183649.4162618-1-daeho43@gmail.com>
Content-Language: en-US
In-Reply-To: <20261201183649.4162618-1-daeho43@gmail.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYZMd-000000002sl-3qvr
Subject: Re: [f2fs-dev] [PATCH v2] f2fs: don't run out of free sections in
 the dry run of resize_fs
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 02:36, Daeho Jeong wrote:
> From: Daeho Jeong <daehojeong@google.com>
> 
> f2fs_resize_fs() migrates the blocks in the range to be shrunk in a dry
> run before freeze_super(). Checkpoint is blocked there to protect
> MAIN_SECS, so the space freed in the meantime can't be reused, while GC
> and other writers keep using free sections in the remaining area. On a
> busy filesystem, free sections can run out and we hit the below.
> 
>  kernel BUG at fs/f2fs/segment.c:3020!
>  Call trace:
>   new_curseg+0x9dc/0xa50
>   f2fs_allocate_data_block+0xa2c/0xcb8
>   do_write_block+0xd4/0x2b4
>   f2fs_outplace_write_data+0x78/0xcc
>   f2fs_do_write_data_page+0x564/0x69c
>   do_garbage_collect+0x1668/0x21ec
>   f2fs_gc_range+0x274/0x41c
>   free_segment_range+0x290/0x33c
>   f2fs_resize_fs+0x200/0x530
> 
> Without CONFIG_F2FS_CHECK_FS, checkpoint is stopped by
> STOP_CP_REASON_NO_SEGMENT instead, and writes fail with -EIO.
> 
> Stop the dry run before free sections run out. To migrate as much as
> possible before freeze_super(), write a checkpoint before the dry run,
> and repeat them as long as the valid blocks in the range decrease. As
> gc_lock is held meanwhile and keeps other checkpoints waiting, don't
> start another round after 5 seconds. The rest, if any, is migrated after
> freeze_super() as before, where no one else allocates blocks.
> 
> Shrinking a 4GB filesystem down to 4MB of free space with two writers
> running hit the BUG in 5 of 12 runs on a 4KB page kernel, and in none of
> 6 runs with this patch.
> 
> Fixes: b4b10061ef98 ("f2fs: refactor resize_fs to avoid meta updates in progress")
> Cc: stable@vger.kernel.org
> Signed-off-by: Daeho Jeong <daehojeong@google.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
