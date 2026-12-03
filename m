Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0440606A335
	for <linux-f2fs-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Lit5tGo4;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RXprmVYI;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MOkXZxNo;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yq35Byu4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Vo1p5+Jl6JlsRik86QDuGgIC611TjILrfNRyLnc+mLI=; b=Lit5tGo4mblRkVVIvRzWJPcwAr
	MGEgT1yXglj8qmpEwLtErwdHQMwWcdfZHfGsDJm680QwEaV0ZEEFTJspA7H509/VnXkDG3oXlGB93
	fp0+zOUHVEWKBVJyu5bRSHUyWZhudTwlHBsNRx7XGRPAOqLrIopxHW8wxuJT4G4bOFX4=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xYuKs-000000001QP-21H8;
	Thu, 03 Dec 2026 00:06:06 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ebiggers@kernel.org>) id 1xYuKS-000000001OX-22xc
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 00:05:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=nkgkz7/PnksWGVMLzKa5Q8gysbZgT6tpXphEZe16YSo=; b=RXprmVYIITLlr9l6d2nK9dGIAR
 H66V+F48zGaYJ2Q8Gg3mqj05Khk53dgQ2U6PITOf+PkckLO4LM2cslWs+0ikV/2k4hRll6fY/t1JH
 sJFAsnam1DuDeLcXYMMyXUQSan463KCIPE+/iidZ3fLuPff0fHhSw5gbtMdZzfYQmNv4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=nkgkz7/PnksWGVMLzKa5Q8gysbZgT6tpXphEZe16YSo=; b=MOkXZxNoRPYr3C6w76xh83ebyn
 r0UjGpk2HEq/Q3eb2alSE0prMePmbQuQ5o4iXooPhZoIxvDKsP7Ip6hYXmV0Xl+WkCwL74hOnZfVs
 7lV5kwupz4T1KSh8Xv3qzBhJDcfTnc+BVv7PuNmNxEjKXhwVlo3YTK7ev/nkFkGdmFmw=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYuKR-000000007pk-0J3Q
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 00:05:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6504E60D86;
 Thu,  3 Dec 2026 00:05:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 645841F00898;
 Thu,  3 Dec 2026 00:05:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796256332;
 bh=nkgkz7/PnksWGVMLzKa5Q8gysbZgT6tpXphEZe16YSo=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=Yq35Byu4q8jjmm18+UKgSqXxUAjCOmSLYKGuwEcHbZ0LWogqBxEfgVi+dQjpRJqUB
 Ymo0mNze3y7VLUHD4zcEmaOjlbNTyghhZgHWuXsKdKQPORMr3UiBQDP381/eR2afyI
 6yo0hHBW4rim3fMppMhIzwhPoRARZkl2NTjKL2J0/b1ZrHHp67opi2eMA9XOMiOeZz
 YpRQg3U+r3/IJyQKMn2iwVGDtU9dD4Skowf4wwEW6fhltRFwHECvQhMdmwXFkH09v3
 W8q1jiYRgk8vOfWB3OJw56d0+u4He/1QOUxrVe95KHa6Tel3GmYvALU6DkNvp+U6NJ
 ffm8+9PRgv40g==
Date: Thu, 3 Dec 2026 00:05:30 +0000
To: Andrey Albershteyn <aalbersh@kernel.org>
Message-ID: <20261203000530.GE338490@google.com>
References: <20261202165653.767961-1-aalbersh@kernel.org>
 <20261202165653.767961-5-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261202165653.767961-5-aalbersh@kernel.org>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYuKR-000000007pk-0J3Q
Subject: Re: [f2fs-dev] [PATCH v20 04/23] fs,
 fsverity: reject S_APPEND on fsverity inodes
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Eric Biggers via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Eric Biggers <ebiggers@kernel.org>
Cc: fsverity <fsverity@lists.linux.dev>, Christian Brauner <brauner@kernel.org>,
 Carlos Maiolino <cem@kernel.org>, david@fromorbit.com,
 linux-f2fs <linux-f2fs-devel@lists.sourceforge.net>,
 linux-xfs <linux-xfs@vger.kernel.org>, fsdevel <linux-fsdevel@vger.kernel.org>,
 linux-ext4 <linux-ext4@vger.kernel.org>, Christoph Hellwig <hch@lst.de>,
 linux-btrfs <linux-btrfs@vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 05:56:34PM +0100, Andrey Albershteyn wrote:
> fs-verity rejects enabling fsverity on append only files. However, there
> are two cases when FS_IOC_SETFLAGS can turn inode append only.
> 
> The first one is right before the lock is taken in the enable_verity(),
> making original check useless.
> 
> The second one is after lock in enable_verity() is unlocked, therefore,
> when merkle tree is being build and after fs-verity inode is sealed.
> This one is not critical, it just sets incompatible flags on inode but
> append-only inode will not get any writes anyway.
> 
> Fix it by checking S_APPEND again under the lock, serializing this with
> vfs_fileattr_set() and reject S_APPEND on fsverity inodes.
> 
> Fixes: 3fda4c617e84 ("fs-verity: implement FS_IOC_ENABLE_VERITY ioctl")
> Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>

Does this patch solve an actual problem?  It is not mentioned.

Setting the append-only flag on an inode has never caused writes to
already-open fds to be restricted to the end of the file.  Similarly,
append-only files can be truncated, unlinked, hardlinked, or have holes
punched in them if the syscalls were already in progress -- even though
those are operations that the append-only flag normally prevents.

The lockless check of IS_APPEND() in fsverity_ioctl_enable() seems
consistent with that.  It's considered an operation that's blocked by
append-only, but it's accepted that it could occur anyway if it happens
to be ongoing at the same time the append-only flag is set.

I assume LLMs don't like the existence of the race, and this is why you
added this patch.  However, I don't think it makes much sense to change
here unless we commit to also change all the instances in the VFS (which
are for much more common file operations than enabling verity).

Also note that if someone does have the append-only flag set on an
fsverity file already (which was possible before, by setting the flag
afterwards), then this commit breaks the usual FS_IOC_GETFLAGS +
FS_IOC_SETFLAGS sequence for changing unrelated flags on such files.

- Eric


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
