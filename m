Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0279C606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HW3opKFH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=J6Tg/TZG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=hQwHW7mc;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gu2TTpnX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=X2Bv7bO3/BrymfiaZwSHR14D13gv37LOi3OLKHEF00c=; b=HW3opKFHV0p/v4t7vGlDCikMpu
	swgoTFg13ATg99JDKSXm/K42YEr5uL3YXTG9YOEx1PvuLorUhQbadFXQO3UCaU035BiXZujVyBhIM
	uttmGzMODfARYkQ8YVUEqyTUZr21dM4wrnyd71OhYsxziXplJQurr6MLtNFvcKmgTf0M=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xd1wT-000000002va-1qX2;
	Mon, 14 Dec 2026 09:01:57 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xd1wG-000000002v8-3r7J
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 09:01:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gZD9aqPpjJ+FtdQ+DHhpupLvMrYoXHnJImd1xeVvaHk=; b=J6Tg/TZGklM75r9vcDK4bDJxXa
 N8Qybn8npdUWhO2/uEpF7UQxwLpB1YLhHRYOJGSpqMEgth7XszJMz+tztoRxran/ctmi3C0Q4Q83E
 8NjiULe03VoycR8Bwru4eh8hP3TS8qRndcOgJWX+jknHWnU2/tMyu3Df4aq0NGLkj08M=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gZD9aqPpjJ+FtdQ+DHhpupLvMrYoXHnJImd1xeVvaHk=; b=hQwHW7mc5Yc5br++ysi/mLej3O
 IaGKjzCD/HQJcb0yATsRubP7X+hQaRLGrfx0IVarMY4xwkA3hTycgIYqaAuFquLpcZ8FXLsS4OXeD
 e6btX+Bch8y43eK5RbK85z2Kn8W/zqlCMs7mOjxNfcjg4t1Yk1omgXvm0QEVpICuRqxU=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xd1wE-0000000085e-1a6Y
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 09:01:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1624343217;
 Mon, 14 Dec 2026 09:01:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FE231F01563;
 Mon, 14 Dec 2026 09:01:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797238897;
 bh=gZD9aqPpjJ+FtdQ+DHhpupLvMrYoXHnJImd1xeVvaHk=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=gu2TTpnX+/DgNdZF2IkNm91mxlnG3zXIA57VpEJYemd2i5tJnZxPm3vwos3tOhK45
 HyPwpIExCdSrq5F7scPPNJLDiD5wVu9kjik9fuxfkVgWdSC/gK8/LpJWAjPqCipwlZ
 03F0r0NkKTwKiLVHmwJxHv0M9cYivZ0CstH4nDaLnKkH/efbXJCiv3eAziZDhWOebg
 rqRrXfnAzOheZW2eY1JBEk0+53U8g4NxA42noSw/QcOZrXw/uqNBX6eh4VjsGV+IqB
 yUQAIc+cQVeW4MMBZ1ul2VQkIFJnAeL5kwES2tpUwaQ+nZ8wknkXemFvEAJ3AwukXL
 Z8jZ+wCVz5btA==
Date: Mon, 14 Dec 2026 10:01:32 +0100
To: Christoph Hellwig <hch@lst.de>
Message-ID: <ax-wZBbDs6GPM1o0@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261211233232.76047-1-aalbersh@kernel.org>
 <20261211233232.76047-5-aalbersh@kernel.org>
 <20261214074455.GA8589@lst.de>
 <ax-kdI1FrU4IVEkL@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
 <20261214084929.GB10118@lst.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261214084929.GB10118@lst.de>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xd1wE-0000000085e-1a6Y
Subject: Re: [f2fs-dev] [PATCH v22 04/26] fs,
 fsverity: add I_VERITY_BUILDING inode state flag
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
Cc: fsverity <fsverity@lists.linux.dev>, linux-xfs <linux-xfs@vger.kernel.org>,
 Christian Brauner <brauner@kernel.org>, Carlos Maiolino <cem@kernel.org>,
 david@fromorbit.com, linux-f2fs <linux-f2fs-devel@lists.sourceforge.net>,
 Eric Biggers <ebiggers@kernel.org>, fsdevel <linux-fsdevel@vger.kernel.org>,
 linux-ext4 <linux-ext4@vger.kernel.org>,
 linux-btrfs <linux-btrfs@vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-14 09:49:29, Christoph Hellwig wrote:
> On Mon, Dec 14, 2026 at 09:45:07AM +0100, Andrey Albershteyn wrote:
> > Yes, but make sense for me to still have to return early. On a large
> > file calling enable() again would return immediately instead of
> > waiting for the original enable() to finish and then just fail. The
> > early return here is probably a much more common than the race found.
> 
> True.  Maybe add a comment that it is intentionally racy?
> 

sure

-- 
- Andrey


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
