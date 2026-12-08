Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B190C606A33B
	for <linux-f2fs-devel@archiver.kernel.org>; Tue,  8 Dec 2026 07:25:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jJM16G9M;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GWHaeSv+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=cyMyTv4W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:In-Reply-To:MIME-Version:References:Message-ID:To:From:Date:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=erVW9JpLSbE8Pzlw+6jhzUKsimq9ehhOR2vu/Ab46x4=; b=jJM16G9MCptxqK2ICNTzn1zky4
	1bBMjSMUphl+EvhSPilrvK6CUqMRwIeik43evyvu7ZVUApt+WjM4MJc+Cze4nwZGBVz/H3lT+8+3C
	Un0MQ7hSjqpEEd45/5yJcEArJ9NmXdLgbrI52VtGswf3wgG4f9H5B7xFGfUcLEOOR6eE=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xapZh-000000008Ag-0286;
	Tue, 08 Dec 2026 07:25:21 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <hch@lst.de>) id 1xapZg-000000008Aa-0PPI
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 07:25:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/hmCMWWQ3UJDJs2XB6aF6jOItFxPSlYqKN1C/KgDQFI=; b=GWHaeSv+oIsCnuPmidv9W8/I7+
 kV9fIy2bOdw4tFhsj5eUZu3wa/OKz55hg29zaSpd9CSO0A29tZlbr+w9xK7jY05cKj0TSiUYI+KLS
 33vJyRHOSFIUHkWeiNEcRDkCGVemGaZWHR42dt9um8uBOkNhr+4BvRhhE//M7U2i8wro=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/hmCMWWQ3UJDJs2XB6aF6jOItFxPSlYqKN1C/KgDQFI=; b=cyMyTv4WGrX0euqBIFTkOqyQe2
 6Fr3uhW7bN5O/jnfpXxpXfOG/91bCHVlYGE6l3ReFg5EscDjmdhs7NmqmnpAfOHvGqNXipey/6ItG
 T/qDW0CJFkw3ye/GhmNUD+Z4mzbUdK7YA64tOUyN6MnaVj/gXeDw3J3UUG1THKRF5r4c=;
Received: from verein.lst.de ([213.95.11.211])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xapZe-000000005FN-32ux
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 07:25:20 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
 id D0F4A68CFE; Tue,  8 Dec 2026 08:25:08 +0100 (CET)
Date: Tue, 8 Dec 2026 08:25:08 +0100
From: Christoph Hellwig <hch@lst.de>
To: sashiko-reviews@lists.linux.dev
Message-ID: <20261208072508.GD29145@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-11-aalbersh@kernel.org>
 <sashiko-outbox-254991@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-254991@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xapZe-000000005FN-32ux
Subject: Re: [f2fs-dev] [PATCH v21 10/23] xfs: disable direct read path for
 fs-verity files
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

On Mon, Dec 07, 2026 at 08:16:41PM +0000, sashiko-bot@kernel.org wrote:
> 
> [Severity: Medium]
> Should this check fsverity_is_building() as well as fsverity_active() (both
> here and in xfs_file_read_iter())?

I guess yes.

> [Severity: Low]
> Could this guard fsverity_active(inode) with (iocb->ki_flags & IOCB_DIRECT)?
> 
> When CONFIG_FS_VERITY is enabled, fsverity_active() executes a full
> smp_mb() whenever S_VERITY is set, so checking it unconditionally adds an
> unnecessary memory barrier to every buffered read of an fs-verity file.

I don't really see the point in avoiding a memory barrier for reads
of fsverity protected files..



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
