Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4886606A68C
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=buvBfkGh;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=a66+P/dk;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=cnlc3Dlo;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nb+g4hV1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AuJ3TUecTw6McvuHAuAWXk5ZAQibI7XNimF7Uy/koEA=; b=buvBfkGhQgXnAED7Peq/y02Fve
	s+llyd105tDu2dlPj3g6L0rgUhRJQxiiho8uKOx+DJzCPz8t9ygpzpuzZ5r++CgtGb5wM3B5Cvi20
	u941tdXdc6TyAzz+1H4jvCcxQ8ryD3p2OtSK/EKccvGxgDCO7YbfplqCm84wSk2mb/e0=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbgEt-000000004jY-2JlJ;
	Thu, 10 Dec 2026 15:39:23 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xbgEr-000000004jQ-3CG4
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 15:39:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6jh/oqzGimfsyonG1PIzRPSXmeFbyNTOGfxRu/c421Y=; b=a66+P/dkpkDBdU7hxExLi/0NDn
 WPTgC82GceuQPJN8w8fBiY5yrfW64Gr+74RAwnG8Oa5cdLwUDYfqnqw1SZsqvNzOor+Q2z8bPyQ9k
 ksf2iYZ+hHBoKledu1bJOSsMsbCT24jDKvdvPM4+qsMJv0bLhuIYv/Km3oSLk6o3WCuc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6jh/oqzGimfsyonG1PIzRPSXmeFbyNTOGfxRu/c421Y=; b=cnlc3Dlo80kTSMMJOkujEaNFD8
 I1UVHREybR3AnjrQ0Gwobj6zpK45P4+/ycbp29jgmLK3EDu4WECNXUn9crdpTu2Bws/wOH9dBl9Y1
 f1dg4gJaE5zifZ/iRJSXcKy1elsaMWu2qgWKgHM+Mgfcq6Mh51hDEIiXj08J2iiPjAIo=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbgEq-0000000052W-1N6y
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 15:39:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 98D4F62EF5;
 Thu, 10 Dec 2026 15:39:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5A8A1F00A13;
 Thu, 10 Dec 2026 15:39:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796917154;
 bh=6jh/oqzGimfsyonG1PIzRPSXmeFbyNTOGfxRu/c421Y=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=Nb+g4hV1YES1+rB8dCF89QjvLfRxt6H4PmX1NEArRREeXurc5BQLuhR8cwI3Leirl
 5m5KhRzcPxh1QM7g+cMAWMOyaCPBtqkwd2TBm2DfxcAsuaobsmXyDoLqKNSI/pGYOY
 mJgvRNzjzrWaA7R92LV4iN/LTvQ3ij8cmyA73FjyoFfRZMGQ+dVsHyqvgEugXI8VTR
 ajYLmdhI/vWDZD+6qUcTPan3Higls3OUW2KITJdDu+RVqOfF/Lkdjj4+TR+kljqVmi
 wqEyAlXYAWKeRL2n0n7mICMT5cWPEbtWYF2FfE0CABm80ORBThDI/jl0NZvic2Wnco
 t2eZ74NO/e6uA==
Date: Thu, 10 Dec 2026 16:39:09 +0100
To: Christoph Hellwig <hch@lst.de>
Message-ID: <axrHKiRVP6m_Ues3@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-13-aalbersh@kernel.org>
 <sashiko-outbox-255084@kernel.org> <20261208073514.GB29399@lst.de>
 <axfdeehTVQM2MvTd@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
 <20261210151144.GC7297@lst.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261210151144.GC7297@lst.de>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbgEq-0000000052W-1N6y
Subject: Re: [f2fs-dev] [PATCH v21 12/23] xfs: handle fsverity I/O in
 write/read path
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Andrey Albershteyn via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: fsverity <fsverity@lists.linux.dev>, Christian Brauner <brauner@kernel.org>,
 sashiko-reviews@lists.linux.dev, tytso@mit.edu,
 Carlos Maiolino <cem@kernel.org>, david@fromorbit.com, dsterba@suse.cz,
 Andrey Albershteyn via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>, Eric Biggers <ebiggers@kernel.org>,
 linux-ext4 <linux-ext4@vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-10 16:11:44, Christoph Hellwig wrote:
> On Tue, Dec 08, 2026 at 11:53:59AM +0100, Andrey Albershteyn wrote:
> > > > still NULL.  On a crafted XFS image whose descriptor range spans hole blocks
> > > > overlapping the Merkle tree offset, those unzeroed folios are cached as
> > > > uptodate and later copied to userspace by FS_IOC_READ_VERITY_METADATA in
> > > > fsverity_read_merkle_tree().
> > > > 
> > > > Adding an else branch calling folio_zero_range(folio, poff, plen) when
> > > > ctx->vi is NULL avoids caching uninitialized memory.
> > > 
> > > This does sound reasonable.
> > 
> > I don't think it's real. Sashiko is correct that we can mark these
> > pages as uptodate, but I don't think ioctl() would be able to expose
> > these to userspace as we need a valid fsverity descriptor to
> > complete that ioctl(). Which we would fail to get when opening the
> > file for ioctl().
> 
> Ok.  But is there any downside in doing the zeroing?
> 

Not really, I will add it.

In other thread I added that this would be needed if xfs_repair
accidentally exposes uptodate pages while removing fsverity.

-- 
- Andrey


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
