Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF9A606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hz9RekmD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FLR61Nqq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ViEEiSrR;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eA3Kteyy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tEs2lEEWdMse/IjYSMOKgilNErjyew2AkUaDQ4buVmo=; b=hz9RekmD9Ht8At
	Vzb4VkoIsHgYNixhNkZ8WEg8FX4wbabgeTQ4Y9cMvUNNoR3mmN5m0Aeo4wnwkvdSwu0D6+3mLPIi3
	57jTHiAfhOKnMEXjv+DswBZiW9ikb9Q7+fajKgNcQy65LzVSysBRhVIJZKJe6MbdKQb60daMvaRga
	RHg=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xgHJC-000000004Yj-1qTe;
	Wed, 23 Dec 2026 08:02:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xgHJA-000000004YS-3JHd
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 08:02:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5DXtdM8vDurWtc+AypgRQ1NZuNipDo+O8hb5zRZSPVA=; b=FLR61NqqV7hzXk3HgWy//F4xT9
 oXrAmIOevyJFowD4mXcYQ4fBb6dNuilP6vRDsZjiFcCeya0ntvTxlj+ZKSUhVwCGGI+0/9b5zSY7p
 Q8PKU3bb5qlxSvvF36HkjPQ0iyfnok8n5HWUx4SO2nPJ9Ge9FF7/XSdTV7mLFFb8lDZQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5DXtdM8vDurWtc+AypgRQ1NZuNipDo+O8hb5zRZSPVA=; b=ViEEiSrRbOilz36IcuAXNODLcp
 3jgALGai2KBJ7RjbjquXFcLJTkAlQS9G9/mfEO8NKoY6nuqFoh5C85GnY7eaTV5u35JQ97aKPuugh
 kE8ksA+RymccmnCrQ04GVEtjtvIonB735pVI3nLauz2lESszdRl+j49iE4x5z9QAgf48=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgHIz-000000004Gm-32Uw
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 08:02:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 63C4C4027A;
 Wed, 23 Dec 2026 08:02:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F7E71F000D9;
 Wed, 23 Dec 2026 08:02:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798012952;
 bh=5DXtdM8vDurWtc+AypgRQ1NZuNipDo+O8hb5zRZSPVA=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=eA3Kteyy6/oTeSm6eEvFZ8eeoqLbVQHYFzGFBfAYwQ6fvr9Fx4GmhEV+lRmJ//yL/
 xmaVmcAQY85EaGK1M59R9p3lGtqSOsMcXMc9Y/bfUclpuYZYSbrWtzaH7BhyAw3XHE
 v6PuyO8s4LoZkezSzSBI4ale6L56XYAiZv+qYlmoXStSWeLpfYbTn4J6+1aXDBzvCc
 BMoO5DssfnFbDdokF6eq9PYk+JIvI96EJjGyOL8rJ5zfnybdz8vx/RpZkG3S1itxuf
 kCcsKmjLrPvsQpHkvtODWxhJXyzkbDNJqk8nVMo/mjh6VsYsn6xzhmdxxmeTY9WnEs
 aR6Zijs4MRPpA==
Message-ID: <ecffaa04-a595-4f5a-aec6-31a38c05f5e7@kernel.org>
Date: Wed, 23 Dec 2026 16:02:28 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Jeuk Kim <jeuk20.kim@gmail.com>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20260828072017.44569-1-jeuk20.kim@samsung.com>
 <20260828072017.44569-4-jeuk20.kim@samsung.com>
Content-Language: en-US
In-Reply-To: <20260828072017.44569-4-jeuk20.kim@samsung.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xgHIz-000000004Gm-32Uw
Subject: Re: [f2fs-dev] [PATCH 3/3] f2fs: add ioctl to force
 out-place-update per file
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
> Out-place-update can only be enabled for an entire filesystem, via the
> "mode=lfs" mount option or the ipu_policy sysfs entry. There is no way
> to force OPU on a single file. Add F2FS_OPU_FL and
> F2FS_IOC_{SET,GET}_OPU_FILE to control OPU on a per-file basis.
> 
> Reject OPU for pinned, swap, and device-alias files because they require
> stable block addresses. The flag forces OPU without enabling LFS mode,
> so block allocation may still use SSR.
> 
> The flag is kept in the on-disk i_flags word, so it survives umount and
> inode eviction. An older kernel preserves the bit but ignores it and
> applies its normal update policy to the file.

Hi Jeuk,

Thanks for the patch, can you please explain more about the scenario of this
new flag?

Thanks,

> 
> Signed-off-by: Jeuk Kim <jeuk20.kim@samsung.com>
> ---
>  fs/f2fs/data.c            | 25 ++++++++++----
>  fs/f2fs/f2fs.h            |  9 ++++-
>  fs/f2fs/file.c            | 69 +++++++++++++++++++++++++++++++++++++--
>  include/uapi/linux/f2fs.h |  2 ++
>  4 files changed, 95 insertions(+), 10 deletions(-)
> 
> diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
> index 618e6fc2da0c..2babfcf1dae5 100644
> --- a/fs/f2fs/data.c
> +++ b/fs/f2fs/data.c
> @@ -1639,12 +1639,13 @@ int f2fs_map_blocks(struct inode *inode, struct f2fs_map_blocks *map, int flag)
>  	unsigned int start_pgofs;
>  	int bidx = 0;
>  	bool is_hole;
> -	bool lfs_dio_write;
> +	bool opu_dio_write;
>  
>  	if (!maxblocks)
>  		return 0;
>  
> -	lfs_dio_write = (flag == F2FS_GET_BLOCK_DIO && f2fs_should_opu(inode) &&
> +	opu_dio_write = (flag == F2FS_GET_BLOCK_DIO &&
> +				f2fs_should_opu(inode) &&
>  				map->m_may_create);
>  
>  	if (!map->m_may_create && f2fs_map_blocks_cached(inode, map, flag)) {
> @@ -1685,7 +1686,7 @@ int f2fs_map_blocks(struct inode *inode, struct f2fs_map_blocks *map, int flag)
>  
>  next_dnode:
>  	if (map->m_may_create) {
> -		if (f2fs_lfs_mode(sbi))
> +		if (f2fs_lfs_mode(sbi) || f2fs_is_opu_file(inode))
>  			f2fs_balance_fs(sbi, true);
>  		f2fs_map_lock(sbi, &lc, flag);
>  	}
> @@ -1715,9 +1716,10 @@ int f2fs_map_blocks(struct inode *inode, struct f2fs_map_blocks *map, int flag)
>  		goto sync_out;
>  	}
>  
> -	/* use out-place-update for direct IO under LFS mode */
> +	/* use out-place-update for direct IO under LFS mode or on OPU files */
>  	if (map->m_may_create && (is_hole ||
> -		(flag == F2FS_GET_BLOCK_DIO && f2fs_should_opu(inode) &&
> +		(flag == F2FS_GET_BLOCK_DIO &&
> +		f2fs_should_opu(inode) &&
>  		map->m_last_pblk != blkaddr))) {
>  		if (unlikely(f2fs_cp_error(sbi))) {
>  			err = -EIO;
> @@ -1804,13 +1806,13 @@ int f2fs_map_blocks(struct inode *inode, struct f2fs_map_blocks *map, int flag)
>  		if (map->m_multidev_dio)
>  			map->m_bdev = FDEV(bidx).bdev;
>  
> -		if (lfs_dio_write)
> +		if (opu_dio_write)
>  			map->m_last_pblk = NULL_ADDR;
>  	} else if (map_is_mergeable(sbi, map, blkaddr, flag, bidx, ofs)) {
>  		ofs++;
>  		map->m_len++;
>  	} else {
> -		if (lfs_dio_write)
> +		if (opu_dio_write)
>  			map->m_last_pblk = blkaddr;
>  		goto sync_out;
>  	}
> @@ -2862,6 +2864,9 @@ bool f2fs_should_update_inplace(struct inode *inode, struct f2fs_io_info *fio)
>  	if (f2fs_is_pinned_file(inode))
>  		return true;
>  
> +	if (f2fs_is_opu_file(inode))
> +		return false;
> +
>  	/* if this is cold file, we should overwrite to avoid fragmentation */
>  	if (file_is_cold(inode) && !is_inode_flag_set(inode, FI_OPU_WRITE))
>  		return true;
> @@ -2899,6 +2904,9 @@ bool f2fs_should_update_outplace(struct inode *inode, struct f2fs_io_info *fio)
>  	if (is_inode_flag_set(inode, FI_OPU_WRITE))
>  		return true;
>  
> +	if (f2fs_is_opu_file(inode))
> +		return true;
> +
>  	if (fio) {
>  		if (page_private_gcing(fio->page))
>  			return true;
> @@ -4357,6 +4365,9 @@ static int f2fs_swap_activate(struct swap_info_struct *sis, struct file *file,
>  	if (f2fs_readonly(sbi->sb))
>  		return -EROFS;
>  
> +	if (f2fs_is_opu_file(inode))
> +		return -EINVAL;
> +
>  	if (f2fs_lfs_mode(sbi) && !f2fs_sb_has_blkzoned(sbi)) {
>  		f2fs_err(sbi, "Swapfile not supported in LFS mode");
>  		return -EINVAL;
> diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
> index e85d4db3a401..79f3f365432a 100644
> --- a/fs/f2fs/f2fs.h
> +++ b/fs/f2fs/f2fs.h
> @@ -3322,6 +3322,7 @@ static inline void f2fs_change_bit(unsigned int nr, char *addr)
>  #define F2FS_NOCOMP_FL			0x00000400 /* Don't compress */
>  #define F2FS_INDEX_FL			0x00001000 /* hash-indexed directory */
>  #define F2FS_DIRSYNC_FL			0x00010000 /* dirsync behaviour (directories only) */
> +#define F2FS_OPU_FL			0x01000000 /* File always uses out-place-update */
>  #define F2FS_PROJINHERIT_FL		0x20000000 /* Create with parents projid */
>  #define F2FS_CASEFOLD_FL		0x40000000 /* Casefolded file */
>  #define F2FS_DEVICE_ALIAS_FL		0x80000000 /* File for aliasing a device */
> @@ -3598,6 +3599,11 @@ static inline bool f2fs_is_pinned_file(struct inode *inode)
>  	return is_inode_flag_set(inode, FI_PIN_FILE);
>  }
>  
> +static inline bool f2fs_is_opu_file(struct inode *inode)
> +{
> +	return F2FS_I(inode)->i_flags & F2FS_OPU_FL;
> +}
> +
>  static inline bool f2fs_is_atomic_file(struct inode *inode)
>  {
>  	return is_inode_flag_set(inode, FI_ATOMIC_FILE);
> @@ -4944,7 +4950,8 @@ static inline bool f2fs_should_opu(struct inode *inode)
>  	if (f2fs_is_pinned_file(inode))
>  		return false;
>  
> -	return f2fs_lfs_mode(F2FS_I_SB(inode));
> +	return f2fs_lfs_mode(F2FS_I_SB(inode)) ||
> +		f2fs_is_opu_file(inode);
>  }
>  
>  static inline bool f2fs_is_sequential_zone_area(struct f2fs_sb_info *sbi,
> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> index 37d4e5c8dbcb..09731ad05d70 100644
> --- a/fs/f2fs/file.c
> +++ b/fs/f2fs/file.c
> @@ -3558,6 +3558,9 @@ static int f2fs_ioc_set_pin_file(struct file *filp, unsigned long arg)
>  		goto done;
>  	} else if (f2fs_is_pinned_file(inode)) {
>  		goto done;
> +	} else if (f2fs_is_opu_file(inode)) {
> +		ret = -EINVAL;
> +		goto out;
>  	}
>  
>  	if (F2FS_HAS_BLOCKS(inode)) {
> @@ -3606,6 +3609,62 @@ static int f2fs_ioc_get_pin_file(struct file *filp, unsigned long arg)
>  	return put_user(pin, (u32 __user *)arg);
>  }
>  
> +static int f2fs_ioc_set_opu_file(struct file *filp, unsigned long arg)
> +{
> +	struct inode *inode = file_inode(filp);
> +	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
> +	struct f2fs_inode_info *fi = F2FS_I(inode);
> +	__u32 opu;
> +	int ret;
> +
> +	if (get_user(opu, (__u32 __user *)arg))
> +		return -EFAULT;
> +
> +	if (!S_ISREG(inode->i_mode))
> +		return -EINVAL;
> +
> +	if (f2fs_readonly(sbi->sb))
> +		return -EROFS;
> +
> +	ret = mnt_want_write_file(filp);
> +	if (ret)
> +		return ret;
> +
> +	inode_lock(inode);
> +
> +	if (!opu) {
> +		/*
> +		 * Direct writes issued while the flag was set may still be in
> +		 * flight with their blocks unwritten, so drain them before
> +		 * f2fs_file_read_iter() stops serializing against them.
> +		 */
> +		if (f2fs_is_opu_file(inode))
> +			inode_dio_wait(inode);
> +		fi->i_flags &= ~F2FS_OPU_FL;
> +		goto done;
> +	}
> +
> +	if (f2fs_is_pinned_file(inode) || IS_DEVICE_ALIASING(inode)) {
> +		ret = -EINVAL;
> +		goto out;
> +	}
> +
> +	fi->i_flags |= F2FS_OPU_FL;
> +done:
> +	f2fs_mark_inode_dirty_sync(inode, true);
> +	f2fs_update_time(sbi, REQ_TIME);
> +out:
> +	inode_unlock(inode);
> +	mnt_drop_write_file(filp);
> +	return ret;
> +}
> +
> +static int f2fs_ioc_get_opu_file(struct file *filp, unsigned long arg)
> +{
> +	return put_user(f2fs_is_opu_file(file_inode(filp)) ? 1 : 0,
> +			(__u32 __user *)arg);
> +}
> +
>  static int f2fs_ioc_get_dev_alias_file(struct file *filp, unsigned long arg)
>  {
>  	return put_user(IS_DEVICE_ALIASING(file_inode(filp)) ? 1 : 0,
> @@ -4740,6 +4799,10 @@ static long __f2fs_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
>  		return f2fs_ioc_get_dev_alias_file(filp, arg);
>  	case F2FS_IOC_IO_PRIO:
>  		return f2fs_ioc_io_prio(filp, arg);
> +	case F2FS_IOC_SET_OPU_FILE:
> +		return f2fs_ioc_set_opu_file(filp, arg);
> +	case F2FS_IOC_GET_OPU_FILE:
> +		return f2fs_ioc_get_opu_file(filp, arg);
>  	default:
>  		return -ENOTTY;
>  	}
> @@ -4936,8 +4999,8 @@ static ssize_t f2fs_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
>  
>  	dio = f2fs_should_use_dio(inode, iocb, to);
>  
> -	/* In LFS mode, if there is inflight dio, wait for its completion */
> -	if (f2fs_lfs_mode(F2FS_I_SB(inode)) &&
> +	/* For OPU direct writes, wait for any inflight dio to complete */
> +	if ((f2fs_lfs_mode(F2FS_I_SB(inode)) || f2fs_is_opu_file(inode)) &&
>  	    get_pages(F2FS_I_SB(inode), F2FS_DIO_WRITE) &&
>  		(!f2fs_is_pinned_file(inode) || !dio))
>  		inode_dio_wait(inode);
> @@ -5522,6 +5585,8 @@ long f2fs_compat_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
>  	case F2FS_IOC_COMPRESS_FILE:
>  	case F2FS_IOC_GET_DEV_ALIAS_FILE:
>  	case F2FS_IOC_IO_PRIO:
> +	case F2FS_IOC_SET_OPU_FILE:
> +	case F2FS_IOC_GET_OPU_FILE:
>  		break;
>  	default:
>  		return -ENOIOCTLCMD;
> diff --git a/include/uapi/linux/f2fs.h b/include/uapi/linux/f2fs.h
> index 795e26258355..ebfef7e88bcb 100644
> --- a/include/uapi/linux/f2fs.h
> +++ b/include/uapi/linux/f2fs.h
> @@ -45,6 +45,8 @@
>  #define F2FS_IOC_START_ATOMIC_REPLACE	_IO(F2FS_IOCTL_MAGIC, 25)
>  #define F2FS_IOC_GET_DEV_ALIAS_FILE	_IOR(F2FS_IOCTL_MAGIC, 26, __u32)
>  #define F2FS_IOC_IO_PRIO		_IOW(F2FS_IOCTL_MAGIC, 27, __u32)
> +#define F2FS_IOC_SET_OPU_FILE		_IOW(F2FS_IOCTL_MAGIC, 28, __u32)
> +#define F2FS_IOC_GET_OPU_FILE		_IOR(F2FS_IOCTL_MAGIC, 29, __u32)
>  
>  /*
>   * should be same as XFS_IOC_GOINGDOWN.



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
