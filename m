Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA94606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IYoVuHX8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Pje9UaqZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WN97D/z8;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bK1gYxr6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zZLJ8DvRvIRc+dLQFdPy7ef6APYlPS3af6yXXzHnI04=; b=IYoVuHX8T1bFnF
	7HbbtAwMiclVhXNKLjOcLSObTddecsQVaqJtns4JMEZCIzOuh0LK1FRWfayL8Y1vv5yoskeQtioXs
	BkzN9acEIgISW9uJAd83P/JBjvLDwFIeQMwXGCk69kohByI7soJJfrK4NfQl2XLgqp/Q/1hkI+Em2
	LBY=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbuvz-000000008SO-3Bjy;
	Fri, 11 Dec 2026 07:20:51 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xbuvy-000000008S4-3atK
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=liv3vLGFpghmgZhX9IkKz3UaLqjweZpmsicSj7O3dBE=; b=Pje9UaqZhVGjrUdhRv9BsEyCdB
 8/T05LAIvHRWo+6Gge00PnRhmAhOg4EcCnfNftEttsaeO+2PenFlGnKmQiDtbSCye35K2SeuNRCLB
 7MG/W4vFIIhgzGejFYzWZZH/sd1mzV37Aig12VYcIXULtSvNh+AGBYC+QOwAghh8fUPQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=liv3vLGFpghmgZhX9IkKz3UaLqjweZpmsicSj7O3dBE=; b=WN97D/z8QlmQj1MEdQMxJlmAO0
 C+ZEb2UKY4XlIvwYK3sM2Eq133GDuH9KpM333JSIvMw1seibMjJIkFBzkCV/D+ZvANreyFzBxbSjw
 vav49S7C2uKYEIgfJQjQ3sc0Y3RtomGKzzdCuKntw3HZvEysylN/8Gg2DTrDhDWSFGmA=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbuvx-000000003Xw-3PjU
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 844B645C2C;
 Fri, 11 Dec 2026 07:20:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 649191F00A11;
 Fri, 11 Dec 2026 07:20:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973644;
 bh=liv3vLGFpghmgZhX9IkKz3UaLqjweZpmsicSj7O3dBE=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=bK1gYxr69DWojpttWgWRVoviL90lyKBnqcRF/VKy5/be9vnynF9Fd/YPtLiDIiNo4
 KpWVeHsVSox/cDkZUBt/LdzIUPOyrWFQlRcu8yqGyJvhTg67oj6umTtjQrZj6KwtLs
 B5cTwAOaeb3r9qenao0Z8TkrqvYTfCe/XO+G4l+o+XOQAVt+c30Sjj/8rvwVgMlb6G
 geeCjcNcKWtmPSP8qCjoZ/5xvyAlzjRwO4VFzFaZC+WRIvJhCHmxI85c8eM8gaXDAN
 5f2RfPAo1llRyLLAWZa/k1QcTBkoWghfuhSea63aFuCJhIHketvfwIHtOsMGFctzLh
 6vRopys6XchDw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 599A7380044D; Fri, 11 Dec 2026 07:20:44 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179697364289.4142832.2224810845015487730.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:42 +0000
References: <179641229992.1685598.5751326774683414900@skku.edu>
In-Reply-To: <179641229992.1685598.5751326774683414900@skku.edu>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbuvx-000000003Xw-3PjU
Subject: Re: [f2fs-dev] [PATCH v3] f2fs: migrate all curseg types when
 reserving device alias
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
Cc: jaegeuk@kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 linux-kernel@vger.kernel.org, daehojeong@google.com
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

On Sat,  5 Dec 2026 04:49:54 +0900 you wrote:
> F2FS_IOC_RESERVE_DEV_ALIAS moves persistent current segments out of the
> target range before garbage-collecting and reserving it, but leaves the
> ATGC current segment in place.
> 
> f2fs_gc_range() skips a section containing a current segment.  Valid
> blocks in the ATGC current segment can therefore remain in the alias
> range.  f2fs_reserve_device_alias() then adds the whole range to the SIT,
> and update_sit_entry() sees more valid blocks than the segment can hold.
> This triggers f2fs_bug_on() from the reserve ioctl itself.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,v3] f2fs: migrate all curseg types when reserving device alias
    https://git.kernel.org/jaegeuk/f2fs/c/7f8dbb0e7e23

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
