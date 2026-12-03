Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C30F606A69C
	for <linux-f2fs-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=CvcJn3QT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=bn6zPNHy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=cUkgT69q;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mlq2GB71
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CpMMuAQwWAiNL9zX3uOp0M8evBYsr50NqKgUcsLdQxI=; b=CvcJn3QT8pO61Ll2rBhf+Nf3tc
	0Bljv6S2+UBs9U3Sz0ppdHBk4rUjdc99Y7cfi2C679Qhhb9qFkU+MlOFBytQYdMCAqVLS9DsbzHpO
	29sHCPR2g4KowjN3s5Dmj8JmETdnbhZnZnMwVvZXaEoSBDsfyZ9Fm5o7ub4Pgd7oq/yE=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZ7dF-000000001QW-0GMF;
	Thu, 03 Dec 2026 14:17:57 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xZ7dD-000000001QQ-33zY
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 14:17:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=g1JzTWVsOm5xkg5gaemBxk/enGQwy+ndNZKFzXhkVSw=; b=bn6zPNHyLbHSBFZQMWQnQ6mXGa
 NAm4N1qdvB5NVRYSyF88g4632a3NfbW1kXNW7UV462Qk4OYiU6+0DXte+KGOUnclIsIuZuIguxg8X
 OFwKu6dTLpe5r2Q2F2QOTiSexJkCOhaV8kYp8WH9woVhZY3j9W/kmGlbZG53NwvqW9pI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=g1JzTWVsOm5xkg5gaemBxk/enGQwy+ndNZKFzXhkVSw=; b=cUkgT69qzItHBHfKH8GG0TfumZ
 ff/bjP7Q3V88RYKy4YnKbnAzkA4QIHIE8xctIktg7NovFwdTbrMADtyLclPBLIookwCasdBQViPaq
 hfi+yHaq6nw7bpvwVzvg3vsuce5fQfU1tdVqxYz0YfpGUDUnAxlBORCV3JrEY4Xyfa0o=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZ7dD-000000003Fg-1LaB
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 14:17:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EC83241FD3;
 Thu,  3 Dec 2026 14:17:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66B8F1F00896;
 Thu,  3 Dec 2026 14:17:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796307469;
 bh=g1JzTWVsOm5xkg5gaemBxk/enGQwy+ndNZKFzXhkVSw=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=mlq2GB71nhjNcxe/A0DTQ48fPAcIFvdxvBmJ2ShLI43iq9cKwl5nrrnhpy8E/2eLz
 ywbV4pJJ8fDwO8rCE3ZgnHvhI3TercKq4QAkPn5GP9ImzXRR7gmta43OPPTFosdsTk
 FpEWbNVkZpunGizNvvmvwN6MgP3vzh+0FEYFIqgKLODT+YqpEWmHOBth8245hlmItc
 M1f+kjCk8aR8kW5gyeB/mj0pBvy0RyL7PIVj89M/fMsYQv5dTPyJOHwS1yoKoBF2Z8
 CXbeKVdYYviynml5STByEkNQf+qesjIup8pwvj/4SF5ENAZNIatShvBjnp3Q2RUqv8
 kR+pr1Z7ZyfGw==
Date: Thu, 3 Dec 2026 15:17:44 +0100
To: sashiko-reviews@lists.linux.dev
Message-ID: <axF5hmP32D5lXD28@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261202165653.767961-1-aalbersh@kernel.org>
 <20261202165653.767961-18-aalbersh@kernel.org>
 <sashiko-outbox-246390@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-246390@kernel.org>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZ7dD-000000003Fg-1LaB
Subject: Re: [f2fs-dev] [PATCH v20 17/23] xfs: add fs-verity support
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
 tytso@mit.edu, Carlos Maiolino <cem@kernel.org>, david@fromorbit.com,
 dsterba@suse.cz, Andrey Albershteyn via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>, Eric Biggers <ebiggers@kernel.org>,
 linux-ext4 <linux-ext4@vger.kernel.org>, Christoph Hellwig <hch@lst.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-02 17:49:12, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Is it safe to call iomap_fsverity_write() here without holding
> XFS_IOLOCK_EXCL?
> 
> enable_verity() drops inode_lock() across build_merkle_tree(), and
> deny_write_access() only blocks FMODE_WRITE opens.  Other XFS paths rely
> on XFS_IOLOCK_EXCL | XFS_MMAPLOCK_EXCL to serialize against buffered writes
> and do not check fsverity_is_building(), including background blockgc
> (xfs_inode_free_cowblocks()), O_RDONLY ioctls (FS_IOC_FSSETXATTR, FICLONE,
> FIDEDUPERANGE), and path-based file_setattr():
> 
> CPU0                                  CPU1
> enable_verity()
>   build_merkle_tree()
>     xfs_fsverity_write_merkle()
>       iomap_fsverity_write()
>         xfs_buffered_write_iomap_begin()
>           /* allocates COW delalloc */
>         iomap_write_begin()
>           xfs_iomap_valid()
>                                       xfs_inode_free_cowblocks()
>                                         xfs_ilock(ip, XFS_IOLOCK_EXCL |
>                                                       XFS_MMAPLOCK_EXCL)
>                                         xfs_reflink_cancel_cow_range()
>                                           /* cancels COW delalloc */
>                                         xfs_iunlock(...)
>         iomap_write_end()
>           /* dirties folio over canceled reservation;
>              writeback maps a hole and drops the Merkle block */
> 
> Acquiring XFS_IOLOCK_EXCL around iomap_fsverity_write() (or checking
> fsverity_is_building() in the racing paths) would prevent concurrent COW
> block freeing, reflink remapping, and fileattr changes from racing with
> Merkle tree writes.

I will add fsverity_is_building() guards for these cases.

-- 
- Andrey


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
