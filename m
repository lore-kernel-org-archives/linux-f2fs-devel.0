Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3482A606A32D
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Kfju23fx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=j7XEubct;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=TzdMFatf;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYWUTIQI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/bQJMSXP4gyyJhy0ClwrbKMzUK0OfHondVh9MYIO8sw=; b=Kfju23fxxmhCHu
	lKKfVBGi2q6bged/j1S8kTDj2QfsrAtFYUuORBDo2MXMlwvYFIDrH603iBaNlcMvvAeHe9lYQ+5Dv
	/g7B4qUz6OMo5sdO4UNzG2P5wx/h/rhCFVP4qsOgt0yhJLDTrk89i3DdODIWWEKvpSITv/HlvH0ey
	5lo=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbG3J-000000000sA-3bPa;
	Wed, 09 Dec 2026 11:41:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbG3I-000000000ry-2QaW
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 11:41:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OAvq/vjDlVpHD4TUwPTPTbkgJbPOy4RLlqgBeAAJPSs=; b=j7XEubctPCmabbYD7fjlo5Zeqc
 SMX0hWvgH/IcxtBfk9wL285Lq7MvHzYsKe3sxjCx8MGlTzutH35Uy8R2itijj+Rxn2tNNMyAyjeFy
 IAb5rvQ04AYuyTc8oFowjBlYL1tXA1x92vSyRCcnsxVVgz2aDq2XBx5pBfNSj0OALxMI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OAvq/vjDlVpHD4TUwPTPTbkgJbPOy4RLlqgBeAAJPSs=; b=TzdMFatfbwbN7MgrM/CUz+DaQ9
 BDHDqH3fjzjsDHcoiEkHXpq+4fLMBiMFWBa72XFwDCPXxAqYs+ertTxj8bB13Kk3Seh+b3/i+ruhz
 6uK18Zcu3mAYaPvODsPnIqwXhO+6+0HaLnTEBCec+YfOTJCAYF3YF/XOrxb3Xjy/RQzA=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbG3H-000000008EG-0ZKC
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 11:41:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C5F9A403D6;
 Wed,  9 Dec 2026 11:41:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AFBB1F00A06;
 Wed,  9 Dec 2026 11:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796816493;
 bh=OAvq/vjDlVpHD4TUwPTPTbkgJbPOy4RLlqgBeAAJPSs=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=KYWUTIQIUwZsOjpphRM4+rzgLzC3RHE4VS6FhYYGYMkdPdCqF34y4JskDGvnXw0sH
 620hsvxVEDtBW2Xi6fA6QyyzG2lOmuSs6UqYCdwgKR4XlVxsYyZ58jC+tdu/5cPrIL
 yEqDiAAyERW0wrokAPINnRtE35Ueq0uWaaX4egGsH0k+63YqAsj6vxSilUQfVoFZYO
 X/5poeE8cuS8gRH+T19AwI0X6UAMtcbUIxBO7kBtOzCDgarfxqOc1AfpFXqJf2tNa7
 wY7skfEiW4/9lMuf1xUojeza7N0nMiVplBUB+6ZWauZ+9Z9QF41JfWjiF8put1vlyL
 ZszmqVJGVmGIA==
Message-ID: <e7158a7e-f46a-494c-857f-4a86e3690efd@kernel.org>
Date: Wed, 9 Dec 2026 19:41:31 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Yangyang Zang <zangyangyang66@gmail.com>,
 linux-f2fs-devel@lists.sourceforge.net
References: <20261022061352.2590882-1-zangyangyang1@xiaomi.com>
Content-Language: en-US
In-Reply-To: <20261022061352.2590882-1-zangyangyang1@xiaomi.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbG3H-000000008EG-0ZKC
Subject: Re: [f2fs-dev] [PATCH] f2fs: fix unsigned underflow in
 has_enough_free_blks()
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
Cc: Yangyang Zang <zangyangyang1@xiaomi.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/22/26 14:13, Yangyang Zang wrote:
> has_enough_free_blks() checks the filesystem has enough free blocks
> by computing
> 
>     avail_user_block_count(sbi) - valid_user_blocks(sbi)
> 
> Both operands are unsigned, so when avail_user_block_count is less
> than valid_user_blocks the subtraction wraps around to a large
> positive value and the function incorrectly reports that enough free
> blocks are available.
> 
> Replace the subtraction with a direct comparison so the check stays
> correct regardless of which operand is larger.
> 

Cc: stable@vger.kernel.org

> Fixes: 84b5bb8bf0f6 (f2fs: modify f2fs_is_checkpoint_ready logic to allow more data to be written with the CP disable)
> Signed-off-by: Yangyang Zang <zangyangyang1@xiaomi.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
