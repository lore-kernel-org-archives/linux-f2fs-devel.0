Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37356606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 12 Dec 2026 10:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=BfJOSUBW;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FAXC7XaJ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=S5z8ZMCA;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iLIPtIse
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Content-Transfer-Encoding:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cetY6gIMOkv+Tkx7Ta9WE7T4F8ujpUfhHYyFdNW5tqY=; b=BfJOSUBWCoo1ZF
	jFcTuCAZmOUntElszh/7+ISSQ4jtZLTqD0yQO+lM1ITqnla8wq2F31NOdLLhekVS07oVPmW0epVGk
	ZY3jr2P29WUq9qo1mCWJ2QTnJFIKdK74UG1Zuq84O0lJlSuFFHr6Mjq5UWPkOGWXFSoGAgZvm0ucN
	d4k=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcKAS-000000001Tu-24QA;
	Sat, 12 Dec 2026 10:17:28 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xcKAR-000000001Tm-2yUJ
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 10:17:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=S4PUJOlW1GnDDv8d6i8LyWwiP9OuBswqOsppyRIJE/4=; b=FAXC7XaJLSz9JmH8VWNLIx0/N+
 7mUI6/+ge14PhGr//Fj1t1iTwPQwPtw6kgtFjgAqINV5GeobheMdhO+fsDEa62WMu3emZQ94Avp1d
 NTwdU6HPMsj44KMWetTo3DwpQumw5u2H2H8qHsHI1lO9nGy/ek2vDswUaaUiJ+hRYVeg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=S4PUJOlW1GnDDv8d6i8LyWwiP9OuBswqOsppyRIJE/4=; b=S5z8ZMCAoH5GvrTIV+BLdIPOhp
 TzXgQrbD2GWSbpWnzN5Y1y6y0VL8Lq/lEBlD1EI+mLYEF4/Tqtra9Z5Mtm3qt/D0BS7OxuPN7qnJy
 MWnor1QhMqI7C9fYxhyreLbWfcNxM6JoydZdnN8RIfB3xAIVSS9K4C4tZWvPVPTrd+o8=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcKAR-000000005S0-1B4z
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 10:17:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E8AA040F88;
 Sat, 12 Dec 2026 10:17:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA2071F01562;
 Sat, 12 Dec 2026 10:17:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797070641;
 bh=S4PUJOlW1GnDDv8d6i8LyWwiP9OuBswqOsppyRIJE/4=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=iLIPtIseX+Xl46zHFQTAH7VnbxQdQ30H5KxgC566aUwzHGjIxIU07KmRdjKE7XTvH
 2miv52GUPgA/ZuZPj1CwAwuvgrcSoai1bk1Hyw6T28Zgv3Femojeibgha1OQ4FwwJm
 6ed0ahi697BDfxgsJujFXQaIlXjRmSX06hT1ihz3AKjglvdmPROSxyfu0z6S0U3FFF
 PhfvhjHv4IVg25If78FfX889R4UmKFXWqeb/ygEfkxCOEbgI/wLurUZXNlJgDaYg2g
 aEQveVQr1bOG0FgRJgQAesm3hX/sYMszVMUuh84auGlEs8dhSYilwH2Xmgic+M1TKE
 NnkpWG+NjHA/g==
Message-ID: <b3c87ca7-c58f-4b7e-beda-e8712c7cdebb@kernel.org>
Date: Sat, 12 Dec 2026 18:17:18 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Kelvin Zhang <zhangkelvin@google.com>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261210213219.489972-1-zhangkelvin@google.com>
Content-Language: en-US
In-Reply-To: <20261210213219.489972-1-zhangkelvin@google.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xcKAR-000000005S0-1B4z
Subject: Re: [f2fs-dev] [PATCH] f2fs: cache: mark cached block allocations
 as __GFP_RECLAIMABLE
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
Cc: Daeho Jeong <daehojeong@google.com>, linux-f2fs-devel@lists.sourceforge.net
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 05:32, Kelvin Zhang wrote:
> f2fs_create_cache() allocates struct f2fs_cached_block and its block
> data buffer with GFP_NOFS, placing them in unreclaimable kmalloc slabs
> (such as kmalloc-16k on 16KB-block filesystems). Because cached blocks
> are already reclaimed on demand by f2fs_shrink_cache() via
> f2fs_shrink_scan(), omitting __GFP_RECLAIMABLE mixes reclaimable cache
> objects into unmovable slabs and pageblocks, inflates SUnreclaim, and
> undercounts MemAvailable.
> 
> Pass __GFP_RECLAIMABLE in f2fs_create_cache() (and use gfp_t for flags)
> so both allocations are served from kmalloc-rcl-* caches and accounted
> under SReclaimable, matching the SLAB_RECLAIM_ACCOUNT slabs used by
> f2fs_kmem_cache_create().
> 
> On an arm64 Android device with 16KB pages and 16KB F2FS blocks, this
> moves >98% of 16KB kmalloc allocations (~423 MiB, ~27k objects) from
> kmalloc-16k to kmalloc-rcl-16k, shifting them from SUnreclaim to
> SReclaimable.
> 
> Fixes: 4e80250bcfbc ("f2fs: cache: implement metadata cache")
> Assisted-by: Gemini
> Signed-off-by: Kelvin Zhang <zhangkelvin@google.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
