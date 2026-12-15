Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8992A606A32D
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=FHcjze5f;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ZfYPlVyo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Aq4hPd42;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NbcNvN88
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AqxHa6G/g1gY6IeEMBx3geEe0SM4piMykWl1uEsH5ck=; b=FHcjze5fGTpx+Q
	kGXaQbLZGB6OGa5CTp6Kbt1o9BrFhKsveH7FBMYcwtKSndmiFQnOFnqh9pHnxIe+0NrwPJfqNrfRj
	X5gphaOjtDPbQ3kRnVcQNJ9iXM6P0jdk+WAyh0BC7V3/DEV2cUYp5TSdwdXE4EtRinN1YykkM25ey
	stg=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdKY0-000000008DS-1Ca5;
	Tue, 15 Dec 2026 04:53:56 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xdKXk-000000008DA-0RDW
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 04:53:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wOgIwoRH3e3REf5WIZxVSWbcG+m7esJDCosdDoodXNs=; b=ZfYPlVyoQ0mL6/FNBogX84xjkq
 1QQJETpXRyOZkCZwHiJmqqPl1d/U9rJ7u0PuDPXYnzWsJI8kpGybZ7AXKP7w28jdhgH2P5jk0zYIG
 iODC9D2t4c73MkGVnSsH9C5/mP63wEO0HoG/8LQFMrM05eDhRlsTusIyQSC3OKRWgWUI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wOgIwoRH3e3REf5WIZxVSWbcG+m7esJDCosdDoodXNs=; b=Aq4hPd42/B9htAjASdszoNYLW4
 c1HmPT7FDLENrxKzLb+v6R6eZ8sh81JnFdgiqg27ObxZFuUJdjGkZQ9vTssH87HGYhLNH9THhoLih
 Fwy1oKmqA7kEWsnMpvhGE7DzT5LucMm5Gk76N2XYuAZuM8ujfOC4XPSsTQLYWHpUQG2c=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdKXj-000000006Zi-35yX
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 04:53:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6793B4185A
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 04:53:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70E231F00936;
 Tue, 15 Dec 2026 04:53:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797310414;
 bh=wOgIwoRH3e3REf5WIZxVSWbcG+m7esJDCosdDoodXNs=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=NbcNvN88ZxpyMFrnqDvVObQyx1ZSYfXkYOvFquCWKh2XWyOO3EOIywG7cvA4rddKF
 b6ZyPWIUwO5mdcDalGFWcfYukzrdF/KAgaps3Q0QLRy7V2Mi5GtsQFSqX0UhwkjK8y
 CTx5hUgNSW39rpxU2NYaq9RPa/qgwwZeV0O+J2gQQwccZSldajpbCnXfBmVYz3zxXW
 s4PhW/7qOP79cG1MBD6/s2K3BjWPzYNZtsA7C6nJygbLo7TqEJ3pwW9bU2xI0izvsm
 d3BxwqrzgDYEfK+LAvO62yG1Y+wmLFGibs1OfL9NsNFomaB8zEplrx3maKrT5tajaK
 Na3UdR6z1DlDw==
Message-ID: <ad2d456e-4c83-407b-adfc-ba22b85dbeb5@kernel.org>
Date: Tue, 15 Dec 2026 12:53:31 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Jaegeuk Kim <jaegeuk@kernel.org>, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
References: <20261215041936.1504826-1-jaegeuk@kernel.org>
Content-Language: en-US
In-Reply-To: <20261215041936.1504826-1-jaegeuk@kernel.org>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xdKXj-000000006Zi-35yX
Subject: Re: [f2fs-dev] [PATCH 1/2] f2fs: fix swapped arguments in
 __get_secs_required()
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 12:19, Jaegeuk Kim via Linux-f2fs-devel wrote:
> get_additional_blocks_required() takes (sbi, total_node_blocks,
> total_data_blocks, total_dent_blocks, separate_dent), but
> __get_secs_required() passed &total_dent_blocks and &total_data_blocks
> in reverse order.
> 
> When active_logs != 4 (including the default active_logs=6),
> separate_dent is false, so min_free_dent_blocks stays initialized to
> CAP_BLKS_PER_SEC(sbi) and is subtracted from the caller's
> total_data_blocks instead of total_dent_blocks, underestimating the
> required free sections by up to one full section. When active_logs == 4,
> the remaining space in the dentry and data current segments is applied
> to the wrong block totals.
> 
> Pass &total_data_blocks before &total_dent_blocks to match the callee
> signature.
> 
> This patch and changelog were drafted with AI coding assistant help
> (Jetski) from bug investigation and verified by compiling fs/f2fs with
> W=1 and booting an arm64 16KB-page kernel in QEMU.
> 

Cc: stable@vger.kernel.org

> Fixes: 4a210a5be279 ("f2fs: improve check for enough free sections")
> Signed-off-by: Jaegeuk Kim <jaegeuk@kernel.org>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
