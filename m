Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE8E606A338
	for <linux-f2fs-devel@archiver.kernel.org>; Thu,  3 Dec 2026 23:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HcaTQjVS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=bgbtbuaw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=BSA33PXN;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WGEgletL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rANN6J1iyRbXCzpwAc3mjCL0v8136Ey6wnW2DpShrDI=; b=HcaTQjVSwx48lq
	4c9ZGkFxC1L8ZDL8Qj03JiF1y0lzqWgX2FSvUlUXBAX3sQUOPOyIlNwKKsB0dVeKG2QwuSLr2wcKy
	abjNBf2SzhsYbHWZIGAqR9a54u5O5Q+RHRnR3EPHZfD6eFs7puKPAp6rDniZG/xpVU9+1SJJd0PN+
	Hsw=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZG6B-000000001IB-1kwB;
	Thu, 03 Dec 2026 23:20:23 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xZG69-000000001Hs-0SGD
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 23:20:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Ml9vgaI7EAR8/UvfZgxwYqGl9s30GUqVsBZQDoptu+0=; b=bgbtbuawX5ChwBdECKRHtJFZ4R
 fUk7CdLKNf/+QcuvnAtDVKgkdKd7J4KzoFLpQ81k56yU6Db3OpXB4m/eWLo2Vv29F8iQPZMhWG/M/
 QQdAsJ6kpRO4i8fm42tXtcgZwYHrKpbENfDGNlhEMeaUn6HIKYMEM8x29QTnp6x15clA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Ml9vgaI7EAR8/UvfZgxwYqGl9s30GUqVsBZQDoptu+0=; b=BSA33PXNofqYp0QeT58Mlz1OFo
 nCRB8kh8dbZ6Jc0k1kLrgbXh+akFFn5AoXMsWa4Z7vYIW5o7oVLh6fnGrFdX68qF7buE2rlAFT5g0
 n/GqwalxAU7YBOktE5ZLiJRd1XBuxJMlwc7JFhKhFif/2neh5PwVprriRhVPUqABpNL8=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZG66-000000005Nb-2JXF
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 23:20:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 43755452E3;
 Thu,  3 Dec 2026 23:20:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29F891F000C2;
 Thu,  3 Dec 2026 23:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796340013;
 bh=Ml9vgaI7EAR8/UvfZgxwYqGl9s30GUqVsBZQDoptu+0=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=WGEgletLljLotgbhHfrUCuHWpx53Vxd2KoiflNjNtpmTTtnrmDO8n0NlSkosIXJCm
 dT1QKl8upUXmDhW6d7vvyMNHVn1NhN1qh8zdvR9QDGiWi7eb84hLZiKMYbHuNcOtw8
 4eWzyz3ZwG2tyoZp67iVYoAE7dEf6dnkyQRLb5FJNxjswo5SIu3qEDgSV8XvqgozQC
 rN5DXqypwh7HLoeGFkaGUCtfQ3ik+iZGNA3ktKJfkP/oDnCEj1rQw/EgRakVVfYQYM
 OGp81/kxGXZ5D2Clw4dKRfq/AkB9U8AQJgv9KLjQBEH64XGn87yxLLk3hsv+o1tRoI
 uBa8bPx/lDetQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 1C952391B141; Thu,  3 Dec 2026 23:20:13 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179634001164.710291.3838589905045635806.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 23:20:11 +0000
References: <20261115213540.2100311-1-daeho43@gmail.com>
In-Reply-To: <20261115213540.2100311-1-daeho43@gmail.com>
To: Daeho Jeong <daeho43@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZG66-000000005Nb-2JXF
Subject: Re: [f2fs-dev] [PATCH] f2fs: write a checkpoint in fsync after the
 warm node log is moved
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
Cc: daehojeong@google.com, kernel-team@android.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Sun, 15 Nov 2026 13:35:40 -0800 you wrote:
> From: Daeho Jeong <daehojeong@google.com>
> 
> Roll-forward recovery finds fsynced node blocks by following the chain in
> the warm node log. It starts from the next free block of the log recorded
> in the last checkpoint, and each node block has the address of the next
> one in its footer. f2fs_allocate_data_block() fills the footer after it
> moves the log to a new segment, so the chain is kept when a segment is
> full.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: write a checkpoint in fsync after the warm node log is moved
    https://git.kernel.org/jaegeuk/f2fs/c/71cfc1de1a80

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
