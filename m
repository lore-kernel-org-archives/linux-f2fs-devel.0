Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 574C5606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Tue,  8 Dec 2026 09:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=L/vNGjZv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=S6dEiu6W;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=GN1a6gbz;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nhugzk9b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oKnVRAEL0m8+fEhgOpXYIE14adGZ8eLyQ/nz6p8p0Cw=; b=L/vNGjZvafHuEzMy+D0CiJ4Mob
	4vJV2lXWzOoIa0Cv2tsVOdPueLkJHg4/s/K7NAw1qBrKugLAHuDl7o0CzUhaFOBu+z6bfjacuQPx8
	ljIl7BFHXz3AWvHBVFIl8rBxP+rT8FbW7ukGc6xWjiSpTSNz5jTi40/CHcns2Pl+iFQU=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xarC2-000000004x6-3Dzy;
	Tue, 08 Dec 2026 09:09:02 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xarC1-000000004wt-2E2d
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 09:09:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mX6FBL5yPVoICV9/L+npcVkYskMxoS8FsmEaGqqLZ6I=; b=S6dEiu6W6vcm+jj+zT3/BBmzhW
 acmsoN2xzMPoi1ArJj0QmILHV0of3q0hMQnnOkcvZZuf+5OvaPiAy5NoIiZQgqy+Chc7ZS7aELr/A
 N96JJ7cuu+3wirDYa5gGm0G/C1JswEwmG8ii23iJHSBA2yA6C651lAnHmiPYxaaQ7jvQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mX6FBL5yPVoICV9/L+npcVkYskMxoS8FsmEaGqqLZ6I=; b=GN1a6gbznODMQr1Gvh0jaJwVEH
 e0PtBrvSvdovKIhzCZXWleoQ5zZ9u8+EeQlajPUdZSY1ZVpGuODnWmsrjznUiJOlAfx4wxloqOg/5
 UnTrdDD77l+QceTxgVuydU1RYtoTIMch5whJ+q2TlxtZrHqhbkNEBPZMB/+m/mE2TX+g=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xarC0-000000001j2-0ie2
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 09:09:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C22DA41647;
 Tue,  8 Dec 2026 09:08:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2236B1F0092B;
 Tue,  8 Dec 2026 09:08:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796720934;
 bh=mX6FBL5yPVoICV9/L+npcVkYskMxoS8FsmEaGqqLZ6I=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=Nhugzk9bh8ICWnLBsRzRuNxCNuYbqZjm30O6xtGJmtvFMWB4LZviHWbfcH8GpXqzO
 /1q86lEenwF5AgrqcGMLcawZJchV1iKn55h/PlbJFIc1kb1lGzoYEaBvllKByG6+C6
 ikfF3hJejpWL+2zzUc9QBGEGWZ3Ehj2ghuseewQraNBB+WbpgEGTlV69pLIyzWTTQD
 Rw5LQCw+oStwFjMx/ShBhC6WkGcxjvvApRGpoMmsoQKJeNuRf95o1L6ssV9MTu3R8J
 PYMyN+DqZaXfIMwSu7weOZ+bnKyfIdDHNPrCmzUHRJIkoD+b4EvJtrc/lFH0sbaknD
 fAt2VEFFN0GoA==
Date: Tue, 8 Dec 2026 10:08:49 +0100
To: Christoph Hellwig <hch@lst.de>
Message-ID: <axfFY9_ahsiRNOk9@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-9-aalbersh@kernel.org>
 <sashiko-outbox-254906@kernel.org> <20261208072215.GC29145@lst.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261208072215.GC29145@lst.de>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xarC0-000000001j2-0ie2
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-08 08:22:15, Christoph Hellwig wrote:
> On Mon, Dec 07, 2026 at 07:38:16PM +0000, sashiko-bot@kernel.org wrote:
> > > -	inode->i_flags &= ~(S_IMMUTABLE | S_APPEND | S_SYNC | S_NOATIME);
> > > +	inode->i_flags &=
> > > +		~(S_IMMUTABLE | S_APPEND | S_SYNC | S_NOATIME | S_VERITY);
> > >  	inode->i_flags |= flags;
> > >  }
> > 
> > [Severity: High]
> > Can clearing S_VERITY in inode->i_flags before re-setting it open a window
> > where concurrent readers observe IS_VERITY(inode) as false on a live verity
> > inode?
> > 
> > An unprivileged file owner can invoke FS_IOC_SETFLAGS on a verity-enabled
> > file, reaching xfs_diflags_to_iflags(ip, false) while open() checks
> > IS_VERITY(inode) without holding the inode lock:
> 
> Yeah.  This is a more of a pre-existing issue as I would not vouch for
> no unlocked checks for the other flags, but using a local variable
> instead of the read-modify on the live inode does sound like a sensible
> prep patch here.
> 
> > Updating inode->i_flags via inode_set_flags() and leaving S_VERITY out of the
> > clear mask (like S_DAX) would prevent the transient clear and preserve the
> > required ordering.
> 
> Or using the helpers, although I find the semantics a bit confusing.
> 

I don't think only local var is going to help here, we either still
want to initialize it with inode flags or use inode_set_flags() with
right mask.

So, I think this needs local var + inode_set_flags() + helper
to strip S_VERITY.

-- 
- Andrey


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
