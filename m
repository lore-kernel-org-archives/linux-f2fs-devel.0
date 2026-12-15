Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6232C606A327
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DWiSUDVm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ewrVY3DW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=P0JdtBXE;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWkoRbr8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=10i/cxcx/6m9XpP740VFNjUREwKiCr6S+yJxYUnC0Qs=; b=DWiSUDVmpeJVX2
	z6b0cot7fVkGrj+v44xMCtFdL7J/8h421xFsqhPWSLHdPGRQmsKxm4Spv/zgr44DxbZxd1K6nIBHf
	ucvIvHqDqSl7cc+vSe9vnAHxGavlk35SvvXxV4eqCzzEFw+aQlEXytM9l8uUMS4rZrhcP1XQTppwV
	x9E=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdVt8-000000006dE-0S9U;
	Tue, 15 Dec 2026 17:00:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xdVt6-000000006d6-14zW
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 17:00:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9ja/dbi+AGhwZkLrkAtV4vp6PxkRsih3YtzsNDgR2cM=; b=ewrVY3DWj1Kr7bwHJV4mQo5dV+
 51SsALyQaWGHaODrJgk7rUpxUe/WPs1z54qUYB6U2hCrpAgUxUYeX6sN4By7WnRzeV3h/tp9ms/5r
 M0XmQtCuAf90zI1MphjxgSdhD/vSmhcH5s5PgXCHuygzw9yGjEZm5opGTp08lPyYp25w=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9ja/dbi+AGhwZkLrkAtV4vp6PxkRsih3YtzsNDgR2cM=; b=P0JdtBXEt0B18MxIy7Qv1oHhVs
 u92aFANyjLxAYqNCKhnkHR92LRepvO7BOmSpcK5d0moA4mr5/6avX5Qvi4d4tUqTXIVJYjjsVO5du
 6XDdI0idgO+QwkyPpTl0UnxUautbT1Hf5GwOvK+jl2nV8DwmHx5i6Q2ID80hLTqiKkVA=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdVt3-000000002eb-2ptH
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 17:00:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1A3E3625B3
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 17:00:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD2D11F0156B;
 Tue, 15 Dec 2026 17:00:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797354019;
 bh=9ja/dbi+AGhwZkLrkAtV4vp6PxkRsih3YtzsNDgR2cM=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=IWkoRbr8nMFjFBuQ2SYdHdvipVSLLOP2WdgWGhfqzX1lV6IaMT0DiVKSFHgVSU0n5
 RU/t8z+AFAx7JQdOnMQq+dtqM58GXT16REmdtJkBv/y5Yb24OvSQ/rndBKQF42AsJW
 aQd0Ih4Z42/rsXo/j9r9qGTrpmJcElHpuenMo2+OKASjqdmcRG/fWPQHnGusvQQ+L7
 6p0wCcqJ1wwN3x9GWbQ6nmqfAqfmD40dirJlhNEFUqH+6YxfL2sSnziaaLzSvZiyFZ
 sVP83gT1eSbHVjWZbPSlAulokdQxPZXMQWLHh7ANzpFQx0dw0+e1NaJLQlTAiH94HR
 CTu0uNYMVlyDg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 D3B47392ED01; Tue, 15 Dec 2026 17:00:19 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179735401839.545658.7875161341182944245.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 17:00:18 +0000
References: <20261215041936.1504826-1-jaegeuk@kernel.org>
In-Reply-To: <20261215041936.1504826-1-jaegeuk@kernel.org>
To: Jaegeuk Kim <jaegeuk@kernel.org>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdVt3-000000002eb-2ptH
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
From: patchwork-bot+f2fs--- via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: patchwork-bot+f2fs@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Tue, 15 Dec 2026 04:19:35 +0000 you wrote:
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
> [...]

Here is the summary with links:
  - [f2fs-dev,1/2] f2fs: fix swapped arguments in __get_secs_required()
    https://git.kernel.org/jaegeuk/f2fs/c/656d5f08484b
  - [f2fs-dev,2/2] f2fs: flush dirty nodes on FG_GC -ENODATA when free sections are low
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
