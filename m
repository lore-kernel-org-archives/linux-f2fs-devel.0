Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A861606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 29 Dec 2026 03:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=BMYdN93K;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=eUvaOiis;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RczcGnhM;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVXXmsGq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oxO6cCVgXmZpgiYOtnyk7vJoIabp2Z0dkUSimcNzUaY=; b=BMYdN93KJhY2qeLzgSShP8ib99
	cWPw5Td0qcagmzjgPry/pr/VRyCL+0hIRWJ1TQJOKIOGTJe/NUCQ6TgFkOyfTufJJTHN9dTEKI/KZ
	l40xe8HGuXPM1YBzjD6E7Ir4N1pK57ESusXgIyKQC+fTPnU+FtCw94BttWSt2LAB8T1w=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiOEU-000000007UR-1pqy;
	Tue, 29 Dec 2026 03:50:42 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <jaegeuk@kernel.org>) id 1xiOES-000000007UI-1epi
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 03:50:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZfcYSFQmHxWpSmKzLmeI9Iy3YUg0YSjP8e9C1EVy/Hw=; b=eUvaOiiss5yBwrrzBvngpcrpV/
 cr27SNd78FzRjDD/0efT4vTSmksmdAerK4CkeSnhj0pZGU0CR71BUg76JWBy94JSyeLRPNsa1sxiM
 UKQsB817gCFOzBAk4jwvVUhqBsJhNxYV0fGivSDz1+ENe7Wk1hsh3QuMTWszrdvFxGMY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZfcYSFQmHxWpSmKzLmeI9Iy3YUg0YSjP8e9C1EVy/Hw=; b=RczcGnhMLnMM4kSCX2XdSUNmXj
 F9oUG6BRLDyKC/+UirJTXnu2mVNFuFTj82mpfQpTTKTpZC1YwSmwaJBiDyjb2rlRHBb4py1fkI+gN
 lcsqzZUCAUmbzlAm2/LbFMDmO+PhFwX7LPeXBkfGfXZ/p3+ZEoqcEVIAx/0OsAac9QQQ=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiOES-000000004Dj-08kx
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 03:50:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A2B0440F02;
 Tue, 29 Dec 2026 03:50:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76B331F000DA;
 Tue, 29 Dec 2026 03:50:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798516234;
 bh=ZfcYSFQmHxWpSmKzLmeI9Iy3YUg0YSjP8e9C1EVy/Hw=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=MVXXmsGqnfAmDcnjc51Bqg76SuGNg1pwsfxIjXSy9xPnYsoYvXOa2Vf8/xEGjhHb/
 4LSVOLEdqEGgSc33SID5luCgjnT/77eGH+k1pnX0/0Cp8xkJLfbdrSVyYcMdTLYA6h
 SXEqC4iiO50O+bvaxYfdh6FI3dFSRdylOcAbzBMGnceCR7ZyHlJOhKR7OHvZWkO96d
 lZ4tPv8ZveAgxq7DwaIZuEDrH/x9Hb9/dts6WrVvoUuntM5H3zDEd6J8t0IF8lbHAB
 1LDdVOqcgKDZvIgPMt3iEVTDz84xyKtkxkPrTkr4f7U9zUz48wvu8NA+oK0NalXvPB
 JSeThBf4J+62Q==
Date: Tue, 29 Dec 2026 03:50:34 +0000
To: Chao Yu <chao@kernel.org>
Message-ID: <20261229034947.a340107698b1@kernel.org>
References: <20261217113318.3637829-2-chao@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261217113318.3637829-2-chao@kernel.org>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xiOES-000000004Dj-08kx
Subject: Re: [f2fs-dev] [PATCH] f2fs: fix to drop stale dentries when
 dirsync checkpoint fails
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Jaegeuk Kim via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Jaegeuk Kim <jaegeuk@kernel.org>
Cc: Hengyu Liang <hengyul@cs.unc.edu>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17, Chao Yu wrote:
> ...
> diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
> ...
> @@ -624,6 +624,22 @@ static int __do_unlink(struct inode *dir, struct inode *inode,
> ...
> + * The VFS takes the error to mean that nothing happened and skips d_move(),
> + * d_exchange(), d_delete() and S_DEAD, so unhash the dentries that no longer
> + * match the directory and let the next lookup rebuild them from it.
> + */
> +static void f2fs_drop_stale_dentry(struct dentry *dentry, bool removed)
> +{
> +	struct inode *inode = d_inode(dentry);
> +
> +	/* don't allow new entries in a removed directory, as VFS does */
> +	if (removed && inode && S_ISDIR(inode->i_mode))
> +		inode->i_flags |= S_DEAD;
> +	d_drop(dentry);

Per Sashiko review, do we need to use d_invalidate()?


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
