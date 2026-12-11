Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B32CB606A686
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=EawgZIRI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=AVmOKpGW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ijVbuBh8;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLkzbAlM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UKUH2wBRx3pAWARaMhe5TUd+bSVxv5zLRty27AiIpeg=; b=EawgZIRIZ1yQhW
	M2WXi2Co2mmE8v/JXIC4jaAxtNvXwDggydjTu1UUp2mPxSQ5i03Cn/QH4mfgH4avez0xKlbantAyG
	ImaxCOeqwcXew2JDkvB6aWV8vF3q0KPFkUTRhL/xpMYZt4aCcPDRWKEbEwk78m5CoXd64jVV1/k9g
	WNA=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbuvn-000000002xO-1vqR;
	Fri, 11 Dec 2026 07:20:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xbuvk-000000002wc-3hl2
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=G288Y/xkJVL4xfSbUR3yeodfM6uAmL0uOX7eBNtfdpE=; b=AVmOKpGWxJ3oZSt5EGEtXqlxP3
 OslxwI1nZQ09mRxqvtSR2WTvHgpXFS34xKZdXz9t5v/GO2BQNrc77TNggwUK094lfMdKopVSU85in
 nMksVyYkYisbOJYo+Hmuq0vPJrBFhEi6hxDeZ4T794D/qn8M2g6Oab39dl1pmnmV3wE0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=G288Y/xkJVL4xfSbUR3yeodfM6uAmL0uOX7eBNtfdpE=; b=ijVbuBh8K5b/ccUw+23wM3829B
 fPcwTTy0JppQ7imxhGbyBHf0kLKtsgINum9f3LqBmTCx98yKRuYWS8gszNMnDhHfQ/A+5WaDf6wqY
 41tgCKOuEdeCGeasMuWRNa4E58UQcNeJDmfdHKMybpT6CqOHMsRyWgXQxNKsw+Nx559M=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbuvk-00000000515-1GWU
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0494345A64;
 Fri, 11 Dec 2026 07:20:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD50B1F00A1C;
 Fri, 11 Dec 2026 07:20:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973630;
 bh=G288Y/xkJVL4xfSbUR3yeodfM6uAmL0uOX7eBNtfdpE=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=BLkzbAlMQtG82PniHbIvpJQVrglazQD6zyiPUiYjs4L6J5VvHm+vEksx3c6BAOT4/
 89WRA1IARdGXWanHCKXocer6K2iN2hx3DKdMG5ARFqH2KuKc9qj/3436vbPF5UqxXG
 0dJNgCYx8t4GHEyFRMuXfkF2mA/WabWVIOF0wwqzxWMVRrIRWHtkwOoe+I5oUI1365
 rQDdRF3izcRZuDIwXxx2kUQa5N3qGB5trpoyCzLVfZNTPdrxjYmQbwDsAUzqeicKFn
 NoJcHhQKg2gmwl/0mjhEAO15lHuHa+W2l7HBH6NfF3Tn4d/DZv98y5z0iU02AYqeG5
 WqrIkTvtyJo1Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 D3B48380044D; Fri, 11 Dec 2026 07:20:30 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179697362939.4142832.15564354915716089701.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:29 +0000
References: <20261024114316.1604043-1-luojiahao.fs@bytedance.com>
In-Reply-To: <20261024114316.1604043-1-luojiahao.fs@bytedance.com>
To: Jiahao Luo <luojiahao.fs@bytedance.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbuvk-00000000515-1GWU
Subject: Re: [f2fs-dev] [PATCH] f2fs: avoid false corruption report for
 stale file handles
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
Cc: jaegeuk@kernel.org, linux-kernel@vger.kernel.org,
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

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Sat, 24 Oct 2026 19:43:16 +0800 you wrote:
> File handles do not pin inodes. Once an unlinked inode loses its last
> reference, F2FS may free its nid and later allocate that nid as a
> non-inode node belonging to another file.
> 
> f2fs_nfs_get_inode() currently uses f2fs_iget(), which requests an inode
> node before it can compare i_generation. If a stale handle's nid now
> identifies a non-inode node, footer validation reports an inconsistent
> node, sets SBI_NEED_FSCK, and records a filesystem error even though the
> filesystem is consistent.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: avoid false corruption report for stale file handles
    https://git.kernel.org/jaegeuk/f2fs/c/1b1833b8f797

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
