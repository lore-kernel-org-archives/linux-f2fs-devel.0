Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97426606A333
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 23 Dec 2026 07:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Cl2VoD6S;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MBItAfUJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fBXWCmAV;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELm/SdnP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VPyDfrcscmwW1GXv0jCKPohKy9VeYBWar4ccntHVYi8=; b=Cl2VoD6SadC9mM
	6HF/BuF8K+qEhML8JWbtYfe/FPPtgSCqeEWBHP+ezF81EdMNBJk16Ssa7B0N6Q6d7m9aoaKuIc2DY
	BCsHsevE9/IfVt4dsymDkQJet/p30ULz4OAG+ZNCjxpBym9V16tI58tdqi3wnWhTbW++mrO8TwxIQ
	xI8=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xgHDv-000000003zH-33mx;
	Wed, 23 Dec 2026 07:57:23 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xgHDt-000000003yy-2ZXq
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 07:57:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Ff5twXfDPQSgtLupE8d292FR60ShYsmf08vZ1lGAYxs=; b=MBItAfUJ3lYq456DA3qhkMvrDA
 thrKOk0c/I5e0tqR5zIB6CQEYATiDXu6ddlvFYD/xtQdvmOjvUmBG58Yl7iTU6TSlfar9nbBn9Y5r
 yhaRAy3oFmz7gcIG1fa5JgdTmxJRa71EykTVe7tnDg3olNhpc9sNO3A6CG51LGf+O2O8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Ff5twXfDPQSgtLupE8d292FR60ShYsmf08vZ1lGAYxs=; b=fBXWCmAVEVRmbh1jvuKmFTAnWB
 lURuMX/DXSRslpzirwwhPc1DpFy2+JgTx3JwGOdaoCEW4g4E+5J6Z1km+WBTSshazoTdA1yywQ+ve
 +bvFtu2V+MOmcMV7/xXdUfkCo+Rau8Sb0xf/QxZ5ygIo96pMtpjzMsmoGNrRbTyGsL5Y=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgHDr-0000000045F-4BBx
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 07:57:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 561F660F0F;
 Wed, 23 Dec 2026 07:57:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A0751F000D9;
 Wed, 23 Dec 2026 07:57:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798012634;
 bh=Ff5twXfDPQSgtLupE8d292FR60ShYsmf08vZ1lGAYxs=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=ELm/SdnPny4dD4nW/4azsSiLzc48GnUIcnRoXT6/R1wF8MxWDbJ3iivmrD1SmpCui
 NHfA4pgdmwLoJ93e477bduNioe0ShFd49+ecRN4+MR3D8Rie36i+c6VFJp6snqYqkC
 e4LhsnW1LdhK1kb6e97vE+0Gltx5EMJ+D5HaShcW7V+h1Z8j4pFmcfvXAALVGMhr3N
 TFansxuRkO0i2Z2bbiWhV85jSFgIJ6xNDxynL8k3nWaHnwVIO2db2G/l9UJa1JZWDA
 t4aZtqae4ZqJT7KPtoyBHxGeF5SXlY7CQxxmrPyPqxcpnk1QUYjlNsKDEokBRYwPSA
 mNj8qkf+JVRjg==
Message-ID: <b4ab0a88-0c7a-447b-b2c6-9c84d33cafa1@kernel.org>
Date: Wed, 23 Dec 2026 15:57:10 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Jeuk Kim <jeuk20.kim@gmail.com>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20260828072017.44569-1-jeuk20.kim@samsung.com>
 <20260828072017.44569-3-jeuk20.kim@samsung.com>
Content-Language: en-US
In-Reply-To: <20260828072017.44569-3-jeuk20.kim@samsung.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgHDr-0000000045F-4BBx
Subject: Re: [f2fs-dev] [PATCH 2/3] f2fs: fix in-place direct I/O overwrites
 in LFS mode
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
Cc: linux-kernel@vger.kernel.org, Yohan Joung <jyh429@gmail.com>,
 linux-f2fs-devel@lists.sourceforge.net, Jeuk Kim <jeuk20.kim@samsung.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 8/28/26 15:20, Jeuk Kim wrote:
> Commit 351bc761338d ("f2fs: optimize f2fs DIO overwrites") stopped
> setting m_may_create for direct I/O overwrites of allocated blocks. In
> LFS mode, this causes the existing physical blocks to be reused instead
> of allocating new ones.
> 
> The physical block address of logical block 0 after each overwrite was:
> 
>                          initial   buffered   O_DIRECT
>   mode=lfs      pre-fix  6596096      88066      88066
>                 post-fix 6596096      88066    6596352
>   mode=adaptive pre-fix  6596096    6596096    6596096
>                 post-fix 6596096    6596096    6596096
> 
> Set m_may_create when a direct I/O write must use OPU. Since allocation
> may sleep, reject NOWAIT writes with -EAGAIN. Keep pinned files on the
> IPU path because their block addresses must not change.
> 
> Add f2fs_should_opu() to keep these decisions consistent.
> 
> Fixes: 351bc761338d ("f2fs: optimize f2fs DIO overwrites")

Jeuk,

I think the minimal change should be as below, right?

--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ static int f2fs_iomap_begin()
 	/*
 	 * If the blocks being overwritten are already allocated,
-	 * f2fs_map_lock and f2fs_balance_fs are not necessary.
+	 * f2fs_map_lock and f2fs_balance_fs are not necessary, except for
+	 * non-pinned file in LFS mode, which needs out-of-place update.
 	 */
 	if ((flags & IOMAP_WRITE) &&
-		!__f2fs_overwrite_io(inode, offset, length, true))
+		((f2fs_lfs_mode(sbi) && !f2fs_is_pinned_file(inode)) ||
+		 !__f2fs_overwrite_io(inode, offset, length, true)))
 		map.m_may_create = true;

Thanks,


> Signed-off-by: Jeuk Kim <jeuk20.kim@samsung.com>
> ---
>  fs/f2fs/data.c | 17 ++++++++++-------
>  fs/f2fs/f2fs.h |  9 +++++++++
>  fs/f2fs/file.c | 11 +++--------
>  3 files changed, 22 insertions(+), 15 deletions(-)
> 
> diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
> index dad5c2bd5888..618e6fc2da0c 100644
> --- a/fs/f2fs/data.c
> +++ b/fs/f2fs/data.c
> @@ -1644,7 +1644,7 @@ int f2fs_map_blocks(struct inode *inode, struct f2fs_map_blocks *map, int flag)
>  	if (!maxblocks)
>  		return 0;
>  
> -	lfs_dio_write = (flag == F2FS_GET_BLOCK_DIO && f2fs_lfs_mode(sbi) &&
> +	lfs_dio_write = (flag == F2FS_GET_BLOCK_DIO && f2fs_should_opu(inode) &&
>  				map->m_may_create);
>  
>  	if (!map->m_may_create && f2fs_map_blocks_cached(inode, map, flag)) {
> @@ -1717,8 +1717,8 @@ int f2fs_map_blocks(struct inode *inode, struct f2fs_map_blocks *map, int flag)
>  
>  	/* use out-place-update for direct IO under LFS mode */
>  	if (map->m_may_create && (is_hole ||
> -		(flag == F2FS_GET_BLOCK_DIO && f2fs_lfs_mode(sbi) &&
> -		!f2fs_is_pinned_file(inode) && map->m_last_pblk != blkaddr))) {
> +		(flag == F2FS_GET_BLOCK_DIO && f2fs_should_opu(inode) &&
> +		map->m_last_pblk != blkaddr))) {
>  		if (unlikely(f2fs_cp_error(sbi))) {
>  			err = -EIO;
>  			goto sync_out;
> @@ -1810,7 +1810,7 @@ int f2fs_map_blocks(struct inode *inode, struct f2fs_map_blocks *map, int flag)
>  		ofs++;
>  		map->m_len++;
>  	} else {
> -		if (lfs_dio_write && !f2fs_is_pinned_file(inode))
> +		if (lfs_dio_write)
>  			map->m_last_pblk = blkaddr;
>  		goto sync_out;
>  	}
> @@ -4513,11 +4513,14 @@ static int f2fs_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
>  	}
>  
>  	/*
> -	 * If the blocks being overwritten are already allocated,
> -	 * f2fs_map_lock and f2fs_balance_fs are not necessary.
> +	 * Out-place-update must not reuse the existing block, so ask for an
> +	 * allocation even when the range is already mapped.  Otherwise, if the
> +	 * blocks being overwritten are already allocated, f2fs_map_lock and
> +	 * f2fs_balance_fs are not necessary.
>  	 */
>  	if ((flags & IOMAP_WRITE) &&
> -		!__f2fs_overwrite_io(inode, offset, length, true))
> +		(f2fs_should_opu(inode) ||
> +		 !__f2fs_overwrite_io(inode, offset, length, true)))
>  		map.m_may_create = true;
>  
>  	err = f2fs_map_blocks(inode, &map, F2FS_GET_BLOCK_DIO);
> diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
> index 8376bbe58ee3..e85d4db3a401 100644
> --- a/fs/f2fs/f2fs.h
> +++ b/fs/f2fs/f2fs.h
> @@ -4938,6 +4938,15 @@ static inline bool f2fs_lfs_mode(struct f2fs_sb_info *sbi)
>  	return F2FS_OPTION(sbi).fs_mode == FS_MODE_LFS;
>  }
>  
> +static inline bool f2fs_should_opu(struct inode *inode)
> +{
> +	/* pinned files must keep their block addresses */
> +	if (f2fs_is_pinned_file(inode))
> +		return false;
> +
> +	return f2fs_lfs_mode(F2FS_I_SB(inode));
> +}
> +
>  static inline bool f2fs_is_sequential_zone_area(struct f2fs_sb_info *sbi,
>  					  block_t blkaddr)
>  {
> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> index 51518caee460..37d4e5c8dbcb 100644
> --- a/fs/f2fs/file.c
> +++ b/fs/f2fs/file.c
> @@ -5022,7 +5022,7 @@ static int f2fs_preallocate_blocks(struct kiocb *iocb, struct iov_iter *iter,
>  	int ret;
>  
>  	/* If it will be an out-of-place direct write, don't bother. */
> -	if (dio && f2fs_lfs_mode(sbi))
> +	if (dio && f2fs_should_opu(inode))
>  		return 0;
>  	/*
>  	 * Don't preallocate holes aligned to DIO_SKIP_HOLES which turns into
> @@ -5166,7 +5166,7 @@ static ssize_t f2fs_dio_write_iter(struct kiocb *iocb, struct iov_iter *from,
>  	struct inode *inode = file_inode(file);
>  	struct f2fs_inode_info *fi = F2FS_I(inode);
>  	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
> -	const bool do_opu = f2fs_lfs_mode(sbi) && !f2fs_is_pinned_file(inode);
> +	const bool do_opu = f2fs_should_opu(inode);
>  	const loff_t pos = iocb->ki_pos;
>  	const ssize_t count = iov_iter_count(from);
>  	unsigned int dio_flags;
> @@ -5182,7 +5182,7 @@ static ssize_t f2fs_dio_write_iter(struct kiocb *iocb, struct iov_iter *from,
>  
>  	if (iocb->ki_flags & IOCB_NOWAIT) {
>  		/* f2fs_convert_inline_inode() and block allocation can block */
> -		if (f2fs_has_inline_data(inode) ||
> +		if (do_opu || f2fs_has_inline_data(inode) ||
>  		    !f2fs_overwrite_io(inode, pos, count)) {
>  			ret = -EAGAIN;
>  			goto out;
> @@ -5192,11 +5192,6 @@ static ssize_t f2fs_dio_write_iter(struct kiocb *iocb, struct iov_iter *from,
>  			ret = -EAGAIN;
>  			goto out;
>  		}
> -		if (do_opu && !f2fs_down_read_trylock(&fi->i_gc_rwsem[READ])) {
> -			f2fs_up_read(&fi->i_gc_rwsem[WRITE]);
> -			ret = -EAGAIN;
> -			goto out;
> -		}
>  	} else {
>  		ret = f2fs_convert_inline_inode(inode);
>  		if (ret)



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
