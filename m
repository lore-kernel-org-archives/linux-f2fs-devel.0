Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F13C8606A326
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TQdBP65Q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MorvTGbe;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NLqiM5Gr;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rj9KI47L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ORiDD/d62+pkTPPy3Po2PAdF9HzNjBE4ALD18NORX08=; b=TQdBP65Q37jZFF
	zdGwVqLF23VbV8gjMGdHGiaqcjXIF59Bytv7XauovH6gPrgK1Pje21LUkILc68O+S1OjNvECXBRLH
	j6t0m3jYZdWczkQnOuh6JYUy5U+0RiNFXpJl1GIDvE/uh3ehHf/ZN3NyMwjXUvdf7He1j7v17rPdL
	tVY=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdh7e-000000000ny-1iSz;
	Wed, 16 Dec 2026 05:00:14 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xdh7c-000000000ns-3wpI
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 05:00:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Uj05uR7iSJGn6979TET7uxrwY4kxagCSilAs6D98BCQ=; b=MorvTGbe6uEvYvN073yTcfTSYA
 dVd0WxiucnDttD8Uz+LtnWIe6p28bK66ZmVcFWLVAG2hlfj3PxYRAWajDxj/hHZbuQfaX12FyFB1P
 4sOPQ1q+XB0QgfLSflM5Zydti5D+bA/YY7Pc0NfDAIIM1o2kuD8KQLYYXsQwL5QIvS7Q=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Uj05uR7iSJGn6979TET7uxrwY4kxagCSilAs6D98BCQ=; b=NLqiM5GrEcmlVhO0SwH64cPhh7
 uEqH+bv9BeLm/d3jF68oZK0xOkPcjw3GuQzmqxjkqOauMF67dx3192xan82RZmlWVY1SUhRifdIQ8
 5lxyZa40c2WQ+6RqwxuBu400NaudGN6RCWk/S58WoJTKQz70S5Q1W2VJ2ELLoHK+hNuA=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdh7b-00000000106-2LIP
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 05:00:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4621743436;
 Wed, 16 Dec 2026 05:00:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 275001F01565;
 Wed, 16 Dec 2026 05:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797397206;
 bh=Uj05uR7iSJGn6979TET7uxrwY4kxagCSilAs6D98BCQ=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=Rj9KI47LDbsKJ+jmTWKHqQJWJI8Pa3NVwdcohx5Vhr5IXxCKGS53jOx87tu/0SgZa
 oPmSluvkDUsYevPvCFiv8jbGHw63LeHN7x6suegBsxSrPsZf+uf0TJMYJs1oDv4FjJ
 3OdrzWG57OvZmtmVG+kkL2l8bwfyJmrUrpoDEfZdpo5sWmJONNzQhTkz0tmF61aVGM
 lyGAAK/baAhg+0U64Cgf9UpOdXz2RQ+43Y+aAwZMOuE0xkjya4kU/aPpJDl4/UzccM
 Nkj27FRdj2v0zr5RlldzBXu4Di9G4RH1TWVa3wLl2l9fEjL4POxYVbBqXqo/Yep6hD
 yCD6KJ3a3/DJg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 1C8C8392ED48; Wed, 16 Dec 2026 05:00:06 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179739720465.867303.7642159808073937075.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 05:00:04 +0000
References: <20261012095130.17231-1-jsjlee1020@gmail.com>
In-Reply-To: <20261012095130.17231-1-jsjlee1020@gmail.com>
To: Seongjae Jeong <jsjlee1020@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xdh7b-00000000106-2LIP
Subject: Re: [f2fs-dev] [PATCH] f2fs: detach remaining IPU bio on error in
 f2fs_inplace_write_data()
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Mon, 12 Oct 2026 09:51:30 +0000 you wrote:
> add_bio_entry() adds an IPU bio to bio_list and takes an additional
> reference. However, the drop_bio path in f2fs_inplace_write_data()
> only calls bio_endio() and clears *(fio->bio), without removing
> the bio_entry from bio_list or releasing the additional reference.
> 
> This leaves a completed bio on the bio_list, allowing a later
> submission path to submit it again.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: detach remaining IPU bio on error in f2fs_inplace_write_data()
    https://git.kernel.org/jaegeuk/f2fs/c/3ac8b209cc35

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
