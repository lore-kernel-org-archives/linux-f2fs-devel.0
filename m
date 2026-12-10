Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E342606A323
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 07:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=WOATPUz2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=cwNfejbd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YjMWqkpR;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y56g+wGW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JsDCG86wGsha1SYguTRVeEuseOacsQgwnqbKjQ8fV2g=; b=WOATPUz244KO2l
	1A/v6V8rl7iVw8exUG4Jh1T6A5p+rdiwjWavDRiUH1asX4PJftZohy+IvBeeS/LQWWYtUWokwF8r9
	SyMuRFKvH0/0O9+Ep+uAk50MSyC5LMX4PS7NGV9ixRYGHdFCsYZ+uL2bZmq+RhROZR1cNjPU2aYTt
	g5I=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbYS1-000000007it-0Nfq;
	Thu, 10 Dec 2026 07:20:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbYS0-000000007in-1vGd
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 07:20:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=O5GxKar454wchpK9gUsRay6KjAXntJ9rqfAeHOC7Eag=; b=cwNfejbdUaG3e5SFWA7BFLbay8
 y9C7+a4sKyCWD4EgchVLPP16K6wg207/zDqnmn6FUOV1NJKtlev7LHSpfS0yADEppIbEsTttq/BR6
 4yNw2eRvoaKLElbrLk3ICsqiLfeB5E/Q2nk06e/Zz0RsQaAbcgQLJ8PwRp5VEC8JoH4c=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=O5GxKar454wchpK9gUsRay6KjAXntJ9rqfAeHOC7Eag=; b=YjMWqkpRQnIKciZ6bFqsmMR5Gz
 kMgeuO7X01QNGgYJlrZuNEsYyTd/DRZ3agSdn1Ts9yU044W+fcXBenkuayeQrpCo9s40GxG02hzK+
 YHaHTZBs4V5jhGWpTtdIBf3lD1vcrci7koo+TmOQPO/g1b3LaTHSdh3kXK05O4o0Hhxk=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbYRx-000000002fV-3O8i
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 07:20:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6E75540739;
 Thu, 10 Dec 2026 07:20:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29D901F0092B;
 Thu, 10 Dec 2026 07:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796887216;
 bh=O5GxKar454wchpK9gUsRay6KjAXntJ9rqfAeHOC7Eag=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=Y56g+wGWxgMN5eAK3e2VkCo/UJ8MijR+RBx9a7dHrdCTogwSrhbR7x8EfMuWRMUyM
 IFaH1DGWgrOyYc9pmU5IBj7DTxPxL83WFMQtvgL1w8cYA/fAyBgFifsYrIQdbX6tYg
 wP+f0Q2OqOCzlfYwPczfZxcBA5J6uSfg3Md1BJj2uwI++KXLXFvXSa1dcMWHe1Ex1O
 E4OW7/y8aJW0XvrhZxgairUOeV9WnkHRF7wTX5RjzLBZeCPBhi8Mq/WZ1jsLw/3y5C
 RBMeO2GSjcuJl+3xDol5gdgdf8BI5rM/yrEAPT/qRFr9NVg+T/wVZi2UhtPkDQKAra
 vTi0UVD/bhblg==
Message-ID: <3397bbe1-264d-468b-9ca5-51fc4fdc4549@kernel.org>
Date: Thu, 10 Dec 2026 15:20:13 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Cheng Yongkang <teel4res@gmail.com>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261026105042.1148554-1-teel4res@gmail.com>
 <20261026105042.1148554-4-teel4res@gmail.com>
Content-Language: en-US
In-Reply-To: <20261026105042.1148554-4-teel4res@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbYRx-000000002fV-3O8i
Subject: Re: [f2fs-dev] [PATCH v3 3/3] f2fs: refresh superblock CRC after
 MAIN_AREA alignment fix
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
> sanity_check_area_boundary() fixes the on-disk segment_count through
> __f2fs_commit_super(..., false), which does not refresh the superblock
> checksum.  segment_count is covered by the checksum, so the next mount
> fails with -EFSCORRUPTED after the alignment fix.
> 
> Recompute the CRC over the modified superblock before writing it.  Use the
> raw superblock's feature bit: sanity_check_area_boundary() runs from
> read_raw_super_block(), before sbi->raw_super is assigned.

Thanks, fixed w/ https://lore.kernel.org/linux-f2fs-devel/20261026002350.1451587-2-chao@kernel.org

Thanks,

> 
> Fixes: fd694733d523 ("f2fs: cover large section in sanity check of super")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Signed-off-by: Cheng Yongkang <teel4res@gmail.com>
> ---
>  fs/f2fs/super.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
> index b90831e..7dcf15e 100644
> --- a/fs/f2fs/super.c
> +++ b/fs/f2fs/super.c
> @@ -4023,6 +4023,13 @@ static inline bool sanity_check_area_boundary(struct f2fs_sb_info *sbi,
>  		raw_super->segment_count = cpu_to_le32((main_end_blkaddr -
>  				segment0_blkaddr) >> log_blocks_per_seg);
>  
> +		if (__F2FS_HAS_FEATURE(raw_super, F2FS_FEATURE_SB_CHKSUM)) {
> +			u32 crc;
> +
> +			crc = f2fs_crc32(raw_super, offsetof(struct f2fs_super_block, crc));
> +			raw_super->crc = cpu_to_le32(crc);
> +		}
> +
>  		if (f2fs_readonly(sb) || f2fs_hw_is_readonly(sbi)) {
>  			set_sbi_flag(sbi, SBI_NEED_SB_WRITE);
>  			res = "internally";



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
