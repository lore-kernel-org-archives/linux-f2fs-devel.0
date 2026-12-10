Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA09606A327
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=WWCW4x3u;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ksTyoT6z;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XnXa/ZrE;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxXXA/4C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=690Df29XAWAhwZ6Or5XeqsNoQs+TdW2vLSo0usTkJAY=; b=WWCW4x3uZvMU0XR2I66QPh0kc0
	J4X/vUnzBuCnAPO1ZkvfUDGs1NU42dYms48HIxDcFqhI7dbQihwJ8p58HqNCCLd3LFtb5Copp5A+K
	1X6oB3TNYzpX5djRXAFwAtzEUqIkuQfqWlXSDtW9FVByDIJc7+oQTadQbcWY6B7ihZlg=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbZpS-000000000n9-0PU7;
	Thu, 10 Dec 2026 08:48:42 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xbZpM-000000000le-1Gud
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 08:48:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Zi4L8EdL+P96PS2X/vbzz0au6JR6GmrnYr1HnaJVGJE=; b=ksTyoT6zEjP2BglFK73l+aZ6u4
 meBr8RoxJcVeLztI1lOKXEB68wki5TwWb/zu6oKq5tdyXFM5yZbO6EOR3AGp65rTK8pCXhkWwL9mT
 4LQnOhOuuvmLiG9SaKzjeYM+HilIsrVUm93FDfuAGgCHi7Yabg8+1XToeTflSscLct14=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Zi4L8EdL+P96PS2X/vbzz0au6JR6GmrnYr1HnaJVGJE=; b=XnXa/ZrEKdb+Mlb7etVT74vyHF
 V0NDdxdSsCsNHnVzeD4mYBw4Ye0LcIjBvHnfhCr1Ar2Q0MmiqXZPvBm8HinwOUSvPs6y+D6SeS41f
 /TlwnKzW0TN+SA9qVt+GMaLW594yyiyOA9hublYSGK7DrkuVcZOpsymXTvDiMXS3TTn4=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbZpK-0000000071o-3oW2
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 08:48:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8B3E0403CA;
 Thu, 10 Dec 2026 08:48:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54C2D1F00A04;
 Thu, 10 Dec 2026 08:48:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796892509;
 bh=Zi4L8EdL+P96PS2X/vbzz0au6JR6GmrnYr1HnaJVGJE=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=cxXXA/4Cva31O+Sv6Buusm8xB1ayiSpzHpk8MfT/PhiMthajWrnGebqyTEYgrshj1
 2mVJMR5UF4IZPM1AYQNK1+JzUP7jorOB9JI7Ws6yVt2KWRdRaWRvHeKzKMA970N+YS
 mmR9EfjrKkk+2SP9HkWDAx+UQ3iSF9wCz0IDKFGrn4p7CPl8xCQseIYxyDkevPOdbS
 5E5hOv2qIlCUTgHkuA1eY1t6/p7W7RQsk7rbK7eJ4PQa391EDPeSwsCYctPa4Oq/C3
 nF5yZkm0KcphPqpvGoNf+C+bkoMxOslpTONbY7sajhwkI7xPWm+OdNdvHEfQpYU1ZU
 ev4MxctRijZAg==
Date: Thu, 10 Dec 2026 09:48:24 +0100
To: Eric Biggers <ebiggers@kernel.org>
Message-ID: <axpkaHudiurPq2SM@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261209231745.53819-1-ebiggers@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209231745.53819-1-ebiggers@kernel.org>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbZpK-0000000071o-3oW2
Subject: Re: [f2fs-dev] [PATCH] fsverity: Hold inode lock while building the
 Merkle tree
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
Cc: fsverity@lists.linux.dev, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, linux-xfs@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-ext4@vger.kernel.org,
 Christoph Hellwig <hch@lst.de>, linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-09 15:17:45, Eric Biggers wrote:
> FS_IOC_ENABLE_VERITY drops i_rwsem while building the Merkle tree,
> relying on deny_write_access() to keep the file from changing.
> 
> However, that doesn't exclude operations that take i_rwsem without
> needing a writable fd.  Some of these are available to the file owner
> (or, in the case of F2FS_IOC_SET_PIN_FILE, to anyone who can open the
> file) and interfere with enabling verity:
> 
> - On ext4, clearing EXT4_EXTENTS_FL on a small file converts it to
>   indirect block mapping.  Yet, enabling verity still completes.  The
>   next time the inode is loaded, EXT4_ERROR_INODE() is called, which can
>   remount the filesystem read-only or panic.
> 
> - On f2fs, F2FS_COMPR_FL or F2FS_IOC_SET_PIN_FILE can be set on a file
>   that has no blocks allocated yet.  That flips its compression or
>   pinning state while the Merkle tree is being written.
> 
> Also, ext4 and f2fs write the Merkle tree using buffered writes to the
> pagecache.  That isn't safe without i_rwsem; e.g., concurrently changing
> EXT4_JOURNAL_DATA_FL can corrupt the journal or the tree.
> 
> Fix this by holding i_rwsem from ->begin_enable_verity() through
> ->end_enable_verity().
> 
> Since ->read_iter() takes i_rwsem for read for O_DIRECT on ext4 and
> btrfs, read the file data using filemap_read() instead of
> __kernel_read().  Note: a side effect is that these internal reads no
> longer generate fsnotify access events or count towards I/O stats.

I solved this by using fsverity_is_building() (from my series) guard
in direct IO read path (fall back to buffered IO in
ext4_dio_read_iter(), similar for other fs).

> This reverses the original decision not to hold i_rwsem during the
> build.  chmod, chown, unlink, O_DIRECT reads, etc. on the file will now
> wait -- possibly long enough to trigger hung task warnings on very large
> files.  That risk is accepted: correctness requires the lock, and
> enabling verity is rare and normally done on files not otherwise in use.
> 
> A concurrent FS_IOC_ENABLE_VERITY on the same file no longer fails with
> EBUSY, but rather waits on the lock (killably) then fails with EEXIST
> (or continues on, if the first call failed).  This breaks xfstest
> generic/572, which tests the EBUSY case and will need to be updated; it
> isn't known to break any real users.  The now-unreachable EBUSY checks
> in the filesystems will be removed by later commits.

The EBUSY could be done by fsverity_is_building() before taking the
lock. This way only very unlucky concurrent enable will block and
after obtaining the lock returns with EEXISTS.

> 
> Fixes: 3fda4c617e84 ("fs-verity: implement FS_IOC_ENABLE_VERITY ioctl")
> Link: https://lore.kernel.org/r/20261209073318.GJ2380@sol
> Cc: stable@vger.kernel.org
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>

Looks good to me
Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>

-- 
- Andrey


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
