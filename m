Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C40A9606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 17 Dec 2026 05:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cydReSZh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=UANuaHOm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=eP4GhTba;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ee9Pa74x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MnetOP4QJrww13BBBLNDJXeZmQ9z4Xuhm+vhjJ2iqVo=; b=cydReSZheCCILQ
	IvUA247pqAkX+cpG1Cd74ICVxp84b5UXmxXdUVs650L3aJ6yU7clQjcjwaImXkfyPD2xvgQWnDh08
	5lREdNszC+4t/W0XwMNsetp8QrzrvRlB8WjMJ4rHojD6oeTAr47d6inT7gvMz+edE53ulxQjagUia
	7k4=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xe3lS-000000000ty-2DLx;
	Thu, 17 Dec 2026 05:10:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xe3kr-000000000s9-0G0M
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 05:10:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8hHEwE5jBFfHWslCGipRDcZITgZNj6q+cCp5HckhH6Q=; b=UANuaHOmWGh5K9Un8gS17jdYzF
 xRcRYEAhklTqOgZVOqVmY7P3DocZENa3lwyiqMzHJqPzoyFiXl1NyB33uK2/UbyhkyVQqvCgdovL3
 t3efLiiyoFEqVxLvQBwtDMpPknF8Ad1+afO0O49Ryt1GmBLKReI9npqBis/ZL5VeQOuU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8hHEwE5jBFfHWslCGipRDcZITgZNj6q+cCp5HckhH6Q=; b=eP4GhTba/AVx2U86N3jOtk828K
 tHkVjK3MPE+8VHwFLyzUMlrK0aShvtf+8qL4tUo6/dAQWiQ+/diAJ+Cjb7h4sdQt1TEXT+ppRuiVw
 qIpJA4O98JJw/qQdlHYFSfsTdyJFqxHc/Weqrc/M9Z+VjHUrZgXeQluQJ0HhAjTbmLy8=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xe3kp-000000004Nf-2jm5
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 05:10:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 44ED14369E
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 17 Dec 2026 05:10:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2751F1F00936;
 Thu, 17 Dec 2026 05:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797484206;
 bh=8hHEwE5jBFfHWslCGipRDcZITgZNj6q+cCp5HckhH6Q=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=Ee9Pa74xpe3fJ4QWKcAXbR2sUX3vBXMDkXST5i22SHk9lEu01nnd0AN8SO673GPi9
 7oivmVkf92/dKgOv2HWUobb4IBxqlop4HIDjzU9Mg7eJpxYH4ISdPoG40OiOfk05HT
 7J/P+DqWmTFZTOvao5Gb6YJhFZAzrlsjuKCHAVNfrd/rErJg3dVYF2atsfUuvE2dvY
 s7bp+gvFAJgjGUATNatvJNTjtXARTjiqCo3BAMq4e6M1uEJm4X61ErAm/gbDIvv+9I
 tVGipSrL13hse4K5HTkUa8yoGcyoUwVoJ5FmDAT/dPEUtyLvo+vXT7LKB/sIjzg87f
 +EAn5RuSV5hBA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 1CA003808236; Thu, 17 Dec 2026 05:10:06 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179748420490.2130799.9231681633936567712.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 05:10:04 +0000
References: <20261216155409.898157-1-sashal@kernel.org>
In-Reply-To: <20261216155409.898157-1-sashal@kernel.org>
To: Sasha Levin <sashal@kernel.org>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xe3kp-000000004Nf-2jm5
Subject: Re: [f2fs-dev] [PATCH] f2fs: do not sleep under segmap_lock in
 get_new_segment()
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
Cc: jaegeuk@kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Wed, 16 Dec 2026 10:54:09 -0500 you wrote:
> When get_new_segment() finds that the segment it picked is already set
> in free_segmap, it reports the corruption and stops checkpointing while
> still holding the free_i->segmap_lock spinlock. If free_secmap marks a
> section free while the first segment of that section is already set in
> free_segmap, a normal block allocation, for example node writeback from
> the checkpoint thread, gets there and can sleep in atomic context.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: do not sleep under segmap_lock in get_new_segment()
    https://git.kernel.org/jaegeuk/f2fs/c/16bbfad809be

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
