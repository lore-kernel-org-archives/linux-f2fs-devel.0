Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D222606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Tue,  8 Dec 2026 07:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=EoMNAEFe;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=NN6thGCc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Oqj9eZcn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:In-Reply-To:MIME-Version:References:Message-ID:To:From:Date:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=woXm7jbWDCbV0dZbWi9jxX0k+YyDjAZB+BApgqUatjg=; b=EoMNAEFei9SE86+jhmrfvw34Ai
	2W33HBiyFb+LQXam3uvkNeD2hrkl+s6wP7tE5U5THiAL3rLyJhNyxH9CcxAefnrrycgxIZWz2P+O7
	sOtaMB+B9x7ULAwOVdX/x3NtXUgdeFdh+Uqp1/DKRJGnBnaP7BOmMnrWyPJMXEvakI78=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xapjV-000000008OG-1CaL;
	Tue, 08 Dec 2026 07:35:29 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <hch@lst.de>) id 1xapjU-000000008OA-122u
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 07:35:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=sVZ6gJLTDC01twHF9eJ+St23tTUDlHx+dz/gPPJU3yw=; b=NN6thGCcw29FWkKPY+uunyOm3F
 uvY2uO2QqLi1NKgFqQ3iIM+WqmXJFSXsdpkRUOtqF+1C4BLCF51OosJt+de8+497Q7z8PTt0lgMIv
 IrgZdUZyRcGjC4yntBQO/QOm81/v141MPzgJNF9jMErSpeAHC5fI0wEs2kBvT0+GWEIg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=sVZ6gJLTDC01twHF9eJ+St23tTUDlHx+dz/gPPJU3yw=; b=Oqj9eZcny+4XPAhQQHjsqV9WZR
 DevnOmbW/yZk56u+GEaTR/f+2wISBDGvZPBn3X7N3ja2HwBvCN8JwoE4y7JhpjkEBog4YLclL+ADF
 /FtRSDjElSum9Aom8DVfV8rYo6q+q/BIkEwyt1hshNODKlM90rZ1rZ4gCusCfnhtfGuI=;
Received: from verein.lst.de ([213.95.11.211])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xapjP-000000000v9-3zxm
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 07:35:28 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
 id F038F68CFE; Tue,  8 Dec 2026 08:35:14 +0100 (CET)
Date: Tue, 8 Dec 2026 08:35:14 +0100
From: Christoph Hellwig <hch@lst.de>
To: sashiko-reviews@lists.linux.dev
Message-ID: <20261208073514.GB29399@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-13-aalbersh@kernel.org>
 <sashiko-outbox-255084@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-255084@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xapjP-000000000v9-3zxm
Subject: Re: [f2fs-dev] [PATCH v21 12/23] xfs: handle fsverity I/O in
 write/read path
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: fsverity <fsverity@lists.linux.dev>, Christian Brauner <brauner@kernel.org>,
 Andrey Albershteyn <aalbersh@kernel.org>, Carlos Maiolino <cem@kernel.org>,
 david@fromorbit.com, dsterba@suse.cz,
 Andrey Albershteyn via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>, Eric Biggers <ebiggers@kernel.org>,
 tytso@mit.edu, linux-ext4 <linux-ext4@vger.kernel.org>,
 Christoph Hellwig <hch@lst.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 08:57:50PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Should xfs_fsverity_metadata_offset() live in kernel-only fs/xfs/ rather than
> shared fs/xfs/libxfs/?
> 
> Files under fs/xfs/libxfs/ are synced with userspace xfsprogs, where
> <linux/fsverity.h> and VFS i_size_read(VFS_IC(ip)) are kernel-only and
> headers do not include xfs_platform.h.  No libxfs code calls this helper, and
> xfs_verity.h does not use anything from <linux/fsverity.h> itself (leaving
> fs/xfs/xfs_iomap.c relying on it transitively).

I guess you already did an attempted userspace port?  The above does
sounds sensible to me, as <linux/*.h> includes are a major pain for
libxfs resync, though.

> [Severity: Medium]
> Now that xfs_bmbt_to_iomap() sets IOMAP_F_FSVERITY, can
> iomap_read_folio_iter() mark uninitialized page-cache folios uptodate on a
> hole when ctx->vi is NULL?
> 
> fs/iomap/buffered-io.c:iomap_read_folio_iter() {
>     ...
> 		if ((iomap->flags & IOMAP_F_FSVERITY) &&
> 		    iomap->type == IOMAP_HOLE) {
> 			if (ctx->vi)
> 				fsverity_fill_zerohash(folio, poff, plen,
> 						       ctx->vi);
> 			iomap_set_range_uptodate(folio, poff, plen);
>     ...
> }
> 
> When opening a cold S_VERITY inode, fsverity_file_open() ->
> xfs_fsverity_get_descriptor() reads the descriptor via
> fsverity_pagecache_read() while fsverity_active(inode) is true and ctx->vi is
> still NULL.  On a crafted XFS image whose descriptor range spans hole blocks
> overlapping the Merkle tree offset, those unzeroed folios are cached as
> uptodate and later copied to userspace by FS_IOC_READ_VERITY_METADATA in
> fsverity_read_merkle_tree().
> 
> Adding an else branch calling folio_zero_range(folio, poff, plen) when
> ctx->vi is NULL avoids caching uninitialized memory.

This does sound reasonable.

> [Severity: Medium]
> Does keeping i_size unchanged for IOMAP_F_FSVERITY writes cause
> xfs_ioend_is_append() to misfire on every fs-verity metadata ioend?
> 
> Because fs-verity metadata lives at offsets at or above
> round_up(i_size, XFS_FSVERITY_START_ALIGN) and i_disk_size stays at i_size,
> xfs_ioend_is_append() always evaluates to true for metadata ioends during
> FS_IOC_ENABLE_VERITY.  In xfs_end_ioend_write(), every completed metadata
> ioend then calls xfs_setfilesize(), allocating a tr_fsyncts transaction and
> taking XFS_ILOCK_EXCL only to see xfs_new_eof() return 0 and cancel the
> transaction; xfs_ioend_needs_wq_completion() also needlessly routes
> non-unwritten metadata ioends to mp->m_unwritten_workqueue.
> 
> Clamping the ioend end offset to i_size_read(ioend->io_inode) or excluding
> fs-verity metadata offsets in xfs_ioend_is_append() would avoid this extra
> transaction and lock churn.

The latter does sounds reasonable to me.


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
