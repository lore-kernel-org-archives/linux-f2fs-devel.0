Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F17E606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:18:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=WZWlsvII;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VnBGM9TK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JAuMi8Xi;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhgxgQc9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KdXT+bU5bOf0civb2G4Huy5APFdfMbRZbKtdQQqrzzE=; b=WZWlsvIIUPQohB5fzKJvzAa7/8
	8cGHLhCBur8RLqtOGcoBVhZnBTO43RAxq/frnrdymZogErM98xFZmR9MYSn2RIPQlKK6rZWR98Kpr
	vjZ7Glg6C6sDCkA6S92gE1yLB4wh9cxEpFh6cZOy3zGZxDLiByH3Mf1inGWaYOb2GYEM=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbhmm-000000004AP-1kuD;
	Thu, 10 Dec 2026 17:18:28 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <jaegeuk@kernel.org>) id 1xbhmk-000000004A9-2t7B
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 17:18:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MfZzpirbxfsijiKPWrj9bwPLrxWBEaVeJV0mwEjeAnc=; b=VnBGM9TKTaAtuPHay1gHqbf7Wb
 4sBLM2E304wDki9Zo8e3l001ZHnj/M28cRWUzs9FC0Wnguz6evmOA81Bw3b+v/xuyo+LTY/ebLYul
 KE21GNqLZVn3PVacIGbW7k55CyJPNC8MYCsxbPKC3pytKjFIy+f4i1Rk/2qU+W3tsMDo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MfZzpirbxfsijiKPWrj9bwPLrxWBEaVeJV0mwEjeAnc=; b=JAuMi8Xi2w7UsNnviV5JVokNZt
 OQ4DX7m/Oz4mmo8cligaV4QBn16WA5UCAPSAEWJe+m0QCc9t8wSbjaEccbnDBwpFKDhXpTf8Y/bt1
 ZbGopqKjiuvHtJd1X9+CbNIfcRjmUOGt9G5tigxJ6QJM+VYblkwm529AuQczfR7PFq3c=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbhmi-0000000007k-08Kg
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 17:18:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5C5EA6151D;
 Thu, 10 Dec 2026 17:18:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBFFB1F0092B;
 Thu, 10 Dec 2026 17:18:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796923098;
 bh=MfZzpirbxfsijiKPWrj9bwPLrxWBEaVeJV0mwEjeAnc=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=AhgxgQc9qRBECZH4FW5XVKL5tO315n/MgOtO7bPtYKjt9kUbYWVYo2cgaB+zPSCtP
 BN8qc4iaOne+Zdd80AIHiyle14QR++k9Jh70pwsgg7PUcyT5c8xr+1O9+Xmd78yaIx
 KkgHjnaIzYc4DjIhMgteZ8gVnOZS+hUAGu4k24c4AmdEPQa3KaAuJr7OKFOrMTKJlS
 8x8LpHyQo5Wxr2rqeBNR8u3ygmthGZar7t2aWGsTyHAQewNRbOJM86UW8hacuj5Oes
 iGBVGpFVY4yxqf6AIjVl6x0zVNCo0wbQGMz4kbPNsS9HkRVbTNvmKsBHzp25F9g9Rz
 BPukwaMj44P0Q==
Date: Thu, 10 Dec 2026 17:18:16 +0000
To: Jan Prusakowski <jprusakowski@google.com>
Message-ID: <axre2EPuMfozL7SL@google.com>
References: <20261019130241.3751829-1-jprusakowski@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261019130241.3751829-1-jprusakowski@google.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbhmi-0000000007k-08Kg
Subject: Re: [f2fs-dev] [PATCH] f2fs: fix stale extent cache in inode page
 after truncation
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
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Still a problem?

On 10/19, Jan Prusakowski via Linux-f2fs-devel wrote:
> During generic/475 (fsstress with dm-error), orphan inode recovery on
> remount can fail in sanity_check_extent_cache() with a stale on-disk
> extent (ri->i_ext) whose blocks have already been invalidated in the SIT
> bitmap:
> 
>   F2FS-fs (dm-0): Inconsistent error blkaddr:212341, sit bitmap:0
>   F2FS-fs (dm-0): sanity_check_extent_cache: inode (ino=14f2) extent info
>                   [212341, 109, 1] is incorrect, run fsck to fix
> 
> This happens for two reasons:
> 
> 1. In f2fs_drop_inode(), when an unlinked inode has I_SYNC set by a
>    concurrent __writeback_single_inode(), f2fs_destroy_extent_node() only
>    frees the rbtree nodes while leaving et->largest intact and without
>    setting FI_NO_EXTENT. Concurrent writeback in f2fs_write_inode() ->
>    f2fs_update_inode_page() can race with f2fs_truncate() and write a
>    stale et->largest into ri->i_ext after blocks have been invalidated in
>    the SIT bitmap. Call f2fs_drop_extent_tree() instead so FI_NO_EXTENT
>    is set and et->largest.len is zeroed before truncation.
> 
> 2. During truncation (including f2fs_evict_inode() -> f2fs_delete_inode()
>    -> f2fs_truncate() where I_FREEING is set and f2fs_pre_evict_inode()
>    has already destroyed the in-memory extent_tree),
>    f2fs_truncate_data_blocks_range() clears ri->i_addr[] directly in the
>    inode cached block (marking ientry dirty) and invalidates the blocks
>    in the SIT bitmap, but does not call f2fs_update_inode() to
>    synchronize ri->i_ext in ientry. Because igrab() returns NULL for an
>    I_FREEING inode, both f2fs_sync_inode_meta() and flush_dirty_inode()
>    skip the inode if a checkpoint or node writeback occurs before
>    f2fs_remove_inode_page() completes, persisting ientry with truncated
>    ri->i_addr[] and a stale ri->i_ext.
> 
> Fix this by:
> - Calling f2fs_drop_extent_tree() instead of f2fs_destroy_extent_node()
>   in f2fs_drop_inode().
> - Updating the inode cached block via f2fs_update_inode() in
>   f2fs_truncate_data_blocks_range() when truncating blocks in the inode
>   cached block, as well as in f2fs_do_truncate_blocks() and
>   f2fs_truncate_inode_blocks() when FI_DIRTY_INODE is set.
> 
> Fixes: 3e72f721390d ("f2fs: use extent_cache by default")
> Assisted-by: LLM
> Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
> ---
>  fs/f2fs/file.c  | 4 ++++
>  fs/f2fs/node.c  | 5 +++++
>  fs/f2fs/super.c | 2 +-
>  3 files changed, 10 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> index 3b5ad281b518..b7a404d0efc6 100644
> --- a/fs/f2fs/file.c
> +++ b/fs/f2fs/file.c
> @@ -796,6 +796,8 @@ void f2fs_truncate_data_blocks_range(struct dnode_of_data *dn, int count)
>  		f2fs_update_read_extent_cache_range(dn, fofs, 0, len);
>  		f2fs_update_age_extent_cache_range(dn, fofs, len);
>  		dec_valid_block_count(sbi, dn->inode, nr_free);
> +		if (IS_INODE(sbi, dn->node_entry))
> +			f2fs_update_inode(dn->inode, dn->node_entry);
>  	}
>  	dn->ofs_in_node = ofs;
>  
> @@ -885,6 +887,7 @@ int f2fs_do_truncate_blocks(struct inode *inode, u64 from, bool lock)
>  		f2fs_update_time(sbi, REQ_TIME);
>  
>  		f2fs_drop_extent_tree(inode);
> +		f2fs_update_inode(inode, ientry);
>  
>  		f2fs_put_cache(ientry, true);
>  		goto out;
> @@ -892,6 +895,7 @@ int f2fs_do_truncate_blocks(struct inode *inode, u64 from, bool lock)
>  
>  	if (f2fs_has_inline_data(inode)) {
>  		f2fs_truncate_inline_inode(inode, ientry, from);
> +		f2fs_update_inode(inode, ientry);
>  		f2fs_put_cache(ientry, true);
>  		truncate_page = true;
>  		goto out;
> diff --git a/fs/f2fs/node.c b/fs/f2fs/node.c
> index 424e95ca5878..27ccc175c282 100644
> --- a/fs/f2fs/node.c
> +++ b/fs/f2fs/node.c
> @@ -1315,6 +1315,11 @@ int f2fs_truncate_inode_blocks(struct inode *inode, pgoff_t from)
>  		nofs += err;
>  	}
>  fail:
> +	if (is_inode_flag_set(inode, FI_DIRTY_INODE)) {
> +		f2fs_lock_cache(entry);
> +		f2fs_update_inode(inode, entry);
> +		f2fs_unlock_cache(entry);
> +	}
>  	f2fs_put_cache(entry, false);
>  	trace_f2fs_truncate_inode_blocks_exit(inode, err);
>  	return err > 0 ? 0 : err;
> diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
> index 773b12ea29c0..acefc1378a6a 100644
> --- a/fs/f2fs/super.c
> +++ b/fs/f2fs/super.c
> @@ -1888,7 +1888,7 @@ static int f2fs_drop_inode(struct inode *inode)
>  			spin_unlock(&inode->i_lock);
>  
>  			/* should remain fi->extent_tree for writepage */
> -			f2fs_destroy_extent_node(inode);
> +			f2fs_drop_extent_tree(inode);
>  
>  			sb_start_intwrite(inode->i_sb);
>  			f2fs_i_size_write(inode, 0);
> -- 
> 2.56.0.176.g3575e65682-goog
> 
> 
> 
> _______________________________________________
> Linux-f2fs-devel mailing list
> Linux-f2fs-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
