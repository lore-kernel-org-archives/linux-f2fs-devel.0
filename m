Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D188606A322
	for <linux-f2fs-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:01:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bcA6NnNN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Q8i/qJa1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=hpzpHD/e;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RYQ5J1DU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7GxA/NS1ObmDeHo7HgNb3U0rI7fAc8deQpOKKspGtOw=; b=bcA6NnNNu4zA0UaGcYsdOrsICj
	0rIvIhk7lm9lJ24q8jDBHl5JGvSHAOJR76YHmt/aORMCTYhGWNzSm2JNIKZQbwDnAL/WsTU0Lb/Ej
	q7gI9jJ7uyDMBXufDJ5dGcR7NZqA1vlTZ6BgpoxOX6uat8okuVvNPhP1Rb5VB4hoASzc=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZ3cu-000000008AT-1QBt;
	Thu, 03 Dec 2026 10:01:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xZ3ct-000000008AK-2mTA
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 10:01:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=3K/x1O/Z4YTvk/POjoqNiV/OW+mmfpaz2r5b4rd7HY0=; b=Q8i/qJa1JL3VIxwuYzVaAzCg/p
 xkq6hb4AVayMp6RbMqLnDBdRxC7s4mlxEj6BnyNAEE/rWF80bhYsPjA+4TPUdCCHveib3WMUYHS1d
 Ij0Tr8tYo2gsAf2G60VZ6AWsqSCVIoGDpLn3cFNy8/tE9kSI5UryAkegVgtSwiKN8rRs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=3K/x1O/Z4YTvk/POjoqNiV/OW+mmfpaz2r5b4rd7HY0=; b=hpzpHD/eSrS/zEk1H9SG3Sz5Wm
 D5pgCBmkxRoQJU96Z1senRIdH+V9ACoxaGyj497x0Fw0FDleMSkxtcnRla0ewqWRa3gsN0c97kSsd
 WkyI0/11d7BbzSl6AC5Wqr0D/1fnYbicVbkNCzT2ly86FKbV7xNuClYjVlyCG7/P31hw=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZ3cs-000000002vD-1fEl
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 10:01:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 18EE645443;
 Thu,  3 Dec 2026 10:01:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52EDE1F000C1;
 Thu,  3 Dec 2026 10:01:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796292073;
 bh=3K/x1O/Z4YTvk/POjoqNiV/OW+mmfpaz2r5b4rd7HY0=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=RYQ5J1DUaclp6aN+3mr7ddBcR9e2ktrnE0ZbCg8kMICLl5cOnjDZjznljT5UgEphr
 sAXlCSFIzv6O4c0StBLM7/GbbDgdZlFsL1jk20hp3MggGn/XStQHgE7Xg4++MjuZ0n
 ACvHxiVRGG0Jna/YtTI3Gch0trHtknOwUmb7ndETQnlTbQ04S2+z6Q4zetZvFX+Aq4
 9aaJo0RW94klMBF3d5qWSJkHLGK0gmEfd4/kHG8BShmkxuN+qyPiIrFiXuWEBD41qy
 QYPyx6OChXbcBRPff5WwNjKa/22W1XXyJB+Zb702grGjHRX1FlmRxTMH9jknYNQhEn
 R4o8+y8eZ7zbg==
Date: Thu, 3 Dec 2026 11:01:08 +0100
To: sashiko-reviews@lists.linux.dev
Message-ID: <axE4jOJwUJY5qJfA@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261202165653.767961-1-aalbersh@kernel.org>
 <20261202165653.767961-24-aalbersh@kernel.org>
 <sashiko-outbox-246316@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-246316@kernel.org>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZ3cs-000000002vD-1fEl
Subject: Re: [f2fs-dev] [PATCH v20 23/23] xfs: enable ro-compat fs-verity
 flag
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
 tytso@mit.edu, "Darrick J. Wong" <djwong@kernel.org>,
 Carlos Maiolino <cem@kernel.org>, david@fromorbit.com, dsterba@suse.cz,
 Andrey Albershteyn via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>, Eric Biggers <ebiggers@kernel.org>,
 linux-ext4 <linux-ext4@vger.kernel.org>, Christoph Hellwig <hch@lst.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-02 17:17:35, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] xfs: XFS_SB_FEAT_RO_COMPAT_VERITY enabled when CONFIG_FS_VERITY
>   is unset
> - [Medium] xfs: missing XFS_SICK_INO_FSVERITY clearing in xchk_inode()
>   and repair
> --
> 
> commit 5ecf493df61beb05b9242fc3c51aecbbc49d52d6
> Author: Andrey Albershteyn <aalbersh@kernel.org>
> 
> xfs: enable ro-compat fs-verity flag
> 
> This commit adds XFS_SB_FEAT_RO_COMPAT_VERITY to XFS_SB_FEAT_RO_COMPAT_ALL
> so that filesystems with the fs-verity ro-compat feature flag can be
> mounted read-write.
> 
> > diff --git a/fs/xfs/libxfs/xfs_format.h b/fs/xfs/libxfs/xfs_format.h
> > index 2cb375bdbd76b..16d6e8931df06 100644
> > --- a/fs/xfs/libxfs/xfs_format.h
> > +++ b/fs/xfs/libxfs/xfs_format.h
> > @@ -378,8 +378,9 @@ xfs_sb_has_compat_feature(
> >  #define XFS_SB_FEAT_RO_COMPAT_ALL \
> >  		(XFS_SB_FEAT_RO_COMPAT_FINOBT | \
> >  		 XFS_SB_FEAT_RO_COMPAT_RMAPBT | \
> > -		 XFS_SB_FEAT_RO_COMPAT_REFLINK| \
> > -		 XFS_SB_FEAT_RO_COMPAT_INOBTCNT)
> > +		 XFS_SB_FEAT_RO_COMPAT_REFLINK | \
> > +		 XFS_SB_FEAT_RO_COMPAT_INOBTCNT | \
> > +		 XFS_SB_FEAT_RO_COMPAT_VERITY)
> >  #define XFS_SB_FEAT_RO_COMPAT_UNKNOWN	~XFS_SB_FEAT_RO_COMPAT_ALL
> >  static inline bool
> >  xfs_sb_has_ro_compat_feature(
> 
> [Severity: High]
> As reported by Christoph Hellwig on v18 [1], should
> XFS_SB_FEAT_RO_COMPAT_VERITY be excluded from XFS_SB_FEAT_RO_COMPAT_ALL when
> CONFIG_FS_VERITY is disabled?
> 
> Allowing read-write mounts on a !CONFIG_FS_VERITY kernel lets online scrub
> and repair run with fsverity_active() stubbed out to false, and
> xrep_dinode_flags() skips clearing XFS_DIFLAG2_VERITY on realtime or zoned
> inodes because of its IS_ENABLED(CONFIG_FS_VERITY) guard:
> 
> fs/xfs/scrub/inode_repair.c:xrep_dinode_flags() {
> 	...
> 	if (IS_ENABLED(CONFIG_FS_VERITY) &&
> 	    (flags & XFS_DIFLAG_REALTIME) && (flags2 & XFS_DIFLAG2_VERITY) &&
> 	    (xfs_has_zoned(mp) || mp->m_sb.sb_rextsize > 1)) {
> 		flags2 &= ~XFS_DIFLAG2_VERITY;
> 		if (xfs_has_verity(mp) && S_ISREG(mode))
> 			ri->zap_verity = true;
> 	}
> 	...
> }
> 
> Because xfs_dinode_verify() rejects that flag combination whenever
> xfs_has_verity(mp) is true, xrep_dinode_core() logs and commits an inode
> buffer that trips the write verifier and shuts down the filesystem.

Right, I wanted to still leave it mountable RW as these fsverity
inodes will not be possible to open, but sashiko correct here that
it will not work with xfs_repair.

I will make it RO without CONFIG_FS_VERITY.

-- 
- Andrey


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
