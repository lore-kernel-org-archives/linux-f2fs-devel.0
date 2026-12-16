Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2CA606A322
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dLyRmoBR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MS8m9nq0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Gp/x33We;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LtQ1soTy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dZXLrWP/RyhURD28GCnPfaSFCXO2ZVTevu9Gaoe46Xs=; b=dLyRmoBRPK8HxB
	ncj47+xiq0oKnOxHyhaVYSoSMUoNmtsXpSoZyM5Rlql8ocJUbjfcTlGBkguNtBDF21Ugce7mR64t7
	ET+7WIr6/ZIPKkD2IYmoDZa56sh5o4wC63JcvalvKc7CkSenWd5pPSaMTUEzzM2bpS9gUNLsqHXBe
	Alo=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdh7h-0000000084L-1XSN;
	Wed, 16 Dec 2026 05:00:17 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xdh7g-0000000084E-2ppU
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 05:00:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=N23gFzS5teG1SecLikPgSHBqzgEhhVXZnEvEYX6CHm8=; b=MS8m9nq07xXuQ8efvLWea1KIri
 oYCjxkWfTxybXrIBfNvOBARiH6guX3Uiat6BenF+iizRFbPfW+zzpjkO/6Bj4F1kpAM7QM1E/I5iJ
 Nkskn0wbUGEAoo/E95ceAJP7VzahCuHFYp0hPtPCl73rvSw3PIX57lSoTTp06QhAK0Ps=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=N23gFzS5teG1SecLikPgSHBqzgEhhVXZnEvEYX6CHm8=; b=Gp/x33WeG+aENWENTn9QfO1KfA
 zQht2VqMFQbIHCWXVnrdAJS052kN2rreIELNlCWiTwwzdXgSsSGfAOY7hSHv5dAfP9LpptIO3QRFM
 NdlF9Uomw07N0dM/ySuygU/jBQaIZx4ky+c9O8FizL83g4aLPxpnWVsACseVE/cdmHf8=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdh7f-000000000An-0JPP
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 05:00:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6DB3A6185A;
 Wed, 16 Dec 2026 05:00:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24B661F00936;
 Wed, 16 Dec 2026 05:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797397209;
 bh=N23gFzS5teG1SecLikPgSHBqzgEhhVXZnEvEYX6CHm8=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=LtQ1soTyyHZE/qRQqR9UXoNvTNCAPZ1a7AEuluDySy9rbHHFEUNjwmJSLbcgSR3uP
 1hzENM4BO3RsuAZWfWYjKEl/+xVUKWFpcQ7mt8r0winfQRjtIuMHNzdxe0PE6YV97p
 MOFZ6HIpSSYxSRylVvh8tPoiY3gfM8kqY4uqqkfmkgpdU3QlFA9Y7tlC7fpcFzxioF
 TVFmqXazLBWxCPV5Yjw1mvLmgRPtTXNT4zxi7wOGuOpC3+uqYR5E2AwrlSfxzGldCi
 6w8v2G0KDyydRV5pPO8q1hI+iP0v26Yh5j6wPSNsiiPlH7asRUQBB4yLxDeQkgYpAb
 LtwZ+m40KctPA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 1CA0C392ED48; Wed, 16 Dec 2026 05:00:09 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179739720764.867303.2568616211019270488.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 05:00:07 +0000
References: <20261216025121.2720621-2-chao@kernel.org>
In-Reply-To: <20261216025121.2720621-2-chao@kernel.org>
To: Chao Yu <chao@kernel.org>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdh7f-000000000An-0JPP
Subject: Re: [f2fs-dev] [PATCH v2] f2fs: cache: use refcount_t for
 f2fs_cached_block.refcount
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
Cc: jaegeuk@kernel.org, linux-f2fs-devel@lists.sourceforge.net, lkp@intel.com,
 linux-kernel@vger.kernel.org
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

On Wed, 16 Dec 2026 02:51:22 +0000 you wrote:
> From: Chao Yu <chao@kernel.org>
> 
> Kernel test robot reports a coccinelle warning:
> 
>   fs/f2fs/cache.c:147:5-24: WARNING: atomic_dec_and_test variation before object free at line 148.
> 
> Convert f2fs_cached_block->refcount from atomic_t to refcount_t and
> initialize the radix tree reference with refcount_set(&e->refcount, 1)
> upon insertion in f2fs_insert_cache(), so that refcount_inc()/
> refcount_add()/refcount_dec()/refcount_dec_and_test()/
> refcount_sub_and_test() can be used for reference counting and
> saturation protection.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,v2] f2fs: cache: use refcount_t for f2fs_cached_block.refcount
    https://git.kernel.org/jaegeuk/f2fs/c/0d74b4b56758

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
