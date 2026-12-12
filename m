Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B67606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 12 Dec 2026 05:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=JzJBVoL8;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Z9YjCld6;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=D8bvKu2t;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AiOOus/d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oXMJj01wg/jhtMn/04t0j/9pB6mekrJ25VcTJfnJGKc=; b=JzJBVoL8ZKpgsYJfyu4U8AhprT
	vXb2B6DCs42DUJNzP/sIxyKlvhhQY7In84DLTafWn67N7zSNrNk42Vv8uaQkU25+cLdL1G6trr6i2
	YEI/xaFjL41ALcBa3fPDsBlqlNuTdGZxzPf622gXWzMqCZWjFfCYlZmb10kHNJNjEUlo=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcFsv-000000001Pr-0kye;
	Sat, 12 Dec 2026 05:43:05 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ebiggers@kernel.org>) id 1xcFst-000000001Pk-2S6c
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 05:43:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4QhJ+X0l9qqRZugDjpR26puMfVLit0atqdyTMtW3Arc=; b=Z9YjCld6CWWDDOW8zpZ4/DPk1s
 tryqJ7sC0+H2Qgo5fCSh2GxrhLvpkSmplLd3Ik+WbLv+4THmn94CYdy1Np7otcT4iFoUE47ZwprgW
 44vsdGDTLd/H7hfsOsXYpPL+BRB6l+mUIcBpa03t7FZgR3gc4tyodpyqJxYP+MbvVcV8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4QhJ+X0l9qqRZugDjpR26puMfVLit0atqdyTMtW3Arc=; b=D8bvKu2tjx6IkmfdijWknqegrp
 80uIzYm8uhxmL1UzEMfdSKYJAKeiz90Zz+JZTGAyZcu4U7a081ajeTboIetfAu4TuN3hVAkXOHtxo
 RAONZUc6AhVXpBCE1unmFBYYPKZgsjTG8kIUxYa1fHIGHZD9y7EOf/MkAkeluVVuvmlY=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcFss-000000001i7-3cPL
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 05:43:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 34ECC601CC;
 Sat, 12 Dec 2026 05:42:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E84F1F01562;
 Sat, 12 Dec 2026 05:42:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797054176;
 bh=4QhJ+X0l9qqRZugDjpR26puMfVLit0atqdyTMtW3Arc=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=AiOOus/d941lYz+2OKglVZ6QqWv9HIyx0v6xPiBId7rX8ep5BehBNjQULm5PWe6I/
 7itrs60Tx0ZN/au4/FM7JAyxepWkFnTafzi5+2J4meH/t05EyHmz2JBL/MPMBkATAZ
 6gnyXZwgLQdqADgYs/TDLMYU5kbO3DASLgmF7NN6IWEwAQfaKbKxNgxv/dJJY86bOy
 Y4d++bfrVFpG8xyH9Bv9vXVQ20ae9fp/77ujNxBpvcmKFJlMWH+MxJGKP2auvlZAPL
 hROvDgRStlfkLmibPUxGkFGELPhmynppqb606tqMatN65LZc/Klxc+0LaSvqsuouma
 t1LRM0j6Y57xQ==
Date: Fri, 11 Dec 2026 21:42:55 -0800
To: fsverity@lists.linux.dev
Message-ID: <20261212054255.GA15794@sol>
References: <20261209231745.53819-1-ebiggers@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209231745.53819-1-ebiggers@kernel.org>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcFss-000000001i7-3cPL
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
From: Eric Biggers via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Eric Biggers <ebiggers@kernel.org>
Cc: Andrey Albershteyn <aalbersh@kernel.org>, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, linux-xfs@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-ext4@vger.kernel.org,
 Christoph Hellwig <hch@lst.de>, linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 03:17:45PM -0800, Eric Biggers wrote:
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
> 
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
> 
> Fixes: 3fda4c617e84 ("fs-verity: implement FS_IOC_ENABLE_VERITY ioctl")
> Link: https://lore.kernel.org/r/20261209073318.GJ2380@sol
> Cc: stable@vger.kernel.org
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
> 
> This applies to v7.4-rc6.  It is targeting fsverity#for-current

Applied to https://git.kernel.org/pub/scm/fs/fsverity/linux.git/log/?h=for-current

- Eric


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
