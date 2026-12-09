Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F112606A68D
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LeJjIsB5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=KyjZlrIG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=T1FlqzNO;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PogTXwH4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X5nXbH7HFMeSMXlLvJbaQlHBgnWQToONhYcl+m5Xg/w=; b=LeJjIsB5e14+OS
	ppzUZLDpiyhuqLpC9qLPaZlUmloaInsdwrYhQqhVzHTXaFWMBAUi/nw0ZuIHdNkOdDMr0LQ0FLj/T
	IBlV6gmW30TNOUQXQFQwr+Yhf/Zrm8hcM14XjtJ0WZCgxOuhl0v1FKwGzHsTyyDE329LbujEFnPWc
	l6A=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbGQ9-000000001Ze-2lfP;
	Wed, 09 Dec 2026 12:05:17 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbGQ5-000000001ZV-2Eha
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 12:05:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XGkIfoUR1Tg1f2vhI9M5Sf935cZDgdD4KxxMO22bsN4=; b=KyjZlrIGwWmQ5VRDhWa6oSNj1b
 6Ow2R1A1UhacTul9DWrmQ8/s86MFx4fcdrwVbl4yPjymMrZzxrQl2iDGBTYufpydBVPFYwLyBof2W
 vFdl2Xa4PRqpTa+aHiGIeXG21qN2okSUJnUZQ01IexwOUu0QY96YUWPQD9fw6koREUUo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XGkIfoUR1Tg1f2vhI9M5Sf935cZDgdD4KxxMO22bsN4=; b=T1FlqzNOpIUrhf3Ex51EaVY2Th
 fExCZ6BoECO51dOOF9Lk6qnTMDJZysupOjptfmJ+/XbqCMUaIEeJSldNOFIBxzP/2N8Op6BR8N6c/
 pWxwixneGOeLhuAEGxvy7cBPhDnjxzYVRz25A1MUzdqQnCtdeFLu1q5cR+qSlFGUcoiw=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbGQ2-000000000JG-2D3W
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 12:05:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D8ABE61860;
 Wed,  9 Dec 2026 12:05:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD6FF1F0092B;
 Wed,  9 Dec 2026 12:05:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796817904;
 bh=XGkIfoUR1Tg1f2vhI9M5Sf935cZDgdD4KxxMO22bsN4=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=PogTXwH4FlvDL0hS+Juw8o8lhXXG9EHe6sxWOawxQB9j33hfUKKCvD3GYzcqICVnw
 4YNi1C9R6k+tVT+REzysdVmDf9bbCRJLPQLvMvA1fI6STtltZAkV+bNoZvAsxvtA4A
 WDOWkUJ3X1uCpYet01iuaKmGkly3T4hbTApxIj5uZbDTN1XU1MZQpn6+gz+UdhFngL
 xRDPmvvansKD8/mwk5JtEUUCt4Ricg/uvgkibpvLvqq7XPRAppyP0ckvN9GXQzdweo
 fE/hNqbIF8rKNP0gOhe/WSHv7QkbaqlgNSKRX5Ks0WatuemtqdettaHYbYPfVcrKhF
 CDqYrtr5VsdAQ==
Message-ID: <2c62efde-f872-49c9-a5b5-8d3107c75751@kernel.org>
Date: Wed, 9 Dec 2026 20:05:02 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: shyckless@gmail.com, jaegeuk@kernel.org
References: <20261118-f2fs-gc-v1-1-297612253f6c@gmail.com>
Content-Language: en-US
In-Reply-To: <20261118-f2fs-gc-v1-1-297612253f6c@gmail.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbGQ2-000000000JG-2D3W
Subject: Re: [f2fs-dev] [PATCH] f2fs: don't read inode->i_ino after iput()
 in gc_data_segment()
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/18/26 20:53, Suyuan Wang via B4 Relay wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> When gc_data_segment() finds an inode that has both the inline-data flag
> and a data block, it puts the inode before logging the error:
> 
> 	iput(inode);
> 	set_sbi_flag(sbi, SBI_NEED_FSCK);
> 	f2fs_err_ratelimited(sbi,
> 		"inode %llu has both inline_data flag and "
> 		"data block, nid=%u, ofs_in_node=%u",
> 		inode->i_ino, dni.nid, ofs_in_node);
> 
> At this point the inode has not been added to the GC inode list and
> i_gc_rwsem has not been taken, so nothing else is holding it. iput()
> may drop the last reference, so reading inode->i_ino for the message is
> a use-after-free.
> 
> Move the iput() below the error message so i_ino is read while the
> reference is still held.
> 
> Found with a static analysis tool and checked by hand.

The similar patch from Wentao Liang:

https://lore.kernel.org/linux-f2fs-devel/233616a7-798e-4229-97e4-0919cc61fc40@kernel.org
https://lore.kernel.org/linux-f2fs-devel/20261207071104.3790955-2-chao@kernel.org

Thanks,

> 
> Fixes: fc01008c92f4 ("f2fs: fix to do sanity check on F2FS_INLINE_DATA flag in inode during GC")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> Compile tested only (x86_64, W=1 and sparse show no new warnings). The
> use-after-free is in the corrupted-inode error path and hasn't been
> reproduced at runtime.
> ---
>  fs/f2fs/gc.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/fs/f2fs/gc.c b/fs/f2fs/gc.c
> index 5b948c92f981..edbfb45f15fc 100644
> --- a/fs/f2fs/gc.c
> +++ b/fs/f2fs/gc.c
> @@ -1664,12 +1664,12 @@ static int gc_data_segment(struct f2fs_sb_info *sbi, struct f2fs_summary *sum,
>  			}
>  
>  			if (f2fs_has_inline_data(inode)) {
> -				iput(inode);
>  				set_sbi_flag(sbi, SBI_NEED_FSCK);
>  				f2fs_err_ratelimited(sbi,
>  					"inode %llu has both inline_data flag and "
>  					"data block, nid=%u, ofs_in_node=%u",
>  					inode->i_ino, dni.nid, ofs_in_node);
> +				iput(inode);
>  				continue;
>  			}
>  
> 
> 
> 
> 



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
