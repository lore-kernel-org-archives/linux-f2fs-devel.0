Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1003606A32D
	for <linux-f2fs-devel@archiver.kernel.org>; Tue,  8 Dec 2026 09:17:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=L5ko/nJc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=aD+OIhAY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=OOIt5ZjE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:In-Reply-To:MIME-Version:References:Message-ID:To:From:Date:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=r6kOYI4RlXzwQ2bbJ6b006AGoAquqyEZFpFOqRfh8e0=; b=L5ko/nJcIBJlTulZIiwkUeKcz0
	i+wDbmXNOxx7m9Ru9OeZjmPbbl8zt+fwSQ+jPym+6YlcMeWkDfPh2zNLZHzR1am0xw9QRRkluWf4E
	p4o0xRYACu96y2qxmE57zjz8rdk1i2KPf2YXAfRexLMgYstBD+3wlXDTgVZFzk7lSHnY=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xarKD-000000005lb-1y8E;
	Tue, 08 Dec 2026 09:17:29 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <hch@lst.de>) id 1xarK9-000000005lP-3Wib
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 09:17:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dWItG81qbn4J2nSOO9YOuAscbZgYQvdhbX+7z4BASdg=; b=aD+OIhAY0F0HO9u0kjrVlKxHBk
 7Mg/n+VF/t8UKoaRt2WIAjKhrJIZGVaiGasOD2cFJYfY6rmIT1NFPYKh3H6b0axNEKiPk2QxaOgAG
 1pkb1pTV4ZUraEB16hspB8LKBJiWG/zT8cICraLh6/jUrR61NoRIuSTnfYrNlGumh8Ro=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dWItG81qbn4J2nSOO9YOuAscbZgYQvdhbX+7z4BASdg=; b=OOIt5ZjENZykeRzLbPb4XV/RAN
 tTiIUI6nvf+tuFSx9C+Tl/86bcWNPzVEf+KHr6MaTVSwlG0rePoNoJf4pwgLyjldqjkmqAtnvq8OJ
 yK6n3H++BzZYQ3Zp1Npa1wVSPy6IsKhNkM36ksBNddkNC3fnDV99bumHhAdfRa68OPGc=;
Received: from verein.lst.de ([213.95.11.211])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xarK6-000000006Hl-48Gs
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 09:17:25 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
 id EA55D68CFE; Tue,  8 Dec 2026 10:17:14 +0100 (CET)
Date: Tue, 8 Dec 2026 10:17:14 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Message-ID: <20261208091714.GA1765@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-9-aalbersh@kernel.org>
 <sashiko-outbox-254906@kernel.org> <20261208072215.GC29145@lst.de>
 <axfFY9_ahsiRNOk9@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <axfFY9_ahsiRNOk9@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xarK6-000000006Hl-48Gs
Subject: Re: [f2fs-dev] [PATCH v21 08/23] xfs: introduce fsverity on-disk
 changes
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 10:08:49AM +0100, Andrey Albershteyn wrote:
> > Or using the helpers, although I find the semantics a bit confusing.
> > 
> 
> I don't think only local var is going to help here, we either still
> want to initialize it with inode flags or use inode_set_flags() with
> right mask.
> 
> So, I think this needs local var + inode_set_flags() + helper
> to strip S_VERITY.

Sounds good.


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
