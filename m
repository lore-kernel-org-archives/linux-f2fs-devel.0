Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 093AE606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 31 Dec 2026 23:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=G9nOx3Ql;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OrwTanFi;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=l1qp5+kn;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BF4pmOaT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9jW/55bX43zPMGO+IQtHj65WwnxtJ0BtkNMqqlwA8aY=; b=G9nOx3Ql5GZCEvOiu0yTWA2CXt
	IJAmGunC8g7GMxLl8XtJX1HlWWUhyL+UEZMq6mw7+QjKd72W5z7DMTIdFCQmawv63841gD7Q7UgVh
	Ol5hVWsNMEJJH+B44dn6nEFzXs9lMmkwb4XHyyI7mFTa/Ne9tfZo2A6vlTJmT6naJ/88=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xjPco-000000002j4-3v9k;
	Thu, 31 Dec 2026 23:32:02 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <jaegeuk@kernel.org>) id 1xjPcn-000000002iq-2IPQ
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 23:32:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=tSE5OISiAwWRwIuEdhOdl8nuBM46S1Ds5YY5unPoDAQ=; b=OrwTanFizqL6gB0e8gyTTbbko3
 5gvqKU47sYbmKGV9bQ1ZSeNUXXB0NtTgsDvKpNLLPrMuirC8Mc4Xx4065bVy3+5uyB4H8A13tvR3G
 QmvtWCkBnx8bsrr93WEFPKQtFxmd3cDWrcAxZaADCU9bq/gIxT9U5+D/DgkQzdcUd7i8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=tSE5OISiAwWRwIuEdhOdl8nuBM46S1Ds5YY5unPoDAQ=; b=l1qp5+knDleMA2G90I+fIBbK9K
 G9QtyvbnvUwtebdiWKiGevT713JieiP5137XqK7mFHrRAnw3KC1w9jj+LkIQ172oLbR3hNNzrz4a8
 XZTSzSB3V1waCFr3ZA6pQw1O8zCP8iK6wma6yov1VX+LzA/BIy59GeQbTA3qWEYSfgLA=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xjPcm-0000000079H-3a0D
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 23:32:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2CFCC600E4;
 Thu, 31 Dec 2026 23:31:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C47001F000C4;
 Thu, 31 Dec 2026 23:31:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798759914;
 bh=tSE5OISiAwWRwIuEdhOdl8nuBM46S1Ds5YY5unPoDAQ=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=BF4pmOaTFkmC6Z4b8A2oNOR/eJrkZmxx71oKJAx8DamBiuiJcHS6f+R/GSG5FoOBw
 jqAe9K90tHJXvkvS6hpU5xdGf8n4LBuZUcgZf0qnqkCEz9o2Ecr1cR4TfFBi/NtQM/
 U2LlNo64+leYUKQw6WQI04L/6Qm2blFEMPlYYqDCm+XJK2nbx52jxbAbY0D07Puhaj
 9AEQfcbmNcS7hz4MS+kKW6IoI0LIgSY6j2mMnS1aoZaH62Zta/Kug6uU5IMCXyMVDw
 nuoGSdPhMCGEv4rmN8aVJBXMdajhd7ujWXK8gDLx0PXenH3EL5IuywvXu0AfiPi4tf
 qhLKMVMwm+Stg==
Date: Thu, 31 Dec 2026 23:31:54 +0000
To: Hungyu Lin <dennylin0707@gmail.com>
Message-ID: <20261231233017.98867359fafc@kernel.org>
References: <20261229215003.15880-1-dennylin0707@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261229215003.15880-1-dennylin0707@gmail.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xjPcm-0000000079H-3a0D
Subject: Re: [f2fs-dev] [PATCH v3] f2fs: read atomic replacements through
 the COW inode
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
Cc: linux-kernel@vger.kernel.org, daehojeong@google.com,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29, Hungyu Lin wrote:
> Starting an atomic replacement drops the page cache and resets i_size,
> but keeps the original block mappings so the operation can be aborted.
> After a sparse write extends the replacement, buffered reads still use
> those original mappings for the skipped range and cache the old data.
> Commit removes the old gap mappings, but the cached data remains visible
> even after reopening the file. A subsequent partial write to the gap can
> write those stale bytes back to disk.
>
> Resolve buffered reads through the COW inode during atomic replacement,
> in both f2fs_read_single_page() and f2fs_read_data_large_folio(), so
> unwritten ranges are read as holes. Keep using the original inode for
> the read bio and its encryption context. Once FI_ATOMIC_COMMITTED is set,
> use the newly committed original mappings again.
>
> f2fs_commit_atomic_write() sets FI_ATOMIC_COMMITTED before it removes
> the old gap mappings. Hold the mapping invalidate lock while committing,
> as f2fs_abort_atomic_write_locked() does, so that buffered reads cannot
> map those blocks in between.
>
> A backport to a kernel without commit d848dac0ab70 ("f2fs: support
> subpage blocks in atomic writes") also needs the invalidate lock in the
> abort path. Without it, a read racing with an abort can map the COW
> blocks after truncate_inode_pages() and bring the aborted data back into
> the page cache. After a commit, f2fs_abort_atomic_write() clears
> FI_ATOMIC_COMMITTED before FI_ATOMIC_REPLACE, and a read in between can
> map the emptied COW inode and cache zeroes for committed blocks.
>
> Fixes: 41e8f85a75fc ("f2fs: introduce F2FS_IOC_START_ATOMIC_REPLACE")
> Cc: stable@kernel.org # see patch description, needs adjustments for <= 7.4
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
> Reviewed-by: Daeho Jeong <daehojeong@google.com>
> ---
> v2 -> v3:
> - Note what a backport needs, as asked by Daeho.
> - Add Daeho's Reviewed-by.
> - Rebase onto the f2fs dev branch. No code change.
>
> v1 -> v2:
> - Rebase onto the f2fs dev branch.
> - Also map through the COW inode in f2fs_read_data_large_folio().
> - Drop the invalidate lock from f2fs_abort_atomic_write(); the callers
>   take it since "f2fs: support subpage blocks in atomic writes".
>
> v2: https://lore.kernel.org/linux-f2fs-devel/20261120110213.68391-1-dennylin0707@gmail.com/
> v1: https://lore.kernel.org/linux-f2fs-devel/20261104191621.89561-1-dennylin0707@gmail.com/
>
>  fs/f2fs/data.c    | 14 ++++++++++++--
>  fs/f2fs/segment.c |  2 ++
>  2 files changed, 14 insertions(+), 2 deletions(-)
>
> diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
> index 404d0b08cc71..3f1f8cf5b239 100644
> --- a/fs/f2fs/data.c
> +++ b/fs/f2fs/data.c
> @@ -2711,6 +2711,14 @@ static inline blk_opf_t f2fs_ra_op_flags(struct readahead_control *rac)
>  	return rac ? REQ_RAHEAD : 0;
>  }
>  
> +static struct inode *f2fs_read_map_inode(struct inode *inode)
> +{
> +	if (is_inode_flag_set(inode, FI_ATOMIC_REPLACE) &&
> +	    !is_inode_flag_set(inode, FI_ATOMIC_COMMITTED))
> +		return F2FS_I(inode)->cow_inode;
> +	return inode;
> +}
> +
>  static int f2fs_read_single_page(struct inode *inode, struct fsverity_info *vi,
>  				 struct folio *folio, unsigned int nr_pages,
>  				 struct f2fs_map_blocks *map,
> @@ -2756,7 +2764,8 @@ static int f2fs_read_single_page(struct inode *inode, struct fsverity_info *vi,
>  	map->m_lblk = block_in_file;
>  	map->m_len = last_block - block_in_file;
>  
> -	ret = f2fs_map_blocks(inode, map, F2FS_GET_BLOCK_DEFAULT);
> +	ret = f2fs_map_blocks(f2fs_read_map_inode(inode), map,
> +			      F2FS_GET_BLOCK_DEFAULT);
>  	if (ret)
>  		goto out;
>  got_it:
> @@ -3551,7 +3560,8 @@ static int f2fs_read_data_large_folio(struct inode *inode,
>  		map.m_lblk = index;
>  		map.m_len = max_nr_blocks;
>  
> -		ret = f2fs_map_blocks(inode, &map, F2FS_GET_BLOCK_DEFAULT);
> +		ret = f2fs_map_blocks(f2fs_read_map_inode(inode), &map,
> +				      F2FS_GET_BLOCK_DEFAULT);
>  		if (ret)
>  			goto err_out;
>  got_it:
> diff --git a/fs/f2fs/segment.c b/fs/f2fs/segment.c
> index 6f4bdaec2470..0d43f6ec5f08 100644
> --- a/fs/f2fs/segment.c
> +++ b/fs/f2fs/segment.c
> @@ -417,11 +417,13 @@ int f2fs_commit_atomic_write(struct inode *inode)
>  		return err;
>  
>  	f2fs_down_write(&fi->i_gc_rwsem[WRITE]);
> +	filemap_invalidate_lock(inode->i_mapping);
>  	f2fs_lock_op(sbi, &lc);
>  
>  	err = __f2fs_commit_atomic_write(inode);
>  
>  	f2fs_unlock_op(sbi, &lc);

As Sashiko pointed out, we need to add this?

Daeho, wdyt?

    if (err)
        f2fs_abort_atomic_write(inode, true);

> +	filemap_invalidate_unlock(inode->i_mapping);
>  	f2fs_up_write(&fi->i_gc_rwsem[WRITE]);
>  
>  	return err;
>
> base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
