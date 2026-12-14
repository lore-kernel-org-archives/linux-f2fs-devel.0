Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF4B606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 14 Dec 2026 08:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MBh1t2Gm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=BxwqGKv/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=eZHHbpsZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:In-Reply-To:MIME-Version:References:Message-ID:To:From:Date:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=8Z7WnVEPWo3w+gyr6tyric3V0fBgrEjTBAtj/+H+C4M=; b=MBh1t2Gmpb7BFOPNsBwphYzwpg
	xxllZ02MxP9CkZZUziBL/SJB9OP5qtDgH+oiTqHSKQoiYOk+7KmFL2o2SlFCVP378/ZbU9mhGXNR3
	ZFYCbzYkeiKg1A8aylY5wgeGFOHwMVGotYhcG7Iuryi6Ukay3el4AAYz7Gk/JramFPJA=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xd1kc-000000007IE-2fmW;
	Mon, 14 Dec 2026 08:49:42 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <hch@lst.de>) id 1xd1kb-000000007HP-0hRa
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 08:49:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=RGLX25ylbTBRB3M8XqPsLO9yU8aQSXwX3kLnNwsok0E=; b=BxwqGKv/ZfUKObzOUyPJCDrTDJ
 ikXVzsXP+8E6YFPDTVEVqg+XfOKwSCbJtoIOutQQG4MG/AIOpWJjIcKZBz/pQA6cLTrV8eURnura9
 T+grhS4rca+28WF2t842NCGXvYDA9AFfrBzPtcj0ddO/DPnIdozaDsvudsbjzOjUUzq4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=RGLX25ylbTBRB3M8XqPsLO9yU8aQSXwX3kLnNwsok0E=; b=eZHHbpsZx75f4sH/CyygiisZIS
 aAx6RUuNSTEOf6/c8H964CPxLWI1TDEjcnxK67kePKB/1IkZdhijb1dkTGmDhhLXqggqXmqG7QMFR
 SbKJ5PtnHH7DpGjiIBA1HUbCMOGSKnYewe+afs3j262wM4HxFvR2vwIgZmXndVrv2Fxo=;
Received: from verein.lst.de ([213.95.11.211])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xd1kY-000000006sP-1LXV
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 08:49:41 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
 id 5818A68C7B; Mon, 14 Dec 2026 09:49:30 +0100 (CET)
Date: Mon, 14 Dec 2026 09:49:29 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Message-ID: <20261214084929.GB10118@lst.de>
References: <20261211233232.76047-1-aalbersh@kernel.org>
 <20261211233232.76047-5-aalbersh@kernel.org> <20261214074455.GA8589@lst.de>
 <ax-kdI1FrU4IVEkL@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ax-kdI1FrU4IVEkL@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xd1kY-000000006sP-1LXV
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
Cc: fsverity <fsverity@lists.linux.dev>, linux-xfs <linux-xfs@vger.kernel.org>,
 Christian Brauner <brauner@kernel.org>, Carlos Maiolino <cem@kernel.org>,
 david@fromorbit.com, linux-f2fs <linux-f2fs-devel@lists.sourceforge.net>,
 Eric Biggers <ebiggers@kernel.org>, fsdevel <linux-fsdevel@vger.kernel.org>,
 linux-ext4 <linux-ext4@vger.kernel.org>, Christoph Hellwig <hch@lst.de>,
 linux-btrfs <linux-btrfs@vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 09:45:07AM +0100, Andrey Albershteyn wrote:
> Yes, but make sense for me to still have to return early. On a large
> file calling enable() again would return immediately instead of
> waiting for the original enable() to finish and then just fail. The
> early return here is probably a much more common than the race found.

True.  Maybe add a comment that it is intentionally racy?


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
