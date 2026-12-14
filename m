Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC5F2606A32D
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 14 Dec 2026 08:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=loNIaFJ6;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=E9kp3C11;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=IlN2sUmu;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BtWS/Pv5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JZ9NfA/BWl5kMbi0p5UWG8RhqROWOcNz2hlgkLkuYUM=; b=loNIaFJ6ImjmPrRSA4cqlhwwJe
	N5SdufaRvdnb/WFWR/f/niK+WJxSpJU6Py1Md5wmq5FWM9WiHXUfA7LfiBmtZhbwQqZysXjrfW0/F
	cOHO8SOt1k/qrfeWMNOBp/97fYi3ej8L4KbO1tTIY95jsDCG47Wu0KZt4MyYzyJweJU8=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xd1gQ-0000000064B-3Yvs;
	Mon, 14 Dec 2026 08:45:22 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xd1gP-00000000645-2LsZ
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 08:45:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GQuCwF1ouMXNVsWfSV1b4f0ojN+JOT+SeLgEI6CPZgs=; b=E9kp3C11CvSfknqGn+morHfAs1
 xsbzlkXzV4a72XIGmkN+ArZQOokPAljkLGmSuUS1QBZHHp+GLlRutESZWO8xq6cMjdCPF8R1JGJsk
 D+RIbUxP7z1d/7rbG40SHmxetTQJt4fuH68z3nb+o6TTMk6Q8rdV8FfpcWXki2LQrv7g=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GQuCwF1ouMXNVsWfSV1b4f0ojN+JOT+SeLgEI6CPZgs=; b=IlN2sUmu0g3nyZ5+N8cKj6uoKy
 ZiqnBUbqDl8Mn8BHPT9E5al4ZLl7dnwAcAoIQycoXbiM38CmRQ8NvnflUvuqEdP8ulTu2ozAFs+9Q
 QV9BcAvK1zNNwFYsBCSqKGGY/HjFJReLIQdNDqCdzQWoy7P6zNciostx08b7McaIQRYI=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xd1gN-000000006Mi-04Kq
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 08:45:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9B17B42A1B;
 Mon, 14 Dec 2026 08:45:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4F671F00936;
 Mon, 14 Dec 2026 08:45:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797237913;
 bh=GQuCwF1ouMXNVsWfSV1b4f0ojN+JOT+SeLgEI6CPZgs=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=BtWS/Pv5OMQeN8F83QmR4qkUMQcwC3utW0pxfR50MAZC+75KafLNQHPTEqUEvAPEO
 2v/+ktmEZTeM6RARLbOYXc20jdgk8DXpENZMnZnB58XGZBJfCHHEEEgaDmXcm3Afnq
 juZA0ONPJHD2xGvnDDxtw7LnQ0x3czo16M7pZU96auZ2A4qHiWVE4Bb8dqIOxZwcG8
 PL+nWaPfL+3aTl56HrT8q40jF7lK+khTnWRb1dNxo4DIO0SFhNO1kJ5lGtkO4qNXU6
 y9p18yW7z+4pkomTWkjJqrWQYkNY8RP2fuOM1+q+qUKG+qKewv5yxc9IeZEPfmKVzI
 9/CfHFjeOKfPA==
Date: Mon, 14 Dec 2026 09:45:07 +0100
To: Christoph Hellwig <hch@lst.de>
Message-ID: <ax-kdI1FrU4IVEkL@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261211233232.76047-1-aalbersh@kernel.org>
 <20261211233232.76047-5-aalbersh@kernel.org>
 <20261214074455.GA8589@lst.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261214074455.GA8589@lst.de>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xd1gN-000000006Mi-04Kq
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

On 2026-12-14 08:44:55, Christoph Hellwig wrote:
> On Sat, Dec 12, 2026 at 12:32:10AM +0100, Andrey Albershteyn wrote:
> >  	trace_fsverity_enable(inode, &params);
> >  
> > +	if (fsverity_is_building(inode)) {
> > +		err = -EBUSY;
> > +		goto out;
> > +	}
> 
> As pointed out by Sashiko the unlocked test is kinda racy.  But with
> the new locking from Eric, we probably don't really need it anyway.

Yes, but make sense for me to still have to return early. On a large
file calling enable() again would return immediately instead of
waiting for the original enable() to finish and then just fail. The
early return here is probably a much more common than the race found.

> 
> >  	err = vops->begin_enable_verity(filp);
> > -	if (err)
> > +	if (!err) {
> > +		spin_lock(&inode->i_lock);
> > +		inode_state_set(inode, I_VERITY_BUILDING);
> > +		spin_unlock(&inode->i_lock);
> > +	} else {
> >  		goto out_unlock;
> > +	}
> 
> Not sure if I missed this last time, or it is new, but the structure
> here is a bit odd.  Please stick to the normal goto on error and not
> hide it in an else:

sure

> 
> 	if (err)
> 		goto out_unlock;
> 
> 	spin_lock(&inode->i_lock);
> 	inode_state_set(inode, I_VERITY_BUILDING);
> 	spin_unlock(&inode->i_lock);
> 
> 

-- 
- Andrey


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
