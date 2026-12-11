Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD26606A32D
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZKRLgG9V;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=KkjLE4pn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=DtqkDhax;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mh79k92Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KfR3TbJJ6BTiunNx79Mw1FG7N/B7ByUYRRmTtDoReQ0=; b=ZKRLgG9VM2E9ua
	EspWxSKzlc3KU9d+nLioIV5O7Z6RANWi1GJxx/p38Gz9vQWUx9BZdzqV0x2kWvv3WkTo5J81CcPyR
	GMnTdgkKyTjgXkiF6n9b7P1VPrMmaGKfvvcDCo6Y2o0jHas0oxiakVXOnkBi9zbT00kYE/ndzpzw9
	AYM=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbuvo-000000008NU-3DHv;
	Fri, 11 Dec 2026 07:20:40 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xbuvi-000000008MI-1MUt
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pBrbOJmz9pF8UgwgvOOSrVGq8Ah9WQGWcVlH3omrkTI=; b=KkjLE4pn/yUSBYL91op+ff70b7
 LcYk7MElxjSqbJiStcijKpH1xcwHF5bnKAkrSPuvrrsNTXQEej4bmHOQaw5/licXG7ZfC7SdrEkW3
 SXCyy3pb6wW6/YkmCQ+mmGq5HixpqdA/HhIn7Jubi6djQFSavQ9MTvxJQJauQ3KBwOLo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pBrbOJmz9pF8UgwgvOOSrVGq8Ah9WQGWcVlH3omrkTI=; b=DtqkDhax+ea8g9nct1w9fO9H8I
 OHzmR8R1qsfO4Cso5jinBBE6XwHmnLRS8zDMFRcIxhKtpgGxikg0Jv04MX6OhrSoKBp7O5n1UCfgc
 RVnkVu/omPiIzNmr40pMB1RyWJiJ45U+7x38LwQpDVa8v/57EjpC97Pl4qLDmjDYgLlk=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbuvd-0000000050j-16yS
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AECE16117B;
 Fri, 11 Dec 2026 07:20:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6473F1F0093B;
 Fri, 11 Dec 2026 07:20:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973623;
 bh=pBrbOJmz9pF8UgwgvOOSrVGq8Ah9WQGWcVlH3omrkTI=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=Mh79k92YLxK9yH6fWDUaaHA6dS5ox97KAsd87qOkWHLlrgfTg0vhTlgWOnx4fbXBC
 Jd4pKZ4q9Y653QzQHZPB4/Y0wXdvmuSUudd5PRzmX9NleTau9R9ufqzpljx/9v2n/2
 k/6qAvdslNI6jdDDFyBjBCkruhXGAmeq9QIDpJVKydrlvyw+nxSbH5FWREjwJRdCrE
 tn7KXGBjs82tRSCLJi5atjg9+PIPVXT1Fc+iWdNOgVHM/2HHBvQuKvyC1rdFDE4JpH
 TiFL+mm4V2LIMTq1AW2QcLuyKQn6Edl5kd3TvX2A7KTAivnOgMEtZBN7UatXKql/eM
 T1/HZBnHAMwJQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 59AE7380044D; Fri, 11 Dec 2026 07:20:23 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179697362189.4142832.3738610361197372582.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:21 +0000
References: <20261022061352.2590882-1-zangyangyang1@xiaomi.com>
In-Reply-To: <20261022061352.2590882-1-zangyangyang1@xiaomi.com>
To: Yangyang Zang <zangyangyang66@gmail.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbuvd-0000000050j-16yS
Subject: Re: [f2fs-dev] [PATCH] f2fs: fix unsigned underflow in
 has_enough_free_blks()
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
Cc: zangyangyang1@xiaomi.com, linux-f2fs-devel@lists.sourceforge.net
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

On Thu, 22 Oct 2026 14:13:52 +0800 you wrote:
> has_enough_free_blks() checks the filesystem has enough free blocks
> by computing
> 
>     avail_user_block_count(sbi) - valid_user_blocks(sbi)
> 
> Both operands are unsigned, so when avail_user_block_count is less
> than valid_user_blocks the subtraction wraps around to a large
> positive value and the function incorrectly reports that enough free
> blocks are available.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: fix unsigned underflow in has_enough_free_blks()
    https://git.kernel.org/jaegeuk/f2fs/c/b7236d065638

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
