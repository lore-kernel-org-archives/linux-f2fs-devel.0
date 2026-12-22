Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A51A0606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 22 Dec 2026 09:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SCR2nxcQ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=TUKNPa5w;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Lr7BSxDz;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dqLy6Xzz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tuCC3SqDYUNrPbwB89bB24lZd4tkynh0b+dDyofpZA8=; b=SCR2nxcQFwK4ryU0bxRAT37qkz
	vAUYEZ8WOLbVNnqqU8xurQWm72YrL/f4yYD1pyZPgEWiGWjsN6+Cycusn67YQI6NyaegqYNqA9twV
	1RIU+OPyDATFtFyIH/Fmby/3rlYTEVNleZQ/nOJ0YcChzp5us7dPIjwSi23rFoGzDlk4=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfwOQ-000000008Pv-0O6y;
	Tue, 22 Dec 2026 09:42:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xfwOO-000000008Pg-2DVa
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 09:42:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uYcSwMTI7aBiDDHf95HmFB36WXRF4q40ri0FXrPCifk=; b=TUKNPa5w/TMgq0LS1DPUdYK2Ok
 0P5++jzZw6va3/gciSJqJRYS4LalpUZakIxN1+Q//M81akKxEInUG+gVWm+eg9Kd4T/zcZg0uBuyq
 LfItVePI2/+Jmv3WWamt0iT17FPRnMv3I2Yz/9LHZs+KQ0SBM4KnHuMNLXppPt3pEW8g=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uYcSwMTI7aBiDDHf95HmFB36WXRF4q40ri0FXrPCifk=; b=Lr7BSxDz9Z8d6cMJNhM+U92XUq
 EfqjIZj5C1GcyI909/BezicxWckZQM13eDmCaH0CDI0KbeFWLtN9+GIYKi/cLN2bIUkWocgoLdFBn
 e1BtDTTxgmCbVpRPRTjTSkV8OIGvJVvfztbEHNYpANyM72SRV+N5ImGzmZ2WCX9fw0vI=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfwOM-0000000050z-3oOK
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 09:42:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3F62661181;
 Tue, 22 Dec 2026 09:42:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BDDE1F000D9;
 Tue, 22 Dec 2026 09:42:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797932561;
 bh=uYcSwMTI7aBiDDHf95HmFB36WXRF4q40ri0FXrPCifk=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=dqLy6XzzX1Q00LDrbR5HuIHGVBEut2K1dhEnSH4cntGBEgh1fIsNym9laQXgcIcdT
 /8SjH2ARbcHfJer9Jmr/R5HozFECKUn3hASrXkxolfs5cn0jNnI7a2q0WebM8nibrC
 DOF+9xBEyhLzLZFh+sEyFSw0jQIHeWXCh8Wc70pVnisTa1AgvOge2ur0/JvUGiRJ/Y
 sRU8AlrmCbwMsR6EaVCOyLVoGyMQNUtpMCW2wydq0AmCpotq5VhP2S8jLyVekjHYcj
 b4yU1WAn0N6lnkkXs/EWX4IMMh7g4solpu52WxXISQrNbEGuusfOYDTuTM710848zS
 He4FTcNpfOAVA==
Date: Tue, 22 Dec 2026 10:42:35 +0100
To: Christoph Hellwig <hch@lst.de>
Message-ID: <aypFzs-LWBGn_Agl@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261221174645.47242-1-aalbersh@kernel.org>
 <20261221174645.47242-3-aalbersh@kernel.org>
 <20261222081958.GB12315@lst.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261222081958.GB12315@lst.de>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfwOM-0000000050z-3oOK
Subject: Re: [f2fs-dev] [PATCH v23 02/27] fs: strip FS_VERITY_FL from
 FS_IOC_SETFLAGS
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
 Eric Biggers <ebiggers@kernel.org>, Boris Burkov <boris@bur.io>,
 David Sterba <dsterba@suse.com>, fsdevel <linux-fsdevel@vger.kernel.org>,
 linux-ext4 <linux-ext4@vger.kernel.org>,
 linux-btrfs <linux-btrfs@vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-22 09:19:58, Christoph Hellwig wrote:
> On Mon, Dec 21, 2026 at 06:46:20PM +0100, Andrey Albershteyn wrote:
> > The common use of FS_IOC_GETFLAGS/SETFLAGS is get-modify-set loop.
> > Filesystems could return verity status with GETFLAGS, attempting to then
> > pass FS_VERITY_FL to SETFLAGS is not allowed.
> > 
> > The ext4 and f2fs already treat FS_VERITY_FL in the set path as no-op,
> > however, BTRFS returns -EOPNOTSUPP. So, the modification of other flags
> > doesn't work on BTRFS for fsverity inodes.
> > 
> > Make FS_VERITY_FL be silently ignored if it's attempted to be set on a
> > file that didn't have it before. This fixes get-modify-set loop for
> > BTRFS and anyone else, the ext4 and f2fs masking becomes no-op. The
> > file_get/setattr() path is fine here as this flag is cleared right
> > before fileattr_set_prepare(). The future fsverity support in XFS would
> > also need it.
> > 
> > Cc: Boris Burkov <boris@bur.io>
> > Cc: David Sterba <dsterba@suse.com>
> > Fixes: 146054090b08 ("btrfs: initial fsverity support")
> 
> What's the plan for this?  Should we get this and the constification
> to Linus ASAP through the VFS tree?
> 

I can send it separately

(and the xfs fix too)

-- 
- Andrey


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
