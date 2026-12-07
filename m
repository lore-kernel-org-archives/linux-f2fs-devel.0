Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36AD1606A32D
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=m5kvDYWD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=EsqYI/e3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QGEM1FBj;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=er80JIN1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lrDAVh4kakIyvzfENWrmcBScA9YZw5Dh6tTV+UwnIxA=; b=m5kvDYWDaD5Evc8LKMrTd21Iqx
	VRMO2Dm+H3VkRxtDWR04frbjtfr8EsXpavzBynKvN+pWQyosmRc/pjzyRUC2DWhkG7Ec66FfAlpc/
	6Q5Do4UhGK7PQ2xUCuYRcPtombeNyh/FEBXonUL0ZYIGY5r+iTY40YiSOZgWbicEJj9A=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaaOE-000000001sa-3wUN;
	Mon, 07 Dec 2026 15:12:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <zlang@kernel.org>) id 1xaaOD-000000001sQ-3OTg
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 15:12:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xTyRQGYS9U2exWufUg+KU91vGM4EGfKItLPcuZA+I3Q=; b=EsqYI/e3l1H9y4QF38zhrZ5Wpt
 08MJBAM175vCweFys6PYS7a9Ja51QMyTiU0xfif52n9PVVzNZmW7IyldtnxqXUkzdBxss9C/08fCj
 Zc0OunnTDWcfH55XWBHAqBypq8hU8atVHEHT/8TX6pGR+NpNqLsX04MWRIy4nSkGfb04=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xTyRQGYS9U2exWufUg+KU91vGM4EGfKItLPcuZA+I3Q=; b=QGEM1FBjbeCufnvwthiUJ6LpG9
 JYkTbEJ5ilzcnGuEpaFhlkrYCnfzUVLwEEF9z2uV5rBkMg+zimKonHmYpzIm5GJADLvSjTvXUtHrJ
 nv65agi/FYvog2L2QZbncum7WGjNlgGyrWi+RtMv0b7C3nZ7TaF4/9F48Vyq1buKeoSc=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaaO9-000000003W2-2Yde
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 15:12:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F3AAC61D7E
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon,  7 Dec 2026 15:12:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23B181F00A1A;
 Mon,  7 Dec 2026 15:12:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796656339;
 bh=xTyRQGYS9U2exWufUg+KU91vGM4EGfKItLPcuZA+I3Q=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=er80JIN1/P800wcB9RwUJRXLqscMPKkafUV3515GjdrK61yhM5N6kgRc6gt0Gh5yL
 GlgvO/iTstDLnwrHxglikN7Tk/NFnm+CXDZ83Mu4Lil5Taffk5wx0kM9975aYTBMhG
 KmV8bupCdwv2nf8XW+ZEjrpOGpYEiSd7tYdtsCEWjcWZ8Eq3T6DSchXSdFaHvZQilf
 y86PjlefH64v4drN2Zfq9KH5uB2n7cKbH5LBt2X6Puja1Ou9/Fvht0eHw5EnYhNsVE
 6L6lCRj8ykxy6EMVrnAAmbxlRiFr+2FVtXe9v12h1J6VTJZc9wP9B7OmB8Ks71LDU7
 iUqXSm6686bWQ==
Date: Mon, 7 Dec 2026 23:12:07 +0800
To: Anand Jain <asj@kernel.org>
Message-ID: <axbMtcrBPJOfktCA@zlang-mailbox>
Mail-Followup-To: Anand Jain <asj@kernel.org>, fstests@vger.kernel.org, 
 linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org,
 linux-xfs@vger.kernel.org, 
 linux-f2fs-devel@lists.sourceforge.net
References: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
 <20261130-f_fsid-v2-4-c11fd1a5eaeb@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261130-f_fsid-v2-4-c11fd1a5eaeb@kernel.org>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xaaO9-000000003W2-2Yde
Subject: Re: [f2fs-dev] [PATCH v2 04/20] fstests: add FSNOTIFYWAIT_PROG
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Zorro Lang via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Zorro Lang <zlang@kernel.org>
Cc: linux-xfs@vger.kernel.org, linux-ext4@vger.kernel.org,
 linux-btrfs@vger.kernel.org, fstests@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 07:03:06PM +0800, Anand Jain wrote:
> Define `FSNOTIFYWAIT_PROG` for an upcoming test case that uses `fsnotifywait`.
> 
> Reviewed-by: "Darrick J. Wong" <djwong@kernel.org>
> Signed-off-by: Anand Jain <asj@kernel.org>
> ---

Reviewed-by: Zorro Lang <zlang@kernel.org>

>  common/config | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/common/config b/common/config
> index 69e5d83319b8..76b43b8c6ad9 100644
> --- a/common/config
> +++ b/common/config
> @@ -242,6 +242,7 @@ export BTRFS_MAP_LOGICAL_PROG=$(type -P btrfs-map-logical)
>  export PARTED_PROG="$(type -P parted)"
>  export XFS_PROPERTY_PROG="$(type -P xfs_property)"
>  export FSCRYPTCTL_PROG="$(type -P fscryptctl)"
> +export FSNOTIFYWAIT_PROG="$(type -P fsnotifywait)"
>  
>  # udev wait functions.
>  #
> 
> -- 
> 2.43.0


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
