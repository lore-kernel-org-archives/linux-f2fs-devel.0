Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA31606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 12 Dec 2026 08:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=NnEljCzW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=j+kigjFx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=DGk1BulP;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VPQDYTZu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Content-Transfer-Encoding:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=k5SrSyrJACZ2UPxpp0BX3UKkd28qyVoWYX8FlAacPHE=; b=NnEljCzW4jI7rv
	HWZxEzbgArHf6WXcu8g2g18dRvxviohc9lT2H4F6tJHE/6YxZaIxk+vH9VX733TfWWpf0wkbAc+MU
	/oyiimHN5vPAPzOWCmlHCNUnCfSKkez0jZC+118z/EovqOJPBYWxeMWN7Vbg+Brb5mqdQvE7TzAR+
	HxE=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcIBD-0000000014I-2FKp;
	Sat, 12 Dec 2026 08:10:07 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xcIBC-0000000014B-3QBm
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 08:10:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TTo72nmlWEKcY8iKoEsQMttYT9vWSt19AeZ4LEE6CYQ=; b=j+kigjFxPBIaB/aSCMPbDQSPJO
 qN5vvX4h1U3u+H/AUarWe9E5f9Nn5aTXD6U5lO05mz779zw+VKuNCLH1tdkHom7e0S9tyuffnapD4
 +opyxro2UYzQNg6JDgT27uAa2yc3TR4rigQ6N/GyR7N6tYEwAcXVdRczmtG5tsCNJe4k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TTo72nmlWEKcY8iKoEsQMttYT9vWSt19AeZ4LEE6CYQ=; b=DGk1BulPRHPU4gNDMb95bhgQGa
 HdVAiFk/v1PPBpfvXl2K1K/IXs/zcIeL9pyrV31qHx31LtC+t2GsKcVLZTspSg9sAW9IE/x4LKXxE
 kfjHHs/lVgYkQ53rMq8UwD5wudi/J2brURCOJE5RxhwEeAcMjy2MZXWjjrWSFIKP6NsQ=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcIB8-000000005RG-3UTS
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 08:10:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 28F4F60D8E;
 Sat, 12 Dec 2026 08:09:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88B5C1F00936;
 Sat, 12 Dec 2026 08:09:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797062996;
 bh=TTo72nmlWEKcY8iKoEsQMttYT9vWSt19AeZ4LEE6CYQ=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=VPQDYTZuA/T/erwRPzb77RzTnB4hIxm8GO9uo86HCubzcgmBa6gSh08G8qHMQTAQq
 M24qhxB2ipn8WFnrV1/Y9Hsu3dxQqcCIZIrrSyTqxv0+bHZ72QBCPL9kL4K2IUOusv
 HwiNt6o33egu6nG1ZtCDLOPJh/Y/wp0hul5jx7jH5EOu5wPhl8RTCZg790KYg9DGZG
 h2HkrakiMsX0/OoZMPbzuV0Z329JFUz9Yp68fuH4V6kFfuM25xySTK/YoS9u9Mbbb9
 qdH53339LJjz+pmSgFep15F85PJfkrzJe4FoIMqWJvflkhWFXLssXfuPyVkvE78uHG
 VptIv+LlqYaFA==
Message-ID: <4b185c54-bdfd-4510-ab41-3afeacaf18db@kernel.org>
Date: Sat, 12 Dec 2026 16:09:54 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Daeho Jeong <daehojeong@google.com>, Zhiguo Niu <zhiguo.niu@unisoc.com>
References: <20261211025157.2630393-2-zhiguo.niu@unisoc.com>
 <20261211081812.3305626-1-zhiguo.niu@unisoc.com>
Content-Language: en-US
In-Reply-To: <20261211081812.3305626-1-zhiguo.niu@unisoc.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcIB8-000000005RG-3UTS
Subject: Re: [f2fs-dev] [PATCH v2 2/3] f2fs: fix atomic block accounting on
 write retry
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
Cc: ke.wang@unisoc.com, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, jaegeuk@kernel.org
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 16:18, Zhiguo Niu wrote:
> A short copy on a non-uptodate folio makes f2fs_write_end() return zero
> copied bytes. generic_perform_write() then calls f2fs_write_begin()
> again for the same append position. The block was already reserved in
> the first attempt, but the append fast path reserves again and counts
> the existing reservation a second time.
> 
> This is not limited to large folios: a full-page order-0 write also
> returns a non-uptodate page from f2fs_write_begin(), so a short copy
> rejects the page and hits the same retry.
> 
> The simplified failing flow is:
> 
> generic_perform_write()
>    f2fs_write_begin()                  /* first attempt: append */
>      prepare_atomic_write_begin()
>        __reserve_data_block()          /* hole: reserve NEW_ADDR */
>        inc_atomic_write_cnt()          /* first reservation */
>    copy_folio_from_iter_atomic()       /* short copy */
>    f2fs_write_end(copied=0)
>    f2fs_write_begin()                  /* retry: append again */
>      prepare_atomic_write_begin()
>        __reserve_data_block()          /* NEW_ADDR: no allocation */
>        inc_atomic_write_cnt()          /* counted twice */
> 
> The COW block is allocated only once, but atomic_write_cnt and
> current_atomic_write are incremented twice, inflating the committed or
> revoked atomic block statistics later.
> 
> Let __reserve_data_block() report whether a new block was really
> allocated, and count the reservation only in that case. The retried
> parameter becomes unnecessary and is dropped.
> 
> Fixes: f8e2f32bcde5 ("f2fs: introduce sysfs atomic write statistics")

Daeho, can you please help to confirm whether we really need the accurate
atomic write stat numbers?

Thanks,

> Signed-off-by: Zhiguo Niu <zhiguo.niu@unisoc.com>
> 
> ---
> Changes:
> - check FI_ATOMIC_REPLACE after the cow_inode lookup.
> Changes in v2 (per sashiko review suggestions):
> - keep the append fast path and let __reserve_data_block() report
>    whether a new block was allocated, instead of always looking up the
>    COW inode first
> - point the Fixes tag to the commit that introduced the accounting and
>    note that order-0 append retries are affected as well
> ---
>   fs/f2fs/data.c | 58 +++++++++++++++++++++++++++++---------------------
>   1 file changed, 34 insertions(+), 24 deletions(-)
> 
> diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
> index aecedd3a4298..3ee8bc753d3d 100644
> --- a/fs/f2fs/data.c
> +++ b/fs/f2fs/data.c
> @@ -1686,7 +1686,8 @@ int f2fs_reserve_new_block(struct dnode_of_data *dn)
>   	return ret;
>   }
>   
> -int f2fs_reserve_block(struct dnode_of_data *dn, pgoff_t index)
> +static int __f2fs_reserve_block(struct dnode_of_data *dn, pgoff_t index,
> +		bool *newly_reserved)
>   {
>   	bool need_put = dn->inode_entry ? false : true;
>   	int err;
> @@ -1695,13 +1696,21 @@ int f2fs_reserve_block(struct dnode_of_data *dn, pgoff_t index)
>   	if (err)
>   		return err;
>   
> -	if (dn->data_blkaddr == NULL_ADDR)
> +	if (dn->data_blkaddr == NULL_ADDR) {
>   		err = f2fs_reserve_new_block(dn);
> +		if (!err && newly_reserved)
> +			*newly_reserved = true;
> +	}
>   	if (err || need_put)
>   		f2fs_put_dnode(dn);
>   	return err;
>   }
>   
> +int f2fs_reserve_block(struct dnode_of_data *dn, pgoff_t index)
> +{
> +	return __f2fs_reserve_block(dn, index, NULL);
> +}
> +
>   static inline struct fsverity_info *f2fs_need_verity(const struct inode *inode,
>   						     pgoff_t idx)
>   {
> @@ -5309,7 +5318,8 @@ static int __find_data_block(struct inode *inode, pgoff_t index,
>   }
>   
>   static int __reserve_data_block(struct inode *inode, pgoff_t index,
> -				block_t *blk_addr, bool *node_changed)
> +				block_t *blk_addr, bool *node_changed,
> +				bool *newly_reserved)
>   {
>   	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
>   	struct dnode_of_data dn;
> @@ -5328,7 +5338,7 @@ static int __reserve_data_block(struct inode *inode, pgoff_t index,
>   
>   	if (!f2fs_lookup_read_extent_cache_block(dn.inode, index,
>   						&dn.data_blkaddr))
> -		err = f2fs_reserve_block(&dn, index);
> +		err = __f2fs_reserve_block(&dn, index, newly_reserved);
>   
>   	*blk_addr = dn.data_blkaddr;
>   	*node_changed = dn.node_changed;
> @@ -5341,21 +5351,17 @@ static int __reserve_data_block(struct inode *inode, pgoff_t index,
>   
>   static int prepare_atomic_write_begin(struct f2fs_sb_info *sbi,
>   			struct inode *inode, pgoff_t index,
> -			block_t *blk_addr, bool *node_changed,
> -			bool check_reserved)
> +			block_t *blk_addr, bool *node_changed)
>   {
>   	struct inode *cow_inode = F2FS_I(inode)->cow_inode;
>   	int err = 0;
>   	block_t ori_blk_addr = NULL_ADDR;
>   	bool cow_has_reserved_block = false;
> +	bool newly_reserved = false;
>   	bool append = F2FS_BLK_TO_BYTES(sbi, index) >= i_size_read(inode);
>   
> -	/*
> -	 * On the first attempt, an append write can skip the COW lookup and
> -	 * reserve directly.  On retry, check the COW block first so the same
> -	 * block is not reserved and accounted twice.
> -	 */
> -	if (append && !check_reserved)
> +	/* If pos is beyond the end of file, reserve a new block in COW inode */
> +	if (append)
>   		goto reserve_block;
>   
>   	/* Look for the block in COW inode first */
> @@ -5369,7 +5375,7 @@ static int prepare_atomic_write_begin(struct f2fs_sb_info *sbi,
>   	if (*blk_addr == NEW_ADDR)
>   		cow_has_reserved_block = true;
>   
> -	if (append || is_inode_flag_set(inode, FI_ATOMIC_REPLACE))
> +	if (is_inode_flag_set(inode, FI_ATOMIC_REPLACE))
>   		goto reserve_block;
>   
>   	/* Look for the block in the original inode */
> @@ -5381,12 +5387,20 @@ static int prepare_atomic_write_begin(struct f2fs_sb_info *sbi,
>   	/* Finally, we should reserve a new block in COW inode for the update */
>   	if (!cow_has_reserved_block) {
>   		err = __reserve_data_block(cow_inode, index, blk_addr,
> -					   node_changed);
> +					   node_changed, &newly_reserved);
>   		if (err)
>   			return err;
> -		inc_atomic_write_cnt(inode);
>   	}
>   
> +	/*
> +	 * Count the reservation only when a new block was really allocated,
> +	 * so that a write_begin() retry, either internal or started by
> +	 * generic_perform_write() after a short copy, won't account the
> +	 * same block twice.
> +	 */
> +	if (newly_reserved)
> +		inc_atomic_write_cnt(inode);
> +
>   	if (ori_blk_addr != NULL_ADDR)
>   		*blk_addr = ori_blk_addr;
>   	return 0;
> @@ -5461,7 +5475,7 @@ static int prepare_large_folio_write_begin(struct inode *inode,
>   			bool node_changed = false;
>   
>   			err = __reserve_data_block(inode, idx, &blkaddr,
> -						   &node_changed);
> +						   &node_changed, NULL);
>   			if (err)
>   				return err;
>   			if (balance &&
> @@ -5545,7 +5559,7 @@ static int prepare_large_folio_write_begin(struct inode *inode,
>   
>   static int prepare_large_folio_atomic_write_begin(struct inode *inode,
>   		struct address_space *mapping, struct folio *folio, loff_t pos,
> -		unsigned int len, bool retried)
> +		unsigned int len)
>   {
>   	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
>   	size_t ori_off = offset_in_folio(folio, pos);
> @@ -5571,8 +5585,7 @@ static int prepare_large_folio_atomic_write_begin(struct inode *inode,
>   		size_t off = f2fs_folio_byte_offset(sbi, folio, index);
>   
>   		err = prepare_atomic_write_begin(sbi, inode, index,
> -						&blkaddr, &node_changed,
> -						retried);
> +						&blkaddr, &node_changed);
>   		if (err)
>   			return err;
>   
> @@ -5629,7 +5642,6 @@ static int f2fs_write_begin(const struct kiocb *iocb,
>   	struct folio *folio;
>   	pgoff_t index = pos >> PAGE_SHIFT;
>   	bool need_balance = false;
> -	bool retried = false;
>   	block_t blkaddr = NULL_ADDR;
>   	fgf_t fgp = FGP_LOCK | FGP_WRITE | FGP_CREAT;
>   	unsigned int blen;
> @@ -5733,13 +5745,13 @@ static int f2fs_write_begin(const struct kiocb *iocb,
>   
>   	if (f2fs_is_atomic_file(inode) && !f2fs_is_multiblock_folio(sbi, folio)) {
>   		err = prepare_atomic_write_begin(sbi, inode, folio->index,
> -					&blkaddr, &need_balance, retried);
> +					&blkaddr, &need_balance);
>   	} else if (!f2fs_is_multiblock_folio(sbi, folio)) {
>   		err = prepare_write_begin(sbi, folio, pos, blen,
>   					&blkaddr, &need_balance);
>   	} else if (f2fs_is_atomic_file(inode)) {
>   		err = prepare_large_folio_atomic_write_begin(inode,
> -					mapping, folio, pos, len, retried);
> +					mapping, folio, pos, len);
>   	} else {
>   		err = prepare_large_folio_write_begin(inode, folio, pos, blen,
>   				false,
> @@ -5748,7 +5760,6 @@ static int f2fs_write_begin(const struct kiocb *iocb,
>   	}
>   	if (err) {
>   		if (err == -EAGAIN) {
> -			retried = true;
>   			f2fs_folio_put(folio, true);
>   			goto repeat;
>   		}
> @@ -5756,7 +5767,6 @@ static int f2fs_write_begin(const struct kiocb *iocb,
>   	}
>   
>   	if (f2fs_balance_fs_folio_locked(folio, mapping, need_balance)) {
> -		retried = true;
>   		f2fs_folio_put(folio, true);
>   		goto repeat;
>   	}



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
