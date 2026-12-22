Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5A3F606A33A
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hA2tPbWd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=l2+CHQEt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fTUG2ZDo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:In-Reply-To:MIME-Version:References:Message-ID:To:From:Date:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=xAwzWUiwuJfeVW/R+HG07ONKe61NorG4zaId4pC1GQM=; b=hA2tPbWdPA0/1OlRqgMzLcLhtd
	Pl4ON51WzPdW+J+8bSBQt98rFvwC2VvHDOE4rji4XDusj5SBhxIrUHKFDiDoIJLeygyUhiHAobXId
	7rNeogX7Ji4ge2owDEHACtHmraf9DKbgfwqNJIVoepkjRwbkEJLsUI+d1dzoyAjhPj/U=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfv6P-000000004Vm-1GHg;
	Tue, 22 Dec 2026 08:20:09 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <hch@lst.de>) id 1xfv6O-000000004Vf-07LV
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 08:20:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kVaEZfaGp+JZAjC0ygkA9ri+fjyl6L6pqz5C5UdVtFs=; b=l2+CHQEtjkUPouXsTpd2WTVn1u
 zOhzXHXGsEJmCmtG17yV1ePZ3V8oX9oSZfpbGwBUkMhHlGy4ENuIWFy02Rm/QXUDN3tVXR8/HT/7p
 lMt7YF0tBZczhr4ESp0X93a2jARq9jJI8DO4sIXBwAlD37AlnrXxrOGkRF8BGahXlUxo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kVaEZfaGp+JZAjC0ygkA9ri+fjyl6L6pqz5C5UdVtFs=; b=fTUG2ZDoq0Z8uGYdhc6Dh25t/g
 tPQBq6xC9AqXbHeD4kzKydOUnCTB4GEhz74qgk8YJAQTyD48ZSeT4Vd0J68jOd3R4O+lEECDXao0E
 bmhQilS1A+YyocdLAq023k05G7o9pP6ApmFZeYo6TlnwQYx8cnI+qFZqm9aMAhNmuE8I=;
Received: from verein.lst.de ([213.95.11.211])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfv6M-000000001dI-1LPc
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 08:20:07 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
 id C849368D4E; Tue, 22 Dec 2026 09:19:58 +0100 (CET)
Date: Tue, 22 Dec 2026 09:19:58 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Message-ID: <20261222081958.GB12315@lst.de>
References: <20261221174645.47242-1-aalbersh@kernel.org>
 <20261221174645.47242-3-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261221174645.47242-3-aalbersh@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xfv6M-000000001dI-1LPc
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
Cc: fsverity <fsverity@lists.linux.dev>, linux-xfs <linux-xfs@vger.kernel.org>,
 Christian Brauner <brauner@kernel.org>, Carlos Maiolino <cem@kernel.org>,
 david@fromorbit.com, linux-f2fs <linux-f2fs-devel@lists.sourceforge.net>,
 Eric Biggers <ebiggers@kernel.org>, Boris Burkov <boris@bur.io>,
 David Sterba <dsterba@suse.com>, fsdevel <linux-fsdevel@vger.kernel.org>,
 linux-ext4 <linux-ext4@vger.kernel.org>, Christoph Hellwig <hch@lst.de>,
 linux-btrfs <linux-btrfs@vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-6.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 06:46:20PM +0100, Andrey Albershteyn wrote:
> The common use of FS_IOC_GETFLAGS/SETFLAGS is get-modify-set loop.
> Filesystems could return verity status with GETFLAGS, attempting to then
> pass FS_VERITY_FL to SETFLAGS is not allowed.
> 
> The ext4 and f2fs already treat FS_VERITY_FL in the set path as no-op,
> however, BTRFS returns -EOPNOTSUPP. So, the modification of other flags
> doesn't work on BTRFS for fsverity inodes.
> 
> Make FS_VERITY_FL be silently ignored if it's attempted to be set on a
> file that didn't have it before. This fixes get-modify-set loop for
> BTRFS and anyone else, the ext4 and f2fs masking becomes no-op. The
> file_get/setattr() path is fine here as this flag is cleared right
> before fileattr_set_prepare(). The future fsverity support in XFS would
> also need it.
> 
> Cc: Boris Burkov <boris@bur.io>
> Cc: David Sterba <dsterba@suse.com>
> Fixes: 146054090b08 ("btrfs: initial fsverity support")

What's the plan for this?  Should we get this and the constification
to Linus ASAP through the VFS tree?


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
