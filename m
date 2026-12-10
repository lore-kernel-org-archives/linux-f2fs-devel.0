Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17364606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MOKOXnHM;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kBUTuA+Y;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=mne40SQM;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkUyZexx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qwoiOZyls5YdXjVzMXYEZnKsz8EdSnlf7DyVkgEeu9A=; b=MOKOXnHMJ1ILcf/sCGwxjN1wIT
	egxY8mqPVZDK7fHZ/JYu3+1JbH/ebA7BYbsbS7SUP/7sLgg14Edon4rbaDN6SVzu0a8cJqV3gFqDB
	x75ghET79e+Yb056PEHYYx8maxTPAnOC7A8FptQFr1LMmmo9tW4jI+2KDbnK+oHf91Ac=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbhSD-000000006et-0d1C;
	Thu, 10 Dec 2026 16:57:13 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <jaegeuk@kernel.org>) id 1xbhSB-000000006em-162Q
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 16:57:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=DAc5CMSAtroWYTChBq4X5kvuAW/be6XHBXfQD9tW+6U=; b=kBUTuA+YHJOj2snOL98Jj1QUFJ
 ZV3zGoDEeWcuu7q46+FPmlhy9nHd716sd039x6HdIlJUJEJManTuFrH0baeWUURKIWvU5AS8KEQJC
 v22habXk7OEiCxjnyVuqp1bA2AyzvUVTqULxpmy0XmfwGb/ovWyKel3LBC9TSnUi3yIM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=DAc5CMSAtroWYTChBq4X5kvuAW/be6XHBXfQD9tW+6U=; b=mne40SQMHRqeUhoKwFpQzYAFbz
 og7nkoX7zCp+3QRKt5pHizSfXt+gnKJWqbdUCQ1ADanfWL90yzP02rv/V7Zx83KMHZPVjiXMUgjTU
 o6DMHACxPTYN+kvFeTRKzbH0nURwxNV+dqjcujhS2jStf1pgiMvHjV6eFNkRXAhpMzew=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbhSA-000000007eR-31ws
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 16:57:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 616CF43726;
 Thu, 10 Dec 2026 16:57:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB9E21F0092B;
 Thu, 10 Dec 2026 16:57:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796921825;
 bh=DAc5CMSAtroWYTChBq4X5kvuAW/be6XHBXfQD9tW+6U=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=gkUyZexxR2GLwc0IVzhGMH3ItLxKkeOs/vt1BkWdmlCYEIQ9S3VYAc7spWG+QoXD1
 DMrJDLw6AgqnyCx58Hw+JSg0YIa6afIuYbby0wl0wY9FikdxsuTSn7ptov3uuBe3xK
 ZEBgSuGzEO+U7/5ifQEcMca4Dcl9GeiBgLSqwczNcSfvHUsgNEReCQDBGgoDNBBYr3
 Wr4gEEH0YQIU1Ho6a2Hf9aq9JmXDV7xZbrYGlB6tNEzOvLjnVVGIo4g7aoZ5noMOSz
 J1xZ31fNeEKGJ3JEjJgRWmxqzksccaAeWaefi4C+oq/k7Fckjgp/VmANZgcE5/4szE
 Om6IeCa8cQG4g==
Date: Thu, 10 Dec 2026 16:57:03 +0000
To: Jan Prusakowski <jprusakowski@google.com>
Message-ID: <axrZ35-xEdsk8BH_@google.com>
References: <20261207141258.4085122-1-jprusakowski@google.com>
 <20261207141258.4085122-3-jprusakowski@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261207141258.4085122-3-jprusakowski@google.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbhSA-000000007eR-31ws
Subject: Re: [f2fs-dev] [PATCH 2/5] f2fs: compress: abort on read error in
 prepare_compress_overwrite()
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
Cc: Daeho Jeong <daehojeong@google.com>, Eric Biggers <ebiggers@google.com>,
 linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/07, Jan Prusakowski wrote:
> prepare_compress_overwrite() reads the existing pages of a compressed
> cluster before they are partially overwritten. If a folio is still not
> uptodate after the read, the function releases everything and restarts
> from the beginning.
> 
> When the read failed because of a persistent device I/O error (e.g.
> dm-error in generic/250 and generic/252), every retry fails the same
> way. Commit 3147ee567dd9 ("f2fs: fix potential deadloop in
> prepare_compress_overwrite()") bounded this loop with
> f2fs_handle_page_eio(), so after MAX_RETRY_PAGE_EIO attempts checkpoint
> is stopped with STOP_CP_REASON_READ_DATA. As a result, a read error in a
> single data cluster shuts down the whole filesystem instead of failing
> the write with -EIO.
> 
> Return -EIO as soon as a folio is found not uptodate. Keep calling
> f2fs_handle_page_eio(), so that repeated failures on the same page
> across calls (e.g. from background writeback) still stop checkpoint as
> before. Both callers already handle errors: f2fs_write_begin() fails the
> write, and f2fs_write_cache_pages() stops writeback of the inode and
> returns the error, leaving the pages dirty.
> 
> A folio that disappeared because of truncation (filemap_lock_folio()
> fails) still restarts via release_and_retry, which is now a separate
> error path after the success return.
> 
> While at it, unlock the folios in cc->rpages before dropping our
> references to them in both error paths, so that a folio is never
> touched after its reference is released, and drop the check of ret
> before the success return, which is always true at that point.
> 
> Fixes: 4c8ff7095bef ("f2fs: support data compression")
> Assisted-by: LLM
> Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
> ---
>  fs/f2fs/compress.c | 24 ++++++++++++++----------
>  1 file changed, 14 insertions(+), 10 deletions(-)
> 
> diff --git a/fs/f2fs/compress.c b/fs/f2fs/compress.c
> index ecaabc19a98c..d7839bfd87fe 100644
> --- a/fs/f2fs/compress.c
> +++ b/fs/f2fs/compress.c
> @@ -1287,23 +1287,27 @@ static int prepare_compress_overwrite(struct compress_ctx *cc,
>  
>  		if (!folio_test_uptodate(folio)) {
>  			f2fs_handle_page_eio(sbi, folio->index, DATA);
> -release_and_retry:
> -			f2fs_put_rpages(cc);
> +			ret = -EIO;
> +			/* folio i has been added to cc->rpages as well */
>  			f2fs_unlock_rpages(cc, i + 1);
> -			f2fs_destroy_compress_ctx(cc, true);
> -			goto retry;
> +			goto put_pages;

Chao,
Do we need to do f2fs_handle_page_eio() for DATA here?

>  		}
>  	}
>  
> -	if (likely(!ret)) {
> -		*fsdata = cc->rpages;
> -		*pagep = cc->rpages[offset_in_cluster(cc, lblk)];
> -		return cc->cluster_size;
> -	}
> +	*fsdata = cc->rpages;
> +	*pagep = cc->rpages[offset_in_cluster(cc, lblk)];
> +	return cc->cluster_size;
>  
> -unlock_pages:
> +release_and_retry:
> +	f2fs_unlock_rpages(cc, i);
>  	f2fs_put_rpages(cc);
> +	f2fs_destroy_compress_ctx(cc, true);
> +	goto retry;
> +
> +unlock_pages:
>  	f2fs_unlock_rpages(cc, i);
> +put_pages:
> +	f2fs_put_rpages(cc);
>  	f2fs_destroy_compress_ctx(cc, true);
>  out:
>  	return ret;
> -- 
> 2.56.1.915.g69d5ec7298-goog
> 


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
