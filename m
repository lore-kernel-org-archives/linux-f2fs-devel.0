Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 479CC606A323
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:08:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=m8WRMIwY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OPsuVaP7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ZWBbCFlq;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RM/WzjgI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dfER9/WwB8k6krxLhQqH7+tKZug+UTx+Ai1FpUDttaQ=; b=m8WRMIwYqXC/Qu
	rq+DGsF+i34fVg4WfLIvxOU+MJJWYhQB64T/BYDiiZX/LoxA3J21L4FKTopUPJtYVZaYRcHOmvCdB
	q0nEtwaWTmGBjq+J/2BWTLoeWCFS/QrReugOsgIib2ZL4nNSxuD30GbqxbX7dZZCHPE7BCe/ZKWFE
	TTg=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbZCQ-000000005q0-2hQY;
	Thu, 10 Dec 2026 08:08:22 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbZCP-000000005pK-0eeu
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 08:08:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+Gg/k0k1YEWLpt25tGqgR0TYqsjmTjWDkkbVj2MpSwE=; b=OPsuVaP7u9+2KMH2zmdFgFT3Jw
 pRASdpKulqTRSYU5QJIQ75H0PbLxiiL4AjjUgenaa/DdkdIUjOrqxfqcQpq1nLljz1mwhh2ThLqrd
 g+DN8AHnmASjgPFf8my+7VhbwSduCIshEEOw0U8VxpJQ6CdHN2BS20uOUFhsxTZnEwoA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+Gg/k0k1YEWLpt25tGqgR0TYqsjmTjWDkkbVj2MpSwE=; b=ZWBbCFlqT50Pp9aLigQ2sjS3m7
 c6Le6steNHvBfX956xikvK8cK5bOcUyu46Ovublh50i2Awg0xEmP3vCO59gLBqU3fO+GjLbLYvlcm
 9zwDymmCiEnEfWTJ5cyN/1xiaDX0rF7Eq/na6HIGM6thVNh/XNLPLk0NvA9KQOrwFXiM=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbZCO-000000004K3-0kKb
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 08:08:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8CB056211B;
 Thu, 10 Dec 2026 08:08:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 796701F00A10;
 Thu, 10 Dec 2026 08:08:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796890094;
 bh=+Gg/k0k1YEWLpt25tGqgR0TYqsjmTjWDkkbVj2MpSwE=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=RM/WzjgI4ryaccc4zhz0JgXHYrvo+SlzVokUSstOhQ8dQ/eAQsyW9eTJOnqErE4xU
 9l8IF3Zdb/+Pbc9R21zlgSShPFRJYZIdEcwDw3RAZkeiX4cIpT7aeuKuBmomGNzxqV
 XDE7ik3PRKdk2VE1T7oot5agHEZMQjxr4JWFx4p/IdmzIZfPfdOzLxeKW2UbZ0oaV5
 y1GASGv7x9UNZBBgav6Wp+P9UiDv3EAhyu1puyk7/ZyDg1x4DTuuTPwcJod5M1W8vJ
 aOoe9Bg7sUBJTHA7rXwg9mQ3KYZa6/Z0QtVylLKYZGqzVqgwMAQDkYOiItAG/lqgka
 5oDcFVaZIs2aQ==
Message-ID: <06e0d2ca-0c0e-4f06-afa0-cc2c93c26507@kernel.org>
Date: Thu, 10 Dec 2026 16:08:11 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: keosung.park@samsung.com, "jaegeuk@kernel.org" <jaegeuk@kernel.org>
References: <CGME20261026043535epcms2p875f882afc533a2d9a450cdd567f197c6@epcms2p8>
 <20261026043535epcms2p875f882afc533a2d9a450cdd567f197c6@epcms2p8>
Content-Language: en-US
In-Reply-To: <20261026043535epcms2p875f882afc533a2d9a450cdd567f197c6@epcms2p8>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbZCO-000000004K3-0kKb
Subject: Re: [f2fs-dev] [PATCH] f2fs: fix to keep m_last_pblk across direct
 write mappings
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
Cc: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "linux-f2fs-devel@lists.sourceforge.net"
 <linux-f2fs-devel@lists.sourceforge.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/26/26 12:35, Keoseong Park wrote:
> Since commit f0a7adfedcc8 ("f2fs: don't break allocation when crossing
> contiguous sections"), a direct write in LFS mode that allocates a
> block which is not contiguous with the current mapping ends the mapping
> and remembers the block in m_last_pblk, so that the next mapping starts
> with it instead of allocating again.
> 
> The value is carried over in iomap->private, but iomap clears the iomap
> between two mappings, so the next call never sees it. It allocates a
> second block and the first one is left unwritten in the log.
> 
> Keep the value in the private data of the iterator instead, which
> lives as long as the write.
> 
> alloc_mode=reuse below is only used to get a non-contiguous section
> with a single writer on a fresh filesystem. Concurrent direct writers
> lose blocks the same way with any alloc_mode.
> 
> Testcase:
> - mkfs.f2fs -f /dev/vda
> - mount -o mode=lfs,alloc_mode=reuse /dev/vda /mnt/f2fs
> - for i in 0 1 2 3 4 5 6 7 8 9; do
>       dd if=/dev/zero of=/mnt/f2fs/k$i bs=2M count=1 conv=fsync; done
> - rm /mnt/f2fs/k1 /mnt/f2fs/k3 /mnt/f2fs/k5 /mnt/f2fs/k7; sync
> - echo 1 > /sys/kernel/tracing/events/f2fs/f2fs_map_blocks/enable
> - dd if=/dev/zero of=/mnt/f2fs/dio bs=8M count=1 oflag=direct; sync
> - cat /sys/kernel/tracing/trace
> - cat /sys/fs/f2fs/vda/dirty_segments
> 
> Before, the f2fs_map_blocks trace events of the direct write show that
> the first block of each section it moves on to is lost, and
> dirty_segments reads 3:
>   file offset = 512,  start blkaddr = 0x1c01, len = 0x1ff
>   file offset = 1023, start blkaddr = 0x2001, len = 0x1ff
>   file offset = 1534, start blkaddr = 0x2401, len = 0x1ff
> 
> After, no block is lost and dirty_segments reads 0:
>   file offset = 512,  start blkaddr = 0x1c00, len = 0x200
>   file offset = 1024, start blkaddr = 0x2000, len = 0x200
>   file offset = 1536, start blkaddr = 0x2400, len = 0x200
> 
> Fixes: f0a7adfedcc8 ("f2fs: don't break allocation when crossing contiguous sections")
> Signed-off-by: Keoseong Park <keosung.park@samsung.com>
> ---
>  fs/f2fs/data.c | 14 +++++++++-----
>  fs/f2fs/f2fs.h |  5 +++++
>  fs/f2fs/file.c |  6 ++++--
>  3 files changed, 18 insertions(+), 7 deletions(-)
> 
> diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
> index 6d4ba5e7790..5c32a77f2d0 100644
> --- a/fs/f2fs/data.c
> +++ b/fs/f2fs/data.c
> @@ -4756,18 +4756,22 @@ static int f2fs_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
>  {
>  	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
>  	struct f2fs_map_blocks map = { NULL, };
> +	struct f2fs_dio_write *dio_write = NULL;
>  	pgoff_t next_pgofs = 0;
>  	int err;

	unsigned int dio_write = (IOMAP_WRITE | IOMAP_DIRECT);

>  
> +	if (flags & IOMAP_WRITE)

	if ((flags & dio_write) == dio_write)

It's minor now, since f2fs_iomap_ops is only used by dio path, let's just use it
as a potential guard for later widely use of f2fs_iomap_ops.


> +		dio_write = container_of(iomap, struct iomap_iter, iomap)->private;
> +
>  	map.m_lblk = F2FS_BYTES_TO_BLK(sbi, offset);
>  	map.m_len = F2FS_BYTES_TO_BLK(sbi, offset + length - 1) -
>  							map.m_lblk + 1;
>  	map.m_next_pgofs = &next_pgofs;
>  	map.m_seg_type = f2fs_rw_hint_to_seg_type(F2FS_I_SB(inode),
>  						inode->i_write_hint);
> -	if (flags & IOMAP_WRITE && iomap->private) {
> -		map.m_last_pblk = (unsigned long)iomap->private;
> -		iomap->private = NULL;
> +	if (dio_write) {
> +		map.m_last_pblk = dio_write->last_pblk;
> +		dio_write->last_pblk = NULL_ADDR;
>  	}
>  
>  	/*
> @@ -4808,8 +4812,8 @@ static int f2fs_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
>  		iomap->bdev = map.m_bdev;
>  		iomap->addr = F2FS_BLK_TO_BYTES(sbi, map.m_pblk);
>  
> -		if (flags & IOMAP_WRITE && map.m_last_pblk)
> -			iomap->private = (void *)map.m_last_pblk;
> +		if (dio_write)
> +			dio_write->last_pblk = map.m_last_pblk;

It needs to update type of map.m_last_pblk from unsigned long to block_t?

Thanks,

>  	} else {
>  		if (flags & IOMAP_WRITE)
>  			return -ENOTBLK;
> diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
> index 089a62c054e..2a11b14f473 100644
> --- a/fs/f2fs/f2fs.h
> +++ b/fs/f2fs/f2fs.h
> @@ -829,6 +829,11 @@ struct extent_tree_info {
>  #define F2FS_MAP_FLAGS		(F2FS_MAP_NEW | F2FS_MAP_MAPPED |\
>  				F2FS_MAP_DELALLOC)
>  
> +struct f2fs_dio_write {
> +	struct kiocb *iocb;
> +	block_t last_pblk;	/* block allocated ahead for the next mapping */
> +};
> +
>  struct f2fs_map_blocks {
>  	struct block_device *m_bdev;	/* for multi-device dio */
>  	block_t m_pblk;
> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> index ef4d218e694..86bd1692011 100644
> --- a/fs/f2fs/file.c
> +++ b/fs/f2fs/file.c
> @@ -5488,7 +5488,8 @@ static void f2fs_dio_write_submit_io(const struct iomap_iter *iter,
>  {
>  	struct inode *inode = iter->inode;
>  	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
> -	struct kiocb *iocb = iter->private;
> +	struct f2fs_dio_write *dio_write = iter->private;
> +	struct kiocb *iocb = dio_write->iocb;
>  	enum log_type type = f2fs_rw_hint_to_seg_type(sbi, inode->i_write_hint);
>  	enum temp_type temp = f2fs_get_segment_temp(sbi, type);
>  
> @@ -5526,6 +5527,7 @@ static ssize_t f2fs_dio_write_iter(struct kiocb *iocb, struct iov_iter *from,
>  	struct f2fs_inode_info *fi = F2FS_I(inode);
>  	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
>  	const bool do_opu = f2fs_lfs_mode(sbi);
> +	struct f2fs_dio_write dio_write = { .iocb = iocb };
>  	const loff_t pos = iocb->ki_pos;
>  	const ssize_t count = iov_iter_count(from);
>  	unsigned int dio_flags;
> @@ -5576,7 +5578,7 @@ static ssize_t f2fs_dio_write_iter(struct kiocb *iocb, struct iov_iter *from,
>  	if (pos + count > inode->i_size)
>  		dio_flags |= IOMAP_DIO_FORCE_WAIT;
>  	dio = __iomap_dio_rw(iocb, from, &f2fs_iomap_ops,
> -			     &f2fs_iomap_dio_write_ops, dio_flags, iocb, 0);
> +			     &f2fs_iomap_dio_write_ops, dio_flags, &dio_write, 0);
>  	if (IS_ERR_OR_NULL(dio)) {
>  		ret = PTR_ERR_OR_ZERO(dio);
>  		if (ret == -ENOTBLK)



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
