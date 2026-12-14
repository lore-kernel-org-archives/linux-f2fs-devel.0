Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E93C606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 14 Dec 2026 07:47:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=mQl238Sv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=S7bXkpl1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=AHTcJe6I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:In-Reply-To:MIME-Version:References:Message-ID:To:From:Date:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=scz8jKQmp6SI5MOyj9BS6RDkFWMpA0a7QeFZipSVUL8=; b=mQl238Sv5BXzgfKFJ5FReF2iTN
	BpmjALq1N/puqhpcQBWJtOQ7qKS13rejgOEPxjV9fV8DW+JdJ7TmkEWALNuMnX7NNHCiEL3TcHCid
	4lgGgmBFLzLrDG8FPIg2k+q7DqG8AYk/lQx5B47K0HHFIj+YnDcwKrPD7gy6uXBzT5Iw=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xd0mD-000000004Y3-34HN;
	Mon, 14 Dec 2026 07:47:17 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <hch@lst.de>) id 1xd0mC-000000004Xw-2TRi
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 07:47:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vB5iKqH4zYwFu7mcFaGi1PgIYV3IJ9+/a7qOTITXrSs=; b=S7bXkpl1OZEl0j+vtC2ErSqGi6
 bqHJdKoKhnDUzQOx6EMeE29k9IEUhyWOM2hkxsmUSMKhR7MjqGPtz8+A0l/Ripsc9QR8b5takdSad
 xHu00I0A68E7uFULLPmKssnGZ8P/GCafFtoGH0G1100Q6FAD9e5ZclWrCcVtOEGRfZ2k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vB5iKqH4zYwFu7mcFaGi1PgIYV3IJ9+/a7qOTITXrSs=; b=AHTcJe6IgikppGlXk3GicX6aMx
 M6E4qZ8UVozZf2IJKUjHc9iaOQctyNqbmg7ncK+d3LMUiXYN9nJP3h+6aI8jKLPyuXxW+8ALY6Ns8
 cyVqQB6vNqN1qA4KvXHiw08ROEwAovG72p7qcr5MnT0DWEDTy1VVwYA+2xMv+oBkD/pc=;
Received: from verein.lst.de ([213.95.11.211])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xd0m8-000000000xb-1EbU
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 07:47:16 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
 id 4F96F68BEB; Mon, 14 Dec 2026 08:47:04 +0100 (CET)
Date: Mon, 14 Dec 2026 08:47:03 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Message-ID: <20261214074703.GD8589@lst.de>
References: <20261211233232.76047-1-aalbersh@kernel.org>
 <20261211233232.76047-12-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261211233232.76047-12-aalbersh@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xd0m8-000000000xb-1EbU
Subject: Re: [f2fs-dev] [PATCH v22 11/26] xfs: don't read-modify inode flags
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: fsverity <fsverity@lists.linux.dev>, linux-xfs <linux-xfs@vger.kernel.org>,
 Christian Brauner <brauner@kernel.org>, Carlos Maiolino <cem@kernel.org>,
 david@fromorbit.com, linux-f2fs <linux-f2fs-devel@lists.sourceforge.net>,
 Eric Biggers <ebiggers@kernel.org>, fsdevel <linux-fsdevel@vger.kernel.org>,
 linux-ext4 <linux-ext4@vger.kernel.org>, Christoph Hellwig <hch@lst.de>,
 linux-btrfs <linux-btrfs@vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 12:32:17AM +0100, Andrey Albershteyn wrote:
> The read-modify without lock and inode_set_flags() is racy. Other
> threads can modify flags in between.

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

And this could use a a Fixes tag.



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
