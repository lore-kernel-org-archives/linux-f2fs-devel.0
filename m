Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56750606A683
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 30 Dec 2026 07:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Kt4iifib;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JvZUfWc6;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bnntyiOh;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYlkMdPK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=P1oF0tnj4ISt4za0tzSOY2ZtaNDzn15fQM2wLUe5hrk=; b=Kt4iifibjlPEtS
	PUtFauUgR07KLDJmjTjDt585W28h6ow3SE0Q5QplDbbm8sKBtjzx4tG+d3QSDv41PROdLCsmPJs//
	rvO8MH6vQTT25XXxWzMuJ9/Rxx3uyOMZ5mMQAOspClo3v/FLg8c0UfEh1dOJ0QefDyMerx7Ucddpu
	yXI=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xioQ4-0000000084L-41EB;
	Wed, 30 Dec 2026 07:48:24 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xioQ3-0000000084E-2Tjy
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 07:48:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=quXwnLtVWqsqSRkgulBkrC0X4cXgU75V81q0zVxru14=; b=JvZUfWc6JRWyeT1SapJ9eMR0Or
 ZASAfySTGzMCYGFvIlFWjw3jZIdtk5HSJO5t8UnVP1KeMnyu6ue/xIBlvs1+zRnnZ+s/mzDo3onh1
 9LZWNrwV2t9d73MMB9URLV3RN0ylOqEDAl33RaIpiUDPhZ0dfJMypQJI8aRKWSximBcM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=quXwnLtVWqsqSRkgulBkrC0X4cXgU75V81q0zVxru14=; b=bnntyiOhswsuEFESqqie4IGjuy
 fhHV6DnRduXuRyhHMFtUhrtNwPmMEamXgl38uL9fjDjWL8dX+sRh2bXRavaaGwfVsxPXK+wFeWktu
 y7GsNu4Zz42uNwb0cX3olq8UZSmZ9T7yMUyO0hp6H2YwR9Fp+a/mIpyz593NJoqCqdXg=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xioQ2-000000001Lb-0b8Z
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 07:48:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 76E6B60D87
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 07:48:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E7E11F000DB;
 Wed, 30 Dec 2026 07:48:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798616896;
 bh=quXwnLtVWqsqSRkgulBkrC0X4cXgU75V81q0zVxru14=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=QYlkMdPKxtdfugJnKWsDS4tbntnBm/ILAvNxbkf652KNIgbam0IyYJMGdEBkwI3Ij
 XTZJGTX62m9+d6EM2ELo1OcD15O1IXvZINvCxB9PlQzrOT710LpiUo8keidXcMW0Wt
 6csXduIqRBNvRoeqhGzRF42LpDV2qzKaWvMrDPh+OMHueObhcysoEgk2lQwZx/xm1k
 QJUIWucwOYB5DawJLfmR+5T2bUVk9cbiP1yt2wz+Uwwn3jR/V5UPV5aMObCHgtJI5C
 ITLbkx1Rk21j6VJKm5OUU/p7wLOH4Vcvl9nNBCjIfKEC9L2AixJw4SgWhHbSnVXhrf
 AddxwxR0L96rA==
Message-ID: <e5b32d62-86cf-4045-a52a-c68e7eae0793@kernel.org>
Date: Wed, 30 Dec 2026 15:48:13 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: jaegeuk@kernel.org
References: <20261218122233.2894155-2-chao@kernel.org>
Content-Language: en-US
In-Reply-To: <20261218122233.2894155-2-chao@kernel.org>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xioQ2-000000001Lb-0b8Z
Subject: Re: [f2fs-dev] [PATCH] f2fs: remove invalid error path in
 __write_node_folio()
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Chao Yu via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Chao Yu <chao@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Jaegeuk,

Please ignore this patch, sorry for the noise.

Because there are two cases can run into new bugon.

Case #1
      - f2fs_recover_fsync_data
       - recover_data
        - do_recover_data            (xattr dnode #1)
         - f2fs_recover_xattr_data
          - f2fs_new_node_cache      (alloc X1, i_xattr_nid = X1)
          - f2fs_mark_cache_dirty    (X1 dirty in NODE_CACHE)
        - do_recover_data            (xattr dnode #2, same inode)
         - f2fs_recover_xattr_data   (prev_xnid = X1)
          - set_node_addr            (NAT[X1] = NULL_ADDR)
          : X1 stays dirty in NODE_CACHE
       - f2fs_write_checkpoint
        - block_operations
         - f2fs_writeback_node_caches
          - __write_node_cache(X1)   (sees ni.blk_addr == NULL_ADDR)

This should be a bug, will fix it w/ a new patch.

Case #2
      Thread A (fsync, strict)       Thread B (ftruncate)
      - f2fs_sync_file
       - f2fs_do_sync_file           (atomic = true)
        - f2fs_fsync_node_caches
         - last_fsync_dnode          (ref on last_entry = N)
                                     - f2fs_setattr
                                      - f2fs_truncate_inode_blocks
                                       - truncate_dnode
                                        - truncate_node (lock N)
                                         - set_node_addr (NAT[N]=NULL_ADDR)
                                         - f2fs_drop_cache_dirty
                                         - f2fs_put_cache (unlock N)
                                         : N->cache is still NODE_CACHE
         - f2fs_lock_cache(N)        (before invalidate or during wb)
         : f2fs_is_node_cache(N) == true
         - f2fs_mark_cache_dirty(N)  (re-dirties N)
         - __write_node_cache(N)     (sees ni.blk_addr == NULL_ADDR)
                                         - f2fs_invalidate_node_cache(N)
                                         : drop_dirty=false skips dirty/wb N

This should be corner case that two threads fsync/ftruncate on the same file
when fsync_mode=strict, I don't think we need to clean up the flow for such
corner case, so it should be fine to keep error handling of NULL_ADDR of node
blkaddr in __write_node_cache().

Thanks,

On 12/18/26 20:22, Chao Yu wrote:
> From: Chao Yu <chao@kernel.org>
> 
> nat.blkaddr will be NULL_ADDR in truncate path, in race condition,
> before __write_node_folio(), we should have checked folio->mapping
> to make sure the node folio was not truncated, replace the error
> handling w/ f2fs_bug_on() to catch impossible case.
> 
> Signed-off-by: Chao Yu <chao@kernel.org>
> ---
>  fs/f2fs/node.c | 12 ++----------
>  1 file changed, 2 insertions(+), 10 deletions(-)
> 
> diff --git a/fs/f2fs/node.c b/fs/f2fs/node.c
> index 3ddf5d7adffe..960785d31fdd 100644
> --- a/fs/f2fs/node.c
> +++ b/fs/f2fs/node.c
> @@ -1826,16 +1826,8 @@ static bool __write_node_cache(struct f2fs_cached_block *entry,
>  
>  	f2fs_down_read_trace(&sbi->node_write, &lc);
>  
> -	/* This cache is already truncated */
> -	if (unlikely(ni.blk_addr == NULL_ADDR)) {
> -		f2fs_cache_clear_uptodate(entry);
> -		f2fs_cache_update_tag(entry, F2FS_CACHE_TAG_DIRTY,
> -					F2FS_CACHE_TAG_NONE);
> -		dec_cache_count(entry->cache->sbi, F2FS_DIRTY_NODES);
> -		f2fs_up_read_trace(&sbi->node_write, &lc);
> -		f2fs_unlock_cache(entry);
> -		return true;
> -	}
> +	/* NAT entry should never be NULL_ADDR at here */
> +	f2fs_bug_on(sbi, ni.blk_addr == NULL_ADDR);
>  
>  	if (__is_valid_data_blkaddr(ni.blk_addr) &&
>  		!f2fs_is_valid_blkaddr(sbi, ni.blk_addr,



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
