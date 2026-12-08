Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16FE4606A32F
	for <linux-f2fs-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PUukF5x8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=f4rpaY9a;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Ky0s5o7D;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fygL3msr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0U+62Ezd69t7IysGZ9QzeSZeFRSVIsqxFpK01U7QTa8=; b=PUukF5x8LjhQhlPFO8Z7U3YWBT
	4L9jcFnFtsX/0RDh0Vkp9L+cCCKDnJ7ifRiU2f7yUDG/5eV7VgSpIN2skCLU3GADuTWudJ74QGdZa
	svbybg7ZmbEK1d9htmkiBSwizkh6AdzG4RrUPwTXG5iYPSP2YnFBWTESDOBDod/rdjFQ=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaspo-000000003PK-3cfS;
	Tue, 08 Dec 2026 10:54:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xaspn-000000003PD-2ofP
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 10:54:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OJ6482PG9gXUlitY2fNUrw+8T5JBXVqvXpuDCdtpQGM=; b=f4rpaY9a4lQ1+JDZmHUSuocw1V
 BuNEw41Tjc43mascQhjKxHE0xmZulYAurw4puE9L9q7sep0cddD7QmlT5YEKmyFQeaWUs1wIQar8f
 ULH1bSN+kzNWaXfRbQR1TkbUXjgeXP07i8el8/M0W5IvfNqUD8IivJLDl5k2G8iQAONk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OJ6482PG9gXUlitY2fNUrw+8T5JBXVqvXpuDCdtpQGM=; b=Ky0s5o7DLV9uXtwz1aO08SaQgU
 UxC4x4PL9RDerT/kinBpurqeB/1P5CVMB1JSO7Ra8oP1LYmKq7VnFyd6D2lomEad8S1IpX3MlTUIN
 8HpjQYBYpOJfxo7ClrEXT8U1u3ocgbQS8ov3/jrJMmS7yq1OH9yDPog9Okj+01GZN6Qs=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaspm-000000000Cv-1AtU
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 10:54:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E27BB4113D;
 Tue,  8 Dec 2026 10:54:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53DF81F0092B;
 Tue,  8 Dec 2026 10:54:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796727244;
 bh=OJ6482PG9gXUlitY2fNUrw+8T5JBXVqvXpuDCdtpQGM=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=fygL3msrpPz7Yj6emTrxHLl+1mNbdhVs13Uxb8tv9ydr56ckZ8c25vKbzONU0z4Qe
 ytAhDpE1y6DbQcazHrVkcTkn/7lhR0Hke7HKqtIVTYweZ2/T/yh46Z4XxAQE9/I7Z/
 LzImXIqYt21lPgWmuxU2hWOR9uIBOshByIyQUtiEbro72jqimjfoTeRSX70uv8HId4
 1rk7DxjPKCkaFaxzJzPDQdmWcdodpb4UxcRYTOEhbVwV1j0iH7CZ4nqvLvHj6j5fxA
 3hskfVrrhlyS6clp8pKuXcj9GRZ+hy4DJnIVYWoEy92vZlXpxizLKoigNpfcExkBzZ
 INcA+hEh65yiA==
Date: Tue, 8 Dec 2026 11:53:59 +0100
To: Christoph Hellwig <hch@lst.de>
Message-ID: <axfdeehTVQM2MvTd@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-13-aalbersh@kernel.org>
 <sashiko-outbox-255084@kernel.org> <20261208073514.GB29399@lst.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261208073514.GB29399@lst.de>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaspm-000000000Cv-1AtU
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
From: Andrey Albershteyn via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: fsverity <fsverity@lists.linux.dev>, Christian Brauner <brauner@kernel.org>,
 sashiko-reviews@lists.linux.dev, tytso@mit.edu,
 Carlos Maiolino <cem@kernel.org>, david@fromorbit.com, dsterba@suse.cz,
 Andrey Albershteyn via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>, Eric Biggers <ebiggers@kernel.org>,
 linux-ext4 <linux-ext4@vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-08 08:35:14, Christoph Hellwig wrote:
> On Mon, Dec 07, 2026 at 08:57:50PM +0000, sashiko-bot@kernel.org wrote:
> > [Severity: Low]
> > Should xfs_fsverity_metadata_offset() live in kernel-only fs/xfs/ rather than
> > shared fs/xfs/libxfs/?
> > 
> > Files under fs/xfs/libxfs/ are synced with userspace xfsprogs, where
> > <linux/fsverity.h> and VFS i_size_read(VFS_IC(ip)) are kernel-only and
> > headers do not include xfs_platform.h.  No libxfs code calls this helper, and
> > xfs_verity.h does not use anything from <linux/fsverity.h> itself (leaving
> > fs/xfs/xfs_iomap.c relying on it transitively).
> 
> I guess you already did an attempted userspace port?  The above does
> sounds sensible to me, as <linux/*.h> includes are a major pain for
> libxfs resync, though.

yeah make sense

*i moved it to xfs_verity.c/h because something in libxfs was using
it (xfs_bmap maybe?). But now this user is gone so this can move back

> 
> > [Severity: Medium]
> > Now that xfs_bmbt_to_iomap() sets IOMAP_F_FSVERITY, can
> > iomap_read_folio_iter() mark uninitialized page-cache folios uptodate on a
> > hole when ctx->vi is NULL?
> > 
> > fs/iomap/buffered-io.c:iomap_read_folio_iter() {
> >     ...
> > 		if ((iomap->flags & IOMAP_F_FSVERITY) &&
> > 		    iomap->type == IOMAP_HOLE) {
> > 			if (ctx->vi)
> > 				fsverity_fill_zerohash(folio, poff, plen,
> > 						       ctx->vi);
> > 			iomap_set_range_uptodate(folio, poff, plen);
> >     ...
> > }
> > 
> > When opening a cold S_VERITY inode, fsverity_file_open() ->
> > xfs_fsverity_get_descriptor() reads the descriptor via
> > fsverity_pagecache_read() while fsverity_active(inode) is true and ctx->vi is
> > still NULL.  On a crafted XFS image whose descriptor range spans hole blocks
> > overlapping the Merkle tree offset, those unzeroed folios are cached as
> > uptodate and later copied to userspace by FS_IOC_READ_VERITY_METADATA in
> > fsverity_read_merkle_tree().
> > 
> > Adding an else branch calling folio_zero_range(folio, poff, plen) when
> > ctx->vi is NULL avoids caching uninitialized memory.
> 
> This does sound reasonable.

I don't think it's real. Sashiko is correct that we can mark these
pages as uptodate, but I don't think ioctl() would be able to expose
these to userspace as we need a valid fsverity descriptor to
complete that ioctl(). Which we would fail to get when opening the
file for ioctl().

> 
> > [Severity: Medium]
> > Does keeping i_size unchanged for IOMAP_F_FSVERITY writes cause
> > xfs_ioend_is_append() to misfire on every fs-verity metadata ioend?
> > 
> > Because fs-verity metadata lives at offsets at or above
> > round_up(i_size, XFS_FSVERITY_START_ALIGN) and i_disk_size stays at i_size,
> > xfs_ioend_is_append() always evaluates to true for metadata ioends during
> > FS_IOC_ENABLE_VERITY.  In xfs_end_ioend_write(), every completed metadata
> > ioend then calls xfs_setfilesize(), allocating a tr_fsyncts transaction and
> > taking XFS_ILOCK_EXCL only to see xfs_new_eof() return 0 and cancel the
> > transaction; xfs_ioend_needs_wq_completion() also needlessly routes
> > non-unwritten metadata ioends to mp->m_unwritten_workqueue.
> > 
> > Clamping the ioend end offset to i_size_read(ioend->io_inode) or excluding
> > fs-verity metadata offsets in xfs_ioend_is_append() would avoid this extra
> > transaction and lock churn.
> 
> The latter does sounds reasonable to me.
> 

yeah, make sense

-- 
- Andrey


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
