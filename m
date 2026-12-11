Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBBC7606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:20:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=A3HhGq8/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Rnlj2ppd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Il2b0F9+;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1uRnOiP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n+jXfEHpCDxLDsMD9BHMG+9xCRglcv+DbNhc/JPhOh8=; b=A3HhGq8/MPlJso
	4otH2EkWXDmpbgo6OGINFTxPEHSArdfVvRLcxCzaR7G8RLS9n0jAvhmLC66ce1Huxt66bi/NzuvHO
	r8W50bkKdZncosIMSBQBKRRGGi171bq9mwtFDQ1/Kay8zwKFputbgsDIG/qk/ID9RPOWvePf91ZSx
	4kk=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbuvy-000000007J1-23dN;
	Fri, 11 Dec 2026 07:20:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xbuvn-000000007GY-2oL2
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2W2GblK13TRha9QIdbPkr+2a3Nu0R59j19359X1tSDI=; b=Rnlj2ppda4G9RGeGIt8KyExTjo
 3pMELcmPvMkzOLtzDq8iGNne9iviIPrV1xGq/cY+fKSUKLlhEMrMK/kJJyjvh1FVIsYBYOf76yCgI
 AeuyiDEX34c2zHrEyBfD5/2sHCqOPSKgL/gI9ROO6C+EDGeZpRVQALvsa9sipnJY830A=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2W2GblK13TRha9QIdbPkr+2a3Nu0R59j19359X1tSDI=; b=Il2b0F9+8jT1dbKI6RqmBNB0tB
 NagbJmzOQzvZgdvpuqZ9EPei8yjOysK2KactsfzC+UsN00kKZ0+zKPAB8/k6fibF6rLPMHv1RfDdD
 kTNYF5x1yVZ7lrOtslwpWnlXb/I46ZfBPhYM49DoxP+bpBtBIGrSt0agT8o8reW5RF0Y=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbuvl-000000003Wc-0WZ6
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0B1F4459A5;
 Fri, 11 Dec 2026 07:20:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E044C1F0093B;
 Fri, 11 Dec 2026 07:20:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973636;
 bh=2W2GblK13TRha9QIdbPkr+2a3Nu0R59j19359X1tSDI=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=Q1uRnOiPDc1jswagrKdTgaowTmIsbChBHIYNeaMu1D4/xgs0A2xjLoYSsWppi4VSj
 6kE/8UUSVPio/SlqiyiAfiHDuxC16/wyxr4FKeAVt337Pg0fBpKqvUEFk3Fq7gtaZa
 xVVHzp/UybYneJlY+aahiXvvW1MjqFJNn6EZs4Z6QHoro5T7NwnMXr4mtwnP3OAHTo
 2g4T+/PKNyNQifnNtQNUStI1TSMSr2t/0jZzd5Hbx3oNZn4KI36uBPnS7+o7BKg6hG
 FitQWG88QF+RNa2pNBP2fbwKCbCF1M0AcyOIoc5EAZVgi6MZLxQC//csaQIqJ7c+DM
 K+H6suD+hNVcw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 D3BB8380044D; Fri, 11 Dec 2026 07:20:36 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179697363539.4142832.15933189603361923739.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:35 +0000
References: <20261202-f2fs-error-remove-folio-v1-1-645aef601439@gmail.com>
In-Reply-To: <20261202-f2fs-error-remove-folio-v1-1-645aef601439@gmail.com>
To: Kurt Lin <lylin1023@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbuvl-000000003Wc-0WZ6
Subject: Re: [f2fs-dev] [PATCH] f2fs: let memory-failure remove poisoned
 page-cache folios
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: patchwork-bot+f2fs--- via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: patchwork-bot+f2fs@kernel.org
Cc: linmiaohe@huawei.com, linux-kernel@vger.kernel.org, nao.horiguchi@gmail.com,
 linux-f2fs-devel@lists.sourceforge.net, linux-mm@kvack.org, jaegeuk@kernel.org,
 akpm@linux-foundation.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Wed, 02 Dec 2026 01:15:45 +0800 you wrote:
> f2fs_dblock_aops has no ->error_remove_folio(). memory_failure() then
> falls back to mapping_evict_folio(), which cannot remove a dirty folio.
> So when a dirty f2fs page-cache page is hard-poisoned, recovery fails:
> 
>   Memory failure: 0x6289: Failed to invalidate
>   Memory failure: 0x6289: recovery action for dirty LRU page: Failed
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: let memory-failure remove poisoned page-cache folios
    https://git.kernel.org/jaegeuk/f2fs/c/108bb79359fa

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
