Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F3BB606A334
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bl6UAdAJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ISaqBwuo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=GSF/tu3U;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BIt6DhYb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pVQzcGF5n2YrPMR/GCsJz4gYUj+wqtkpw0v3do3AawI=; b=bl6UAdAJY7d2xB
	Xnu/L9sbHNVq0fp8VmxEQnTFbI2FynMBn/jQHY55xE0Y0Kdc7qDor8mJmlnPSgVWUGGk5FdxAvzxY
	+2kdYcCxbZz8rVxK0zwO2zuXoyPLPfXIPLSleiazo8faiCdYWlWriVY4wc30DFPeP+rN75njDrZeH
	QJ0=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbuva-000000007Au-2cMI;
	Fri, 11 Dec 2026 07:20:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xbuvV-000000007AR-2E77
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cZisw8VfbZIuA0DQX6P2snlBvAOOeA9ash0zIyZWvoU=; b=ISaqBwuoHNJiaxllF01t00r37m
 Sziejaws+z266e5ou5xEzy04KhrtwLARyO+0b9F6T5SGqLes/bbQ8RchsmO+X03hOZm8F+JUl2260
 /eATsZ9Gh1ehWOXJZ8gwtEUbMjURrrVBUgawUYBVH97IJdoRNuMUVzZ+ykyEKGBcdjsQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cZisw8VfbZIuA0DQX6P2snlBvAOOeA9ash0zIyZWvoU=; b=GSF/tu3Uxs3zh4nPZ/51cvyqTX
 SKGl4SV6RjwBsKbxBOLbzNGOYtA4lCw8desTbvYlvIDBPTqlDjEjhdtnkLnhWVp006c96IraNYnv+
 Wvc31PhW6w9ED43qTfbsJy7wkS9QLQEM4nVCKQTe5eys0xNZDY7UfKcHN9tzRVmJAGmw=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbuvU-000000003Vo-0dcL
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9532E612C0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 07:20:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 647941F0093B;
 Fri, 11 Dec 2026 07:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973614;
 bh=cZisw8VfbZIuA0DQX6P2snlBvAOOeA9ash0zIyZWvoU=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=BIt6DhYb1frFcmtbo3LxNwxF4tnSNHmahEMBMXIWRLfDwNbcScPRjoba10iNxL5wW
 T/OLtRqt9GdW7bmJ7mqlTIJecxR/RInGUkowT0Pqdqm1I/Bp/2+Nw+C3HZlZAQaT/X
 3LBloAI5tbpoBJdSaRaRZaMkELgyRY4pWbPSBLmQ+q09+TKLJ5px7vN0l0ryK0QriK
 bTS4bbziapu+SJsURlenMvpiRIDtjW6rcEuKQ41k/wuZphwiWv3SX6qkRyOVbqcZPX
 RGEFSVjenCGblpn/3zXOYaHZ4mjPYeZ1LouaD4Yjk8l2Fi6Cc5MAHY+C1uWLhLwf4S
 UOnnbg3/LeYtg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 5999A380044D; Fri, 11 Dec 2026 07:20:14 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179697361289.4142832.15623385403009255862.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:12 +0000
References: <20261207111801.3397360-6-chao@kernel.org>
In-Reply-To: <20261207111801.3397360-6-chao@kernel.org>
To: Chao Yu <chao@kernel.org>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbuvU-000000003Vo-0dcL
Subject: Re: [f2fs-dev] [PATCH 1/5] f2fs: fix to zero post-EOF data on disk
 in zero_range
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
Cc: jaegeuk@kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Mon,  7 Dec 2026 11:18:02 +0000 you wrote:
> From: Chao Yu <chao@kernel.org>
> 
> Commit fda0c0dcefc2 ("f2fs: do f2fs_zero_post_eof_page for all the time")
> zeros and writes back post-EOF data of the last page when extending i_size
> via truncate, fallocate and write, however, f2fs_zero_range() w/o
> FALLOC_FL_KEEP_SIZE still calls f2fs_zero_post_eof_page() w/
> writeback=false, so it only zeros cached page, then it zeros
> [offset, offset + len) and extends i_size, but [i_size, offset) in the
> last block was never zeroed on disk.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,1/5] f2fs: fix to zero post-EOF data on disk in zero_range
    https://git.kernel.org/jaegeuk/f2fs/c/6e8a9a795301
  - [f2fs-dev,2/5] f2fs: fix to zero post-EOF data on disk in move_range
    https://git.kernel.org/jaegeuk/f2fs/c/2569a85623e9
  - [f2fs-dev,3/5] f2fs: fix to avoid zeroing post-EOF data of atomic file via original inode
    https://git.kernel.org/jaegeuk/f2fs/c/730a7abbfb59
  - [f2fs-dev,4/5] f2fs: fix to avoid blocking in f2fs_write_checks() for no-wait IO
    https://git.kernel.org/jaegeuk/f2fs/c/a9990ea2023f
  - [f2fs-dev,5/5] f2fs: support no-wait in timestamp update and suid/sgid removal on write
    https://git.kernel.org/jaegeuk/f2fs/c/0d44e9dc3e11

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
