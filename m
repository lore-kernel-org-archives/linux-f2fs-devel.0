Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D32606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=QX5fp8B4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=PJtUEet5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PBEJ0wZV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:In-Reply-To:MIME-Version:References:Message-ID:To:From:Date:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=ya1TXGqnFMWXK3MFSLBbQ1KSc+cOysAcu+aVBXBGA+s=; b=QX5fp8B4uFKfUgC2RjEz4OR+Sx
	a3m1AcNjaDsncRQoMdTBxYv8jKQoicgy9/vcXy98aYPJ2JocPcOypFya/QE/pAIBYvZ+8ZeWyp/uk
	M+I7iWGhewlhymu2KIKbY80v4q3bz/IkcsNnqEFWQkQxshfY81QLY8sHjlGYAqFWPQT0=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbfoS-000000007c7-47W3;
	Thu, 10 Dec 2026 15:12:04 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <hch@lst.de>) id 1xbfoK-000000007bc-2JoJ
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 15:11:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mpwwIeCbivD5IAgHsxhacM/jarZ9Ht82gza1rsj4xio=; b=PJtUEet58A6f5dG1AvuvQW6AAU
 azRk9EtO+f7X/V9D1EUPika32BAkm+r2n5pL8n7Trqv1dqgkQs2J4ZErAVIp9YvwBuhBxbQ/bCbXr
 GkKr2FBLsD+AZcwqLzownUzmL3zSpKGrQ59vHnd+E+wNeGEmtV2abeH+nWd+vTv/YBr8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mpwwIeCbivD5IAgHsxhacM/jarZ9Ht82gza1rsj4xio=; b=PBEJ0wZVFyIlwNKaIp9zSU63Z9
 Ls4Xvz1TJrUbDcExkrLgrUiABHQf2ebs20mgn+nbIE9Hc8WCZU9dCDcii/1S5XRvFYAen0njF1quA
 5q+mGIlfrQszT7wzCgVl333ARwcc/kBnXDPnjbS1eAvQmHvfWgTcYZN7LK/qndIW25Io=;
Received: from verein.lst.de ([213.95.11.211])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbfoH-000000004Fs-2ltS
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 15:11:56 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
 id C19AE68D0D; Thu, 10 Dec 2026 16:11:44 +0100 (CET)
Date: Thu, 10 Dec 2026 16:11:44 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Message-ID: <20261210151144.GC7297@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-13-aalbersh@kernel.org>
 <sashiko-outbox-255084@kernel.org> <20261208073514.GB29399@lst.de>
 <axfdeehTVQM2MvTd@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <axfdeehTVQM2MvTd@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xbfoH-000000004Fs-2ltS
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
Cc: fsverity <fsverity@lists.linux.dev>, Christian Brauner <brauner@kernel.org>,
 sashiko-reviews@lists.linux.dev, tytso@mit.edu,
 Carlos Maiolino <cem@kernel.org>, david@fromorbit.com, dsterba@suse.cz,
 Andrey Albershteyn via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>, Eric Biggers <ebiggers@kernel.org>,
 linux-ext4 <linux-ext4@vger.kernel.org>, Christoph Hellwig <hch@lst.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 11:53:59AM +0100, Andrey Albershteyn wrote:
> > > still NULL.  On a crafted XFS image whose descriptor range spans hole blocks
> > > overlapping the Merkle tree offset, those unzeroed folios are cached as
> > > uptodate and later copied to userspace by FS_IOC_READ_VERITY_METADATA in
> > > fsverity_read_merkle_tree().
> > > 
> > > Adding an else branch calling folio_zero_range(folio, poff, plen) when
> > > ctx->vi is NULL avoids caching uninitialized memory.
> > 
> > This does sound reasonable.
> 
> I don't think it's real. Sashiko is correct that we can mark these
> pages as uptodate, but I don't think ioctl() would be able to expose
> these to userspace as we need a valid fsverity descriptor to
> complete that ioctl(). Which we would fail to get when opening the
> file for ioctl().

Ok.  But is there any downside in doing the zeroing?



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
