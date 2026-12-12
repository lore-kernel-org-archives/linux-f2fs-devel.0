Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4510A606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 12 Dec 2026 08:03:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=d1bVHLFx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hSnv0lSm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ectNb0kt;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJHy4lQl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Content-Transfer-Encoding:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C6F3TppjmBU1kMwvgiaeMmAJuJN332W6munCCsWIo0k=; b=d1bVHLFxJoeQkg
	yx1IP0Bcn032oTk325lafTorTWUYo09AQ6kwnhYc+W6tR75Fnj0VWkp4JiITE8tn4m2JAfuuy8w8M
	paD59Nyr9sFAEXCey2SUqhldHyFGpvzIV68ZizuahypxCWLOqmGFLxFzn8gTxjGBnzW7FZjEOjKM2
	fXU=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcI4y-0000000043U-3oSm;
	Sat, 12 Dec 2026 08:03:40 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xcI4y-0000000043O-01OB
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 08:03:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=l1YanExJ2mr7QwFXLre7QrAv921bgtK03fk39fRJQak=; b=hSnv0lSmB0PEvorOqgmFpZw5pk
 ucqOEr8iQ65DsiB5e0BayCoT7H27rU7nMZhS3ZpRCSeM2zeSqjcYHk2HD6QogT+Z6EB2ANKd+hzDK
 FGA9cn1aW5zNT2CS7aupdSVSbSRmbxHf4vFLZ1ON7gOfcvRRlNfpit4ti4S0yjgOWR/g=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=l1YanExJ2mr7QwFXLre7QrAv921bgtK03fk39fRJQak=; b=ectNb0kt6pORnhCHrzwZYhk7bC
 lw3LcLB8S15aDS3PkKNYQzhB7cus40AcXTcjbVgRPxO5ItJBrf71NcgfE0lqFymdH3v5v0XmmZVIX
 x7uPvVsGgjdi+IAamMLjL58+RFPSeRB80IYcBm1ANkGwPnE1DN6NRyTiL6s5mzHtmFH4=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcI4w-000000001Wp-2Xpd
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 08:03:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EC0BB60D3A;
 Sat, 12 Dec 2026 08:03:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C73681F01562;
 Sat, 12 Dec 2026 08:03:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797062612;
 bh=l1YanExJ2mr7QwFXLre7QrAv921bgtK03fk39fRJQak=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=SJHy4lQlQv8QVbqAHrm0ZD3mY8X4cBZYXcBYzeFEEJqRaFfymzYyL7a3uMlT4vTGb
 I0CPBoL8mc/Rk12pgfs0KT8h6ARVKBS3BMnSER8zAFEY15J5HBhZjb8aYl+FdkDpRk
 J9ikLe6uwS3vDsi8lPayVigT1dA1FX0lrsnQMliHgAodmxilDPophoyVl7Ryu85ccV
 HFob72SW5idp1V57zqaoRk8ZAiG37+vnl9aayiFOwYoKoU4ONlBWLkox4PX2Psjhjv
 SE2To5aSjILeOABlO0qXt8CWZqcef2XLnAkBQSqXvCLu2jcsRE9yzfIZUbtNnHY021
 xZsZtfTIuVQ/Q==
Message-ID: <b03b9169-5768-4d06-bd0b-d20e61493fe6@kernel.org>
Date: Sat, 12 Dec 2026 16:03:30 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Yifei Chu <yifeichu24@gmail.com>, linux-f2fs-devel@lists.sourceforge.net
References: <20261211124813.719943-1-yifeichu24@gmail.com>
 <20261211124813.719943-2-yifeichu24@gmail.com>
Content-Language: en-US
In-Reply-To: <20261211124813.719943-2-yifeichu24@gmail.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcI4w-000000001Wp-2Xpd
Subject: Re: [f2fs-dev] [PATCH v2 1/2] f2fs: return an error when the entry
 to unlink is not found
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
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, linux-kernel@vger.kernel.org
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 20:48, Yifei Chu wrote:
> f2fs_find_entry() can return NULL with a folio that is not an error
> pointer, and in that case @err is still the result of the previous
> f2fs_dquot_initialize() calls, so f2fs_unlink() returns 0 without having
> removed anything.
> 
> That 0 is indistinguishable from a successful removal for the caller.
> Through ->unlink() it is hard to reach, because the VFS looks the entry up
> first, but f2fs_symlink() calls the function directly and the rollback
> added by the next patch has to tell "the removal was performed" from
> "there was nothing to remove": return -ENOENT when the entry is not found.
> 
> This says nothing about whether an entry may be left behind; that is what
> the rollback path in f2fs_symlink() deals with.
> 
> Signed-off-by: Yifei Chu <yifeichu24@gmail.com>
> ---
>   fs/f2fs/namei.c | 8 ++++++--
>   1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
> index cac03b8..4f93e1e 100644
> --- a/fs/f2fs/namei.c
> +++ b/fs/f2fs/namei.c
> @@ -582,8 +582,12 @@ static int f2fs_unlink(struct inode *dir, struct dentry *dentry)
>   
>   	de = f2fs_find_entry(dir, &dentry->d_name, &folio);
>   	if (!de) {
> -		if (IS_ERR(folio))
> -			err = PTR_ERR(folio);
> +		/*
> +		 * f2fs_symlink() uses this function to roll back a name it has
> +		 * just created, so a missing entry means the removal did not
> +		 * happen and must not be reported as success.
> +		 */
> +		err = IS_ERR(folio) ? PTR_ERR(folio) : -ENOENT;
>   		goto out;

It needs to rebase the patch to dev branch?

Can you explain more about why in error path of f2fs_symlink(), we will fail to
find symlink entry in __do_unlink()?

Thanks,

>   	}
>   



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
