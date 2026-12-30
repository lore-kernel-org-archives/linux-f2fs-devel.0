Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 194F1606A689
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 30 Dec 2026 20:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=AnZ6aqFK;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CMKkarL1;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Ab8oUQOO;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzQlN1kk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ya4cIS5skTbD+eBD3l8oj9vL2iD32sjnCtATjbwERxk=; b=AnZ6aqFK1Me/k9AwTsuRApYa0C
	VFysJC8CwHm5gZvkRCINX3hxi7CWMwttEAcXXAcJtiFGIvsgTXFSr0ZuPh/MOEGh8u9YMy3n7nZVy
	uGX0RHy6ui8ac3/tFmhW6cjNcAem79B7TppasQC+yQxUUYpcY0ae2arWGF4ZOX+OY0ZM=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xj0KH-000000002tP-0wrn;
	Wed, 30 Dec 2026 20:31:13 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ebiggers@kernel.org>) id 1xj0KF-000000002tJ-2KO3
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 20:31:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+BiK4RmCbVhT0Jilo5Lwv2US5eHZOvZPY7bvQSLYceE=; b=CMKkarL1DxWEgDQNiYcuQGpy9N
 S4A8z1g2txx6IYBPPJmghd+tN/Z56rAWCLIjcLNJXhJcxZJuSE2UeyCat2oQqUH+bPrUAJgEEUezH
 N26gQI34bEWeq0nF3IZ7in6YpqToO7PNWC2uGKQc+uYFWXENQhJhLAl4O3OQmFEeSv+s=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+BiK4RmCbVhT0Jilo5Lwv2US5eHZOvZPY7bvQSLYceE=; b=Ab8oUQOOQ7yi8bBljWhNtlhLRT
 iCFnQul3f8F2uSvYyyq9caM7JemkWTpk/qANEvG9KXfQJhGtlwTb9QuX6DgZjosURkYoV8dnomjfY
 45U9cdgUN76qPG8cIqtZQ66nfqhEwh3cJoLhsFGm44mmLCgrUwNZ+ZtTfFE/IPzDOxpI=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xj0KE-000000003xq-0e1f
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 20:31:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BC06841B1F
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 20:31:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D8551F000DA;
 Wed, 30 Dec 2026 20:31:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798662664;
 bh=+BiK4RmCbVhT0Jilo5Lwv2US5eHZOvZPY7bvQSLYceE=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=DzQlN1kkHG68/XktkwLHNkltolem4pVPCCi8WEoyb/NHZ+3DNrryG1cWv730HbZha
 +JHHfFTFwKpvOkAqMC2TC0EdUDUPFomFU9L+W3BjKlqIl61nAyG8yMoYBU1P//Hf97
 KTdNBevRBpU5qm3C3YkCVx33MYpGT2GE+IXhDONZZy+9xc++weoHCIutwZ+fWkZXZG
 PCZ3ulwAtn+OghffBWXKucJgT6JTcDp29nxNIujTyBpQulxQO/SUln6CWZ9/7Pmo9+
 qPoS/2hS0fW340oWSTNhEG2kwLn/NCujTGl8KHGCKmaCcBzWh08OjXaAsfa+xt8hWX
 SeApvbZrQI92Q==
Date: Wed, 30 Dec 2026 12:31:03 -0800
To: Jaegeuk Kim <jaegeuk@kernel.org>
Message-ID: <20261230203103.GA2538@quark>
References: <20261230192004.2433114-1-jaegeuk@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261230192004.2433114-1-jaegeuk@kernel.org>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xj0KE-000000003xq-0e1f
Subject: Re: [f2fs-dev] [PATCH] f2fs: unify bio crypt context setup and
 merge checks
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
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 07:20:04PM +0000, Jaegeuk Kim via Linux-f2fs-devel wrote:
> Currently, f2fs_set_bio_crypt_ctx() is duplicated right after every
> __bio_alloc() call in the page I/O paths (f2fs_submit_page_bio(),
> f2fs_merge_page_bio(), and f2fs_submit_page_write()), while
> f2fs_crypt_mergeable_bio() is checked alongside io_is_mergeable() in
> f2fs_submit_page_write(). Meanwhile, the cache I/O paths
> (f2fs_submit_cache_read() and f2fs_submit_cache_write()) bypass both
> helpers even for GC data I/O where fio->folio is populated.
> 
> Move f2fs_set_bio_crypt_ctx() into __bio_alloc() and
> f2fs_crypt_mergeable_bio() into io_is_mergeable(), guarded by
> fio->folio so that metadata and node cache I/O are unaffected while
> all folio-backed I/O (including cache-based GC data I/O) goes through
> the same crypto context and mergeability helpers.
> 
> Also simplify io_is_mergeable() to check !io->bio internally, drop the
> now-unused fio_lblk local variables, and use folio_inode() in
> add_ipu_page().
> 
> No functional change.
> 
> Signed-off-by: Jaegeuk Kim <jaegeuk@kernel.org>
> ---
>  fs/f2fs/data.c | 76 ++++++++++++++++++++++++--------------------------
>  1 file changed, 36 insertions(+), 40 deletions(-)
> 
> diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
> index c5957a149cfd..b60560e8f7ba 100644
> --- a/fs/f2fs/data.c
> +++ b/fs/f2fs/data.c
> @@ -624,6 +624,21 @@ static blk_opf_t f2fs_io_flags(struct f2fs_io_info *fio)
>  	return op_flags;
>  }
>  
> +static void f2fs_set_bio_crypt_ctx(struct bio *bio, const struct inode *inode,
> +				  pgoff_t first_idx,
> +				  const struct f2fs_io_info *fio,
> +				  gfp_t gfp_mask)
> +{
> +	/*
> +	 * The f2fs garbage collector sets ->encrypted_page when it wants to
> +	 * read/write raw data without encryption.
> +	 */
> +	if (!fio || (!fio->encrypted_page && !fio->is_cache))
> +		fscrypt_set_bio_crypt_ctx(bio, inode,
> +				(loff_t)first_idx << inode->i_blkbits,
> +				gfp_mask);
> +}

The comments in both f2fs_set_bio_crypt_ctx() and
f2fs_crypt_mergeable_bio() should be updated to mention ->is_cache too.

As a separate cleanup, ->encrypted_page appears to be dead code since
commit 7a1cf2a76b710 ("f2fs: cache: use meta cache").

> +static bool io_is_mergeable(struct f2fs_sb_info *sbi,
>  					struct f2fs_bio_info *io,
>  					struct f2fs_io_info *fio,
>  					block_t last_blkaddr,
>  					block_t cur_blkaddr)
>  {
> -	if (!page_is_mergeable(sbi, bio, last_blkaddr, cur_blkaddr))
> +	if (!io->bio)
> +		return true;
> +	if (!page_is_mergeable(sbi, io->bio, last_blkaddr, cur_blkaddr))
> +		return false;
> +	if (!io_type_is_mergeable(io, fio))
>  		return false;
> -	return io_type_is_mergeable(io, fio);
> +	if (fio->folio &&
> +	    !f2fs_crypt_mergeable_bio(io->bio, fio_inode(fio),
> +			fio->is_cache ? 0 : F2FS_FIO_LBLK(fio), fio))
> +		return false;
> +	return true;
>  }

Returning true from io_is_mergeable() when !io->bio is confusing, since
there is no bio to merge into.

Better to keep 'if (io->bio && !io_is_mergeable(...))' in the two
callers, while still dropping the redundant 'struct bio *bio' parameter.

>  			if (f2fs_crypt_mergeable_bio(*bio,
> -					fio_folio->mapping->host,
> +					folio_inode(fio_folio),
>  					fio_lblk, fio) &&

This is an unrelated change and the only folio_inode() call in fs/f2fs/,
whereas the rest of the file uses fio_inode(fio).  Perhaps use
fio_inode(fio) consistently.

- Eric


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
