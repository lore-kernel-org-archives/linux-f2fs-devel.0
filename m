Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D832B606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=d/j5azVl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lDsfDAvc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jQZ+hne7;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAMhW+rz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oFU9AA0ep4RdN4O7KLpYnoltTjR9k8UUUF1pT2v7Y6Q=; b=d/j5azVlE+t2OB
	v7dgJsjc6Yfc+2uSBwl8LDEPIhD1P4vdOn/bymBaLm+EArWSzQSZHuURciOvLhgF3LnLADQEOad1I
	2jX5pjwFiOCtpI0kRoP+elQ095oO1Ucozu0Mhs8LkuWQHsdo+FFHxu0yLUUoLIO5sr+B0rSNR8HLa
	5Rc=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbuvw-000000008R4-2ZrL;
	Fri, 11 Dec 2026 07:20:48 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xbuvp-000000008Ok-286F
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5KSLiniNF9ZkCHu1t3ohaQTRbxWFUBIl7o7EI64Ie/Y=; b=lDsfDAvcEcBMlKVal+JbvlBNaU
 yErXoVbeyKBuCgW7d0URZCUyUYLE+d51DxcCg/eEJ4yviZmbBip5c+NMLeBA6HHaoUtIQpB/NRcY5
 j+O9g+3RuX++/+Lgi1UME7TmwgQp4YD6BRJQoNfmOgEzBSBWLkGGovWd1JD/jBcqr7tk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5KSLiniNF9ZkCHu1t3ohaQTRbxWFUBIl7o7EI64Ie/Y=; b=jQZ+hne7RLQ6stYy/aEBIZ4PY9
 +ULmnnpirEzWWRsB8h5vO6kKmXPOPRnpW3ODHRLDZLl5f9CWPFo/mh1tdUI2dUipdsn4IQ7z7K2dg
 IU+1JbmJmRGIjaftUewlxDDZ+ROvK+QM/KDqDvwdgmylNH6xu318JS4vIECVaWiEair0=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbuvm-0000000050v-2bZ2
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 83EEE4485D;
 Fri, 11 Dec 2026 07:20:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63DD71F00A15;
 Fri, 11 Dec 2026 07:20:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973638;
 bh=5KSLiniNF9ZkCHu1t3ohaQTRbxWFUBIl7o7EI64Ie/Y=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=IAMhW+rzdw77k0WANvGPH4EOf5L5v3V1za9Dl25NavMkV8JuDlKZzvY1NsWIDwNKX
 7X8WQQ5/m/uq08Dg/XlyZ7qm/VnEruv46aZD1yaduMCDuj7LIu9e6XcC23FcHG64H/
 qxTEXx7BD3akLjhcVb9mYnK7SGjbh0Ih9Hue4XikeQ6P/QV6Mm5gSIbWRHvsalOai2
 ywkm0TT+mh62CZqaaj23EiRL/uxJb2EpfbLxqLRJQcZAG8VKizvH3ISR8eheDLrnbJ
 DxVpexQ60tNI2oDgkxZFBDgxVpFowlCgFbBYl2RHuWUEjY7HQ4kvqhXR4OxNFPL7mV
 hhC7pSAR0QOIA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 59DCB380044D; Fri, 11 Dec 2026 07:20:38 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179697363689.4142832.14568492614416570863.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:36 +0000
References: <20261118-f2fs-gc-v1-1-297612253f6c@gmail.com>
In-Reply-To: <20261118-f2fs-gc-v1-1-297612253f6c@gmail.com>
To: Suyuan Wang <shyckless@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbuvm-0000000050v-2bZ2
Subject: Re: [f2fs-dev] [PATCH] f2fs: don't read inode->i_ino after iput()
 in gc_data_segment()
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
 devnull+shyckless.gmail.com@kernel.org, linux-f2fs-devel@lists.sourceforge.net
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

On Wed, 18 Nov 2026 12:53:20 +0000 you wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> When gc_data_segment() finds an inode that has both the inline-data flag
> and a data block, it puts the inode before logging the error:
> 
> 	iput(inode);
> 	set_sbi_flag(sbi, SBI_NEED_FSCK);
> 	f2fs_err_ratelimited(sbi,
> 		"inode %llu has both inline_data flag and "
> 		"data block, nid=%u, ofs_in_node=%u",
> 		inode->i_ino, dni.nid, ofs_in_node);
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: don't read inode->i_ino after iput() in gc_data_segment()
    https://git.kernel.org/jaegeuk/f2fs/c/898434385bb2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
