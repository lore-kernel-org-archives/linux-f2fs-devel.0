Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B35A0606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 07:16:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Qb22hiCX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CUg9OWVz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Dkq39GSn;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TMKPOf1E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pMVoTiLnhU5q7UZA4LdlU0XCt2Xrdzx6mxEeUvagLoo=; b=Qb22hiCXMjgNOp
	NzlnRYWI5NIPqqvD63rpitAiHrQnSEJidXJsrgueD7LTnHGLPnPECsG+vltRo8dww/alk/wwe6ik+
	4iJ3+BBYA282fKw0DPKm65WDIwpPV9Z/YF3GNBZY46x/Mmy66YfNHZ5ZLngHlAJTHeCMxW4+Serd9
	Nk4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbYOG-000000007cR-1lFK;
	Thu, 10 Dec 2026 07:16:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbYOD-000000007cK-0Kkt
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 07:16:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fC/db8lsTipThkb5Ua41p9I8yRriutvCrLuBZspU3jU=; b=CUg9OWVz+sOtUgKpAGtKkOFDjH
 NhZwJi9F2BKbv34WOeZh/vgyH7C+nN23bsIEwtNlbBXedSS0OihQkIjCE4yqKXEfLWIYtp+5PkiIx
 JmPfMHumiKxf0vJ0a/l+dnOyTKjw5HiTPkBYFgPu0vTefeC/g8DVbhTnZ54SYun/9S38=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fC/db8lsTipThkb5Ua41p9I8yRriutvCrLuBZspU3jU=; b=Dkq39GSnm8Sesl6b47zxK02NZm
 EztYQIdjWgzzVTHjJcckJVyG+eT6xZaRwfVFq0ZSZGU4JyiduW+iZhQk8KP1NndUywXcoBZD2v7kU
 LRhJ0HCkyNmOJNt97aiwD364NCSp6TdyNjG4s2PDjoQNrukGStrgX1RG7Ve79isvZRmM=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbYO8-000000002ZW-3Qry
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 07:16:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2BA41618A4;
 Thu, 10 Dec 2026 07:16:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE52B1F00936;
 Thu, 10 Dec 2026 07:16:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796886978;
 bh=fC/db8lsTipThkb5Ua41p9I8yRriutvCrLuBZspU3jU=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=TMKPOf1EgKtGIKPxXmbXUP4C2dt56UQOLsxU+dOuzk3cZ3UKM9he2esJWrV5Uc7h3
 HvfGnPRWdQSKZM/UW0dsyPKvuUT02aF3HTnhNadBGmbBAe0qkYlaKuaPvNuDhJg5QQ
 6rEF+tjdXLU9hdpafqDy4zcccXmqj7pQU30ej+NXGkeFJY9C3SL3rXMkCd0bXgR6qX
 MQqa9hac0wjPcF9EXUEV4/uAlVvbHCabz5FK0LRJKwRSe3+jlZOs7PRrTYUVKL93Jm
 Pzh19bT3mozrsSojPiv7qcYVpXo3NDV/tvcbs5Fwqxal4byqabCltorN9frtbodZ/o
 1ZF0csr/xNEYg==
Message-ID: <fa52aeae-e3f9-473a-ad1e-f47512a3b3c9@kernel.org>
Date: Thu, 10 Dec 2026 15:16:16 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Cheng Yongkang <teel4res@gmail.com>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261026105042.1148554-1-teel4res@gmail.com>
 <20261026105042.1148554-2-teel4res@gmail.com>
Content-Language: en-US
In-Reply-To: <20261026105042.1148554-2-teel4res@gmail.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbYO8-000000002ZW-3Qry
Subject: Re: [f2fs-dev] [PATCH v3 1/3] f2fs: reject non-directory parent
 inode during dentry recovery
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
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/26/26 18:50, Cheng Yongkang wrote:
> recover_dentry() takes i_pino from the on-disk inode and uses the
> resulting inode as the directory for __f2fs_find_entry() and
> f2fs_add_dentry().  A crafted image can set i_pino to a regular or
> special inode; the recovery code does not check S_ISDIR() and then
> writes a dentry into a non-directory inode, extending its i_size and
> changing its directory-only metadata.
> 
> Reject the record with -EFSCORRUPTED and mark the filesystem for fsck:
> 
>   F2FS-fs (loop0): recover_dentry: ino 4 is not a directory
>   F2FS-fs (loop0): Cannot recover all fsync data errno=-117
> 
> Fixes: d624c96fb324 ("f2fs: add recovery routines for roll-forward")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Signed-off-by: Cheng Yongkang <teel4res@gmail.com>
> ---
>  fs/f2fs/recovery.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/fs/f2fs/recovery.c b/fs/f2fs/recovery.c
> index 54b524660..3e8054324 100644
> --- a/fs/f2fs/recovery.c
> +++ b/fs/f2fs/recovery.c
> @@ -209,6 +209,13 @@ static int recover_dentry(struct inode *inode, struct f2fs_cached_block *entry,
>  	}
>  
>  	dir = fsync_entry->inode;
> +	if (!S_ISDIR(dir->i_mode)) {
> +		f2fs_err(F2FS_I_SB(inode),
> +			 "%s: ino %u is not a directory", __func__, pino);
> +		set_sbi_flag(F2FS_I_SB(inode), SBI_NEED_FSCK);

Needs to add f2fs_handle_error(sbi, ERROR_CORRUPTED_INODE) to record error into
superblock as a hint for later fsck?

Thanks,

> +		err = -EFSCORRUPTED;
> +		goto out;
> +	}
>  	err = init_recovered_filename(dir, inode, raw_inode, &fname, &usr_fname);
>  	if (err)
>  		goto out;



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
