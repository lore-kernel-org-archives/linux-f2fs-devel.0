Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B54EB606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 12 Dec 2026 08:05:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=UIql5STd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=X5LafOt2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=kr++hnjX;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kwtw1bV8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Content-Transfer-Encoding:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=voPTiE+JCxmz+blb0AW/G29VMPVNN8wQ9I/XzNmYwG4=; b=UIql5STdAqDuBM
	LiAIqThxawUk0cagauy1Xv/mi/K+1tgm43w5NgaLbXADj7wA9rh5X7u20ImU3g2oIdhp0/0rTupYH
	pgaipYUGvdL+uoEUfOh9iVnnp/AVqzGq8Y6xPthJavFMYkEyjGkbCKzfrV9L+r93YxU/+5k+thUWe
	zSs=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcI6G-000000000tO-1sXU;
	Sat, 12 Dec 2026 08:05:00 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xcI62-000000000sl-1MgO
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 08:04:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hNnzzpLFgTn6r1w5aiKhEAL/ihmn5GQgbfDIxDuewVk=; b=X5LafOt2bLGKsO9MjFxJJcNgS2
 RlmguguLNnV8Y0T0jA2m/zTdY20dWQtD89f8cruwSjwrLPUTM2ovSltM2XH/AOfzVuw+fnmJXrYMD
 syDiOUzChl8p9jnJ3O8SSwkDHVt/GNAASjaNP8vh3D+HRbiUZQcgci3LS/ByWS/wGR4E=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hNnzzpLFgTn6r1w5aiKhEAL/ihmn5GQgbfDIxDuewVk=; b=kr++hnjXlK/nQDF01x7fX0TUok
 l0G9rpM5VWfw38PX3FSc6t92zC6VTgCEB9qh4O7sD+k8Kt+a5cxSia+XkdD0tagSUXwPJaD2lpsR+
 50cVh0VCvWS9RF7XWJPW2xuOjYGHIkqhwp3X8up6kjf9ucJakK1f/dl83kyFKhmqmDf8=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcI5y-000000004wh-2AiT
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 08:04:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D08FA60105;
 Sat, 12 Dec 2026 08:04:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 615AB1F00936;
 Sat, 12 Dec 2026 08:04:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797062676;
 bh=hNnzzpLFgTn6r1w5aiKhEAL/ihmn5GQgbfDIxDuewVk=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=Kwtw1bV80Tj67Z6h1fgoEGrtgKBgtSRaWmyE0l15ZMIViARAn3V/SlbCYKM78eDVu
 NG2p32sI/m3f9chadxZFKKNFrbt6WVukWpSelyCSOSzTbjiVGpOiCZtgwWFPKVdKYQ
 Rp9pVk/zNqBzaLhH638AW/QRWtmA1oJXGt0lDO/odref9ELFy8MvdyHszWXvMYUAUX
 tS3AZxeFZ3yQy+olgp08lwv6PnSygQ8WuSC2SvpzSB9usEemmgbdbZlfOPkMg+inu/
 SpEoqXwVRAsc7ZNH75xJBc+xqEj1ztSOuBCNylBBBxeFYrdQPDNT0QYHyo8J7rkgWd
 igFH//OpTj66g==
Message-ID: <8435fa35-e3f5-4a8d-a940-7aaa579a2883@kernel.org>
Date: Sat, 12 Dec 2026 16:04:33 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Yifei Chu <yifeichu24@gmail.com>, linux-f2fs-devel@lists.sourceforge.net
References: <20261211124813.719943-1-yifeichu24@gmail.com>
 <20261211124813.719943-3-yifeichu24@gmail.com>
Content-Language: en-US
In-Reply-To: <20261211124813.719943-3-yifeichu24@gmail.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcI5y-000000004wh-2AiT
Subject: Re: [f2fs-dev] [PATCH v2 2/2] f2fs: don't hide a failed symlink
 rollback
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
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 20:48, Yifei Chu wrote:
> When page_symlink() or fscrypt_encrypt_symlink() fails, the inode is
> already linked and the dentry instantiated, so f2fs_symlink() calls
> f2fs_unlink() to take the name back.  The return value is discarded.
> 
> f2fs_unlink() can fail on that path: f2fs_cp_error() (-EIO),
> f2fs_dquot_initialize(), a failing f2fs_find_entry(), or
> f2fs_acquire_orphan_inode() running out of orphan inode slots (-ENOSPC).
> When it does, the directory entry may stay behind, pointing at an inode
> whose symlink body was never written, and nothing tells the caller that a
> name was left over.
> 
> Observed on 7.2.4 with the f2fs fault injection points FAULT_PAGE_GET and
> FAULT_ORPHAN set so that page_symlink() fails with -ENOMEM and
> f2fs_acquire_orphan_inode() fails with -ENOSPC: symlink(2) failed with
> -ENOMEM, the entry was still present after a remount, and readlink(2) on
> it failed.
> 
> Keep the error of the operation that failed -- that is what the caller
> asked about -- and log the failed rollback.  d_drop() runs for both
> outcomes on purpose: d_instantiate_new() binds the inode to the dentry
> before the rollback, which makes it a positive dentry, so even a
> successful rollback leaves a dentry that no longer matches the directory.
> d_drop() makes the next lookup look the entry up again.
> 
> Fixes: a6be014e1d28 ("f2fs: fix error path of ->symlink")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yifei Chu <yifeichu24@gmail.com>
> ---
>   fs/f2fs/namei.c | 13 ++++++++++++-
>   1 file changed, 12 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
> index 4f93e1e..451a0ed 100644
> --- a/fs/f2fs/namei.c
> +++ b/fs/f2fs/namei.c
> @@ -717,7 +717,18 @@ err_out:
>   		if (IS_DIRSYNC(dir))
>   			f2fs_sync_fs(sbi->sb, 1);
>   	} else {
> -		f2fs_unlink(dir, dentry);
> +		int unlink_err = f2fs_unlink(dir, dentry);
> +
> +		/*
> +		 * The dentry is positive after d_instantiate_new().  Drop it so
> +		 * the next lookup rechecks the directory entry after the
> +		 * rollback attempt.
> +		 */
> +		if (unlink_err)
> +			f2fs_warn(sbi,
> +				  "%s: failed to roll back symlink (ino=%llx, err=%d)",
> +				  __func__, inode->i_ino, unlink_err);
> +		d_drop(dentry);

Can you please rebase the code to last dev branch?

Thanks,

>   	}
>   
>   	f2fs_balance_fs(sbi, true);



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
