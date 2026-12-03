Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1844606A32F
	for <linux-f2fs-devel@archiver.kernel.org>; Thu,  3 Dec 2026 09:05:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=WNE5ud2x;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=edtgDgAl;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gNEGnyOh;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DX9buV0v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ktScGKqkmMwuO+RNU5EVchk8VZRJwf7lnptmYqX5P3U=; b=WNE5ud2xlGuTekOi1xlnZkH2rD
	hsklzBJMf39k8kueeGKitd7i7xlvaeCves7Qevu4ewQedYiDTaOzyekxa5foK5aJL669D/AQ+Hcw1
	sUmjF2bY9Z4sIRRs/bX3YKYzMk2bBjOSnkDROI2dPWvUCZwo0qPMPFLL8dmpYLkXdE8A=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZ2lD-0000000038n-3hSs;
	Thu, 03 Dec 2026 09:05:51 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xZ2l3-0000000037q-2WQt
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 09:05:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YS/3CwYOkpe0wLrkcCv8Wv1EwXarHF0b0PaMUEvSblw=; b=edtgDgAlZoEr5Yb0itBwSceBCM
 5AhDGDnZ2kiJvFo+uFZeCTz4soVQD7sBMua/9oweQiAJ8kxBJkzYNSD8sjoaxr5bMsT3lrRVnOMoa
 NNfPVCaTmJX0r3+tum9vjvNarKTQhRX4R4TLwvJBI7z3ARdGWaHl5u4Ln03RIO9ZsSsw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YS/3CwYOkpe0wLrkcCv8Wv1EwXarHF0b0PaMUEvSblw=; b=gNEGnyOh2YdjPhTnlGZKXox/PH
 MVxNxSoWKRvcOG2VozctvJ4PE38Us6iuXdaSzabpyOQuP3JPV5nPCOITdKUa7N2Rp19gE7i+iWGsj
 w81fzp++hxwNlvB72JgB3VVXMV3VMaOL6ZgVGoQLm4q+628rbNcbln4DHxs0xhAl90dw=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZ2l2-0000000014z-0gwH
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 09:05:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7F92860E2D;
 Thu,  3 Dec 2026 09:05:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B84A81F00896;
 Thu,  3 Dec 2026 09:05:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796288734;
 bh=YS/3CwYOkpe0wLrkcCv8Wv1EwXarHF0b0PaMUEvSblw=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=DX9buV0vgyvAjI5G1biAPEGiwr0MBm9w2/X/Ar5JNhNpCbWc8A6NsSzDYQyXMd5BR
 UQB+s+gjrclikwb82IRsuIP4kIq865Ga4hPdENTpJkLIafJo97xb3DtNguDl4tqjws
 +26cojnxcjZ4OV/bxMoWDMpdqnQ4Ts3lHLgQ+RNg5h3K2MCT3xKjjcnJ3isFdrH29B
 w2T5JNEaFs7ywuUukg/2R7UNUcojIgcN4N7nSTkzUOuKJIRzhm4fgNwOny1C1G53bd
 a5muCyj5AisULCxoyQ1CIJJwJKKGMHlvJOhxrV3jTG3A+mYhTcJ6uov2tYadAjGE8G
 T3PX6riu2nHHg==
Date: Thu, 3 Dec 2026 10:05:29 +0100
To: Eric Biggers <ebiggers@kernel.org>
Message-ID: <axEsWBu5XBlanPOI@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261202165653.767961-1-aalbersh@kernel.org>
 <20261202165653.767961-5-aalbersh@kernel.org>
 <20261203000530.GE338490@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261203000530.GE338490@google.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xZ2l2-0000000014z-0gwH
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
From: Andrey Albershteyn via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Andrey Albershteyn <aalbersh@kernel.org>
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

On 2026-12-03 00:05:30, Eric Biggers wrote:
> On Wed, Dec 02, 2026 at 05:56:34PM +0100, Andrey Albershteyn wrote:
> > fs-verity rejects enabling fsverity on append only files. However, there
> > are two cases when FS_IOC_SETFLAGS can turn inode append only.
> > 
> > The first one is right before the lock is taken in the enable_verity(),
> > making original check useless.
> > 
> > The second one is after lock in enable_verity() is unlocked, therefore,
> > when merkle tree is being build and after fs-verity inode is sealed.
> > This one is not critical, it just sets incompatible flags on inode but
> > append-only inode will not get any writes anyway.
> > 
> > Fix it by checking S_APPEND again under the lock, serializing this with
> > vfs_fileattr_set() and reject S_APPEND on fsverity inodes.
> > 
> > Fixes: 3fda4c617e84 ("fs-verity: implement FS_IOC_ENABLE_VERITY ioctl")
> > Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
> 
> Does this patch solve an actual problem?  It is not mentioned.
> 
> Setting the append-only flag on an inode has never caused writes to
> already-open fds to be restricted to the end of the file.  Similarly,
> append-only files can be truncated, unlinked, hardlinked, or have holes
> punched in them if the syscalls were already in progress -- even though
> those are operations that the append-only flag normally prevents.

ah didn't know about that, yeah, then lockless check is fine

> 
> The lockless check of IS_APPEND() in fsverity_ioctl_enable() seems
> consistent with that.  It's considered an operation that's blocked by
> append-only, but it's accepted that it could occur anyway if it happens
> to be ongoing at the same time the append-only flag is set.
> 
> I assume LLMs don't like the existence of the race, and this is why you
> added this patch.  However, I don't think it makes much sense to change
> here unless we commit to also change all the instances in the VFS (which
> are for much more common file operations than enabling verity).
> 
> Also note that if someone does have the append-only flag set on an
> fsverity file already (which was possible before, by setting the flag
> afterwards), then this commit breaks the usual FS_IOC_GETFLAGS +
> FS_IOC_SETFLAGS sequence for changing unrelated flags on such files.

Right. Anyway, without write IO on already sealed inodes this flag
is harmless I suppose.

I will drop this patch.

-- 
- Andrey


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
