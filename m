Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB69606A323
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  2 Dec 2026 01:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=j4JerLrF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Zgr9MPl4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WxBroMAm;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0VtID/M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fW2MQsLu671SsvAw2YywKwD1Bsr9wPsoVRmSZ91SWts=; b=j4JerLrF99nact
	U+BJpejQtTrkPZ99iwZpHDh1olmDOZCJZy7cyGOZKvNpl+a4orWO7svOaOQut3K26a4UOFGwkS65L
	/5uBBNk+8jSMW4l8eWa5ebCcZNhdHcSeSPQcThpMgxI5njZ44tJXjGA4FUDEZ1USSIdJziy3Ae6Zp
	PjU=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xYZKn-000000006or-0AcD;
	Wed, 02 Dec 2026 01:40:37 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xYZKm-000000006ol-0H0I
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 01:40:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jq7KbQM2vgWFT8Mi/wCi9pDqMm9OQUo9KvUDLhzG+2E=; b=Zgr9MPl4Kkmuf6ERHOaixYkkPB
 zs6/g+CNP/eW+BAIiJXlGx2DWJrJo7DaOyG4x0MEYTqNiG7ikLClNflfq1wjc1/S9b8qzJejclibS
 Bqr70fRlFGPpUM7bWNDlk7zN2AocaE69Dev0Rzsv5RJ04Hme5u2Ww3pHSYUPc9Zp+ams=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jq7KbQM2vgWFT8Mi/wCi9pDqMm9OQUo9KvUDLhzG+2E=; b=WxBroMAmI0O5a22ExNIO4zdivv
 Dn0/v6bjpmtm6NMgmAfnbQi3KIYVqLXdfVXkoZ18IZX8FEJnDRJk8Ec+dA+81vG0sLVn+arMmtpMq
 syw8Y68RhEu/zqfbnfpUJutETxuyDkrfgYYXB2pY3zOktt3ahZb7UyXjY27hGGquc2oM=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYZKl-000000006IZ-2DNH
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 01:40:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F2957432AF;
 Wed,  2 Dec 2026 01:40:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD0FF1F00A2B;
 Wed,  2 Dec 2026 01:40:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796175629;
 bh=jq7KbQM2vgWFT8Mi/wCi9pDqMm9OQUo9KvUDLhzG+2E=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=B0VtID/Mr3atdSHD85QxrIfTc3MzqlzP4Atn5oEUqj02yDr2+2Hcue2zmy1lpu6VB
 AqRrJhuzt4fReTmXAGnNoJUADJ/4F6u2QtJtUx56edkVHCKgrEpP50+PaOxf8Hy6AL
 +ValCOl8/z82RDV/7Jo7vOA3jaLN8i8N4sMQV3/FywISCc3+NJlpVkffc8iP7FLKfa
 yxM7DETYstcPiBH+PkmlIOh2/w2twHIdTnIhtc6gxrIBk6gtPX5dJzxu+9Fz1ym3G9
 ijHizgjxBXIJl5aXKk7ohzhqcpooXA7MGTPayCOUCBIBCIiOXkmgK9jYGz1qbpRZ/t
 A2AdlwzyHRljw==
Message-ID: <81d32e17-80f3-4792-8ef8-430d9b62867a@kernel.org>
Date: Wed, 2 Dec 2026 09:40:27 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Daeho Jeong <daeho43@gmail.com>, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, kernel-team@android.com
References: <20261201171944.3919669-1-daeho43@gmail.com>
Content-Language: en-US
In-Reply-To: <20261201171944.3919669-1-daeho43@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xYZKl-000000006IZ-2DNH
Subject: Re: [f2fs-dev] [PATCH v2] f2fs: cover the checkpoint of device
 aliasing ioctls with gc_lock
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

On 12/2/26 01:19, Daeho Jeong wrote:
> From: Daeho Jeong <daehojeong@google.com>
> 
> f2fs_ioc_reserve_dev_alias() and f2fs_ioc_release_dev_alias() write the
> checkpoint at their end after they released gc_lock. All the other
> callers of f2fs_write_checkpoint() on a mounted filesystem hold gc_lock,
> so only these two checkpoints can run while another task holds gc_lock.
> 
> f2fs_ioc_reserve_dev_alias() is such a task: it moves the cursegs out of
> the range of the alias device with gc_lock held, before it takes
> f2fs_lock_op(). do_checkpoint() copies the positions of the cursegs into
> the checkpoint first and writes their summaries later. If the checkpoint
> of another alias ioctl is in progress and a curseg is moved in between,
> the checkpoint does not match it.
> 
> Hold gc_lock for the checkpoint in both ioctls, as the other callers do.
> 
> Test: two alias files, with a debug patch which makes do_checkpoint()
> of the release ioctl sleep after it copied the curseg positions. A
> reserve ioctl on the other alias file moved the warm data curseg during
> that sleep, and the checkpoint recorded the segment the curseg had left.
> With this patch, the reserve ioctl waits for the checkpoint and moves
> the curseg after it.
> 
> Fixes: eae3faf210bd ("f2fs: support dynamic reserve/release for device aliasing")
> Cc: stable@vger.kernel.org
> Suggested-by: Chao Yu <chao@kernel.org>
> Signed-off-by: Daeho Jeong <daehojeong@google.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
