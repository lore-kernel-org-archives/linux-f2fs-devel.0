Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E75606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 07:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=WUOGp+LV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RwnK7MH8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QJRWvw7C;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lq9YkdTx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=p1TdYkaNDCrQz2pY6z2Y879ttBk/kN1kC3mmrgBE2z8=; b=WUOGp+LVNMU5FX
	pf9P2UPpoFLGpSJ71ba6ICxL4mzTWy7nB6tnuelf58UIvLLtNpfD5sHEO2fAURyQJ2cB+jKrrIQ7D
	+SOCaHvCq3d4Pg021dhl+G8hHqoPwcDc5kQ+7GjN7uE1UOB3LxTEDgAYh9RMszXuC1aGnQWSqng3n
	6fU=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbYPx-000000004gE-3Zbe;
	Thu, 10 Dec 2026 07:18:17 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbYPv-000000004g7-3BEE
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 07:18:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OutQ8zhmgwCor2i/X/1xFDE7GIzaUfUq5rtq7erzx+c=; b=RwnK7MH8JJAo8ynMlBRdi1GzrT
 1BA2stC7NiSIEIV3VH2emA6/bNLdG+b+ncOAMe6vD9UqXaAm/+at8dFu2hiHucmyjdcFhD/BrBafl
 74XA3EI6BivIGCKFc8yYJ7eT3We24B8h2QlQvQMToqG4FniXHncXgNyZ0QBJ34bBfciE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OutQ8zhmgwCor2i/X/1xFDE7GIzaUfUq5rtq7erzx+c=; b=QJRWvw7C2MaTehTRiSneembpMK
 q5H31NtKLx8x39Cz/wHOvGG1prGJUdQoL0gbFyqeBRi2YaOShrajCbtSMIwl5CM3rNxJoubqTHvBy
 swLdr7++tbXSIWlHyHEh/CIW/hoxmxnT4PEj9JZlwdJzBt4LQ8B8NfxzNTRhrtfF/lKM=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbYPu-000000002fd-0k2g
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 07:18:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C1CDC4118A;
 Thu, 10 Dec 2026 07:18:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B40001F00936;
 Thu, 10 Dec 2026 07:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796887088;
 bh=OutQ8zhmgwCor2i/X/1xFDE7GIzaUfUq5rtq7erzx+c=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=Lq9YkdTxQB5SxkYNtpDXXN0n2dT6W/vHcc+iX7RUhRlC5GJnMS2YYrir4njeswwgP
 +pIaHmEhyixleoVO1n48ioaTAPdRLG0erztd0RS1Hy3vo0hJCtW3rgDv+YjZTUcwEI
 uEH2ejiqb3zJHG3Yn+LKYgbx/L+YbHtfXZWsCL+41DGA7bNquPI2oW0b7M0tpHvnfT
 q4RnGpTaINjRsDaWt1Dg8KPaXNNJpNPcwLELWFAAxEEGzeevLaNpCKGBuqp3xEZ53x
 IhfMt327DfV/RDVUqIVihvt4X+IJBX+rpL20ANx9pIu4MtAScmn3D2ghd26HGQR/nI
 b7BaPuJy2C+9A==
Message-ID: <53051f5a-7d6e-4c90-9299-01ed272a0672@kernel.org>
Date: Thu, 10 Dec 2026 15:18:06 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Cheng Yongkang <teel4res@gmail.com>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261026105042.1148554-1-teel4res@gmail.com>
 <20261026105042.1148554-3-teel4res@gmail.com>
Content-Language: en-US
In-Reply-To: <20261026105042.1148554-3-teel4res@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbYPu-000000002fd-0k2g
Subject: Re: [f2fs-dev] [PATCH v3 2/3] f2fs: reject MAIN_AREA boundary
 underflow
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/26/26 18:50, Cheng Yongkang wrote:
> sanity_check_area_boundary() computes
> 
> 	main_end_blkaddr - segment0_blkaddr
> 
> as u64 when main_end_blkaddr < seg_end_blkaddr.  A crafted superblock
> can make main_end_blkaddr smaller than segment0_blkaddr, so the
> subtraction underflows and cpu_to_le32() truncates the result; the
> function persists a wrapped segment_count (0xfffffffd in the
> crafted image) and the next mount rejects the filesystem.  The
> same path can also leave the error workqueue dereferencing freed
> superblock state:
> 
>   BUG: KASAN: slab-use-after-free in f2fs_commit_super
> 
> Reject the underflowing geometry before the subtraction.
> 
> Fixes: fd694733d523 ("f2fs: cover large section in sanity check of super")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Signed-off-by: Cheng Yongkang <teel4res@gmail.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
