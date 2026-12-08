Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B515606A681
	for <linux-f2fs-devel@archiver.kernel.org>; Tue,  8 Dec 2026 07:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PxwH7AHL;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=cOqFdFLK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PD/wHiz5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:In-Reply-To:MIME-Version:References:Message-ID:To:From:Date:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=yS2FANtGAcqk6nd+FVd0/hpzlSe9dcW1J05MHw38IC0=; b=PxwH7AHLJgd2tz3GgoS/lynsJd
	rf8GQPI4J5CdLseRsEMVKUOXSaTP/zPe6wjwLeFEe4O/JCpcbW3b+V4wr15ZHfo32XUxIEcfJJ/lc
	0747MektSPs7WBd7wWF2W1HUsAJPFaVlAd3l/BCJgKWHHPS/gUxKf0soTg+VxiCfgeIA=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaphI-000000000qV-2Ckw;
	Tue, 08 Dec 2026 07:33:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <hch@lst.de>) id 1xaph8-000000000qH-1Uiu
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 07:33:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OffQMg/i6JwbOrgKQr7wgRA9grF+B+m+ADCL7tBcc6w=; b=cOqFdFLKTr6osqklMNUJuhshaP
 0rv5hjyYGW7Tbywkdi10n8jnPpmLVWnbtoeFks6fumlAtlWSpDUOrHmHisxSmhqpD5rdXnX8JPyGP
 SlCWEOhsbwA7u5oYOEk9IVW/DRb5SbDABRfQ34csJGhm4HPuwXTmJlQgOZZ6Jq9M/Mok=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OffQMg/i6JwbOrgKQr7wgRA9grF+B+m+ADCL7tBcc6w=; b=PD/wHiz51NmKP9YlX6f2XJP4KM
 tFuTKFgqMNwuw8AbMpb8idhCKSghU2o09b6XKuUOdaCJnwFN7SY2hXVj1JHQSB+3yTdo7moKGV+wb
 ZHcbw8b3MZrisTFWxr/BDMwfj3TJFFQLFShm+VKw4USR/oA59PP2ZvXmII2q3bxIFydc=;
Received: from verein.lst.de ([213.95.11.211])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaph7-000000000rF-3eSb
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 07:33:02 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
 id 63ED068CFE; Tue,  8 Dec 2026 08:32:52 +0100 (CET)
Date: Tue, 8 Dec 2026 08:32:51 +0100
From: Christoph Hellwig <hch@lst.de>
To: sashiko-reviews@lists.linux.dev
Message-ID: <20261208073251.GA29399@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-12-aalbersh@kernel.org>
 <sashiko-outbox-255023@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-255023@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xaph7-000000000rF-3eSb
Subject: Re: [f2fs-dev] [PATCH v21 11/23] xfs: don't report dio_mem_align
 and dio_offset_align for fsverity files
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
 Andrey Albershteyn <aalbersh@kernel.org>,
 "Darrick J. Wong" <djwong@kernel.org>, Carlos Maiolino <cem@kernel.org>,
 david@fromorbit.com, dsterba@suse.cz,
 Andrey Albershteyn via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>, Eric Biggers <ebiggers@kernel.org>,
 tytso@mit.edu, linux-ext4 <linux-ext4@vger.kernel.org>,
 Christoph Hellwig <hch@lst.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 08:30:59PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Should atomic write reporting also exclude fs-verity files?

I guess we could throw in the additional check, but given that direct
I/O isn't supported to start with, it feels at best like polishing.

Note that ext4 does report atomic limits for fsverity inodes as well,
so maybe the best is to change this in a follow up series for both.



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
