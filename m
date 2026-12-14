Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FF7606A330
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 14 Dec 2026 07:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Ytv3BBCU;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=dubb7fEs;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=LoCqaGSW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:In-Reply-To:MIME-Version:References:Message-ID:To:From:Date:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=OLDBuq+4QvBTza2ZAgD0yKUDxs8N+H5bYO6uQBj2rak=; b=Ytv3BBCURDAcfOWkMZlpD77hAK
	aTmj2TSbkfy8bQwLvbzwTqWwQoWrqwqncG5Xxqpo8zYI0EOFiS8WCbBETCRyBTF4uc2z2oeulrJnf
	PaQT48PZZyY5xyWUyTmcDVE8E1xe65FMmHE1zfy1BsM6n5jQltv+5nk7+9dtqP+ijIQ4=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xd0k6-0000000079I-3mEK;
	Mon, 14 Dec 2026 07:45:06 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <hch@lst.de>) id 1xd0k5-0000000079B-3YOF
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 07:45:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lu82gg87BV+XYI3n3YL/2MXbRgCw04q2tMDboPrItfk=; b=dubb7fEsaa6atFHP0GxPb/gX/M
 T/lZeEF78EsBagTzmzXng8zCz41OLEYpn+UTs/KThiyPtvk24EKCkKUMYnsr2VYJUblP9aDJpa0Ti
 1gTREJQtm4xGnNNueRxtRedI5tWlsi+Oi7iNuEAmQqdtUbq55Gt8KpGYsiRJc0VTU3Qw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lu82gg87BV+XYI3n3YL/2MXbRgCw04q2tMDboPrItfk=; b=LoCqaGSWev0J3FuSTeO5dKlSI8
 AOpcaZWV5LpQEhGt+kwUxesTEoyPlHtAJPox7P61c/eBJLYcsA0bFR8jT9yzCXG7QbupNraHlr68h
 eQ9oszJ/rM1T3Esph/qlNT7dw64cjqldfzIU/gSGtsqKKUX16t2AVikOAqYVShx+67fY=;
Received: from verein.lst.de ([213.95.11.211])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xd0k5-000000000o3-0nDq
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 07:45:05 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
 id D78E568BEB; Mon, 14 Dec 2026 08:44:55 +0100 (CET)
Date: Mon, 14 Dec 2026 08:44:55 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Message-ID: <20261214074455.GA8589@lst.de>
References: <20261211233232.76047-1-aalbersh@kernel.org>
 <20261211233232.76047-5-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261211233232.76047-5-aalbersh@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xd0k5-000000000o3-0nDq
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

On Sat, Dec 12, 2026 at 12:32:10AM +0100, Andrey Albershteyn wrote:
>  	trace_fsverity_enable(inode, &params);
>  
> +	if (fsverity_is_building(inode)) {
> +		err = -EBUSY;
> +		goto out;
> +	}

As pointed out by Sashiko the unlocked test is kinda racy.  But with
the new locking from Eric, we probably don't really need it anyway.

>  	err = vops->begin_enable_verity(filp);
> -	if (err)
> +	if (!err) {
> +		spin_lock(&inode->i_lock);
> +		inode_state_set(inode, I_VERITY_BUILDING);
> +		spin_unlock(&inode->i_lock);
> +	} else {
>  		goto out_unlock;
> +	}

Not sure if I missed this last time, or it is new, but the structure
here is a bit odd.  Please stick to the normal goto on error and not
hide it in an else:

	if (err)
		goto out_unlock;

	spin_lock(&inode->i_lock);
	inode_state_set(inode, I_VERITY_BUILDING);
	spin_unlock(&inode->i_lock);



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
