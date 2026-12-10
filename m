Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B5D2606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=k8jDSDJ+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=WgWJCuug;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Mb+24HjH;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hh0jCjY8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=k1cckfLhRuAsH/UW1rEgPonQ1F3m2tVCVTcre7+B8uI=; b=k8jDSDJ+bh00hsEzSANYIcLNCG
	4LMukgXo21xnz4lkBiWy5F9LlWeYKcqIPyASBqOTNmKnQcxMcgrgXmtnHv0v6TBO/ZHIKxCtwHdjC
	XSY4OJzU/tXvd3mu55x+t6Ewqc4Wt9L5Q/q+kYZkxiMebqjWY32whz0Tx1E7XHFTM0A0=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbZu3-0000000048o-1wPw;
	Thu, 10 Dec 2026 08:53:27 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <brauner@kernel.org>) id 1xbZta-0000000046S-1qIf;
 Thu, 10 Dec 2026 08:52:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=E91g7L+rsmqsM3abvkVzSoqMdc/G3guG6D8TJukretE=; b=WgWJCuug6AWctJ9nTFnv42/FWm
 wFQ8h8RYljABNaMfYBgFLxrYAtTn41Tx1R5wIGHI19wMbecBHpU89P3EgMx7mGj5mluRTQYG4aKUw
 OPU23wZmHkwXFdLmEHpAc8pF2PlQliFmG+QrJvkRIgit31QxZTBS02F7vMccm0PcOKG4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=E91g7L+rsmqsM3abvkVzSoqMdc/G3guG6D8TJukretE=; b=Mb+24HjHL9oyV7t2o8PXzBIrcy
 qh/RIEUEMW1j6sPuKUCWqG4gjfCmMNOY1AHzzgosqERcuZvfSJnemXS69pW2s5cUKkVyE0cHQWbP2
 SCiEcTWN/b/xyVxxnH94oUzpIIkQw2bqoTFA1X8m8ACGViMCqu6FRshJp/vltQWgQjEM=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbZtZ-0000000076u-3zsu; Thu, 10 Dec 2026 08:52:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EEE866233A;
 Thu, 10 Dec 2026 08:52:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19F8D1F00A06;
 Thu, 10 Dec 2026 08:52:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796892771;
 bh=E91g7L+rsmqsM3abvkVzSoqMdc/G3guG6D8TJukretE=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=hh0jCjY8dNPk7AfofON2VGj3qc+PlDvbf1SVG1wi+ZukEHueNkkmNma77ACZ2TatJ
 zb25GXWThT3fPkmu1mqh24f0lWz7Vhf11xgw+Gd6oo7L6latDbAvq7EHh57QrK+7dE
 0ojgf07VIie3GJvtVvOhIt2CR9pBPo2dsgWxCoxWRWlXxNSDB9sOzvDqfno+1sGg0L
 U/IXp9oeS5dV5+8JG3HjkPFXFY9o6OR7eDrDbXSh1iYbNaFlqA4A33yj2lGC7ktObE
 hW7kZQPqoToi8XypzdVUlVucvxGJbvPo8Rlt6EZ/H06K5MmRlVZY20nBKpDhi6Yq5e
 AJEk0Gp0vtb9A==
Date: Thu, 10 Dec 2026 09:52:27 +0100
To: Jan Kara <jack@suse.cz>, Konstantin Adzer <info@massivetech.ru>
Message-ID: <20261210-kehrt-robust-unsummen-cc9d9d47c3b2@brauner>
References: <cover.1796132090.git.info@massivetech.ru>
 <367d7105e3efbc364ff4feb2facd723ad5ab0cc3.1796132090.git.info@massivetech.ru>
 <lsd3en6lubxzyaflppzwrtbvauggsvtt4735hxkqle6dfvu23v@inmq34ff5a73>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <lsd3en6lubxzyaflppzwrtbvauggsvtt4735hxkqle6dfvu23v@inmq34ff5a73>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbZtZ-0000000076u-3zsu
Subject: Re: [f2fs-dev] [PATCH 3/3] fs: return ERR_PTR() from iget_locked()
 and friends
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Christian Brauner via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Christian Brauner <brauner@kernel.org>
Cc: Latchesar Ionkov <lucho@ionkov.net>, nvdimm@lists.linux.dev,
 Paulo Alcantara <pc@manguebit.org>, Zhang Yi <yi.zhang@huawei.com>,
 Anders Larsen <al@alarsen.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Baokun Li <libaokun@linux.alibaba.com>, Mike Marshall <hubcap@omnibond.com>,
 Andreas Gruenbacher <agruenba@redhat.com>, Tyler Hicks <code@tyhicks.com>,
 devel@lists.orangefs.org, Shyam Prasad N <sprasad@microsoft.com>,
 driver-core@lists.linux.dev, Jan Harkes <jaharkes@cs.cmu.edu>,
 linux-um@lists.infradead.org, fuse-devel@lists.linux.dev,
 Alexander Viro <viro@zeniv.linux.org.uk>,
 Ronnie Sahlberg <ronniesahlberg@gmail.com>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Eric Van Hensbergen <ericvh@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org,
 Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>,
 linux-fsdevel@vger.kernel.org, Trond Myklebust <trondmy@kernel.org>,
 Martin Brandenburg <martin@omnibond.com>, Jingbo Xu <jefflexu@163.com>,
 linux-cxl@vger.kernel.org, Hongbo Li <hongbohbli@tencent.com>,
 Chris Mason <mason@kernel.org>, Dan Williams <djbw@kernel.org>,
 linux-cifs@vger.kernel.org, linux-nilfs@vger.kernel.org,
 codalist@coda.cs.cmu.edu, Xiubo Li <xiubo.li@clyso.com>,
 Namjae Jeon <linkinjeon@kernel.org>, ecryptfs@vger.kernel.org,
 Yangtao Li <frank.li@vivo.com>, Tejun Heo <tj@kernel.org>,
 Jaegeuk Kim <jaegeuk@kernel.org>, Theodore Ts'o <tytso@mit.edu>,
 Nicolas Pitre <nico@fluxnic.net>, Miklos Szeredi <miklos@szeredi.hu>,
 linux-f2fs-devel@lists.sourceforge.net, gfs2@lists.linux.dev,
 Anna Schumaker <anna@kernel.org>,
 "Ritesh Harjani \(IBM\)" <ritesh.list@gmail.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Alex Markuze <amarkuze@redhat.com>, Dave Kleikamp <shaggy@kernel.org>,
 ocfs2-devel@lists.linux.dev, Hyunchul Lee <hyc.lee@gmail.com>,
 linux-mtd@lists.infradead.org, Ojaswin Mujoo <ojaswin@linux.ibm.com>,
 cgroups@vger.kernel.org, Marc Dionne <marc.dionne@auristor.com>,
 Chunhai Guo <guochunhai@vivo.com>, linux-afs@lists.infradead.org,
 Naohiro Aota <naohiro.aota@wdc.com>, Dave Jiang <dave.jiang@intel.com>,
 Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org, coda@cs.cmu.edu,
 Viacheslav Dubeyko <slava@dubeyko.com>, Ilya Dryomov <idryomov@gmail.com>,
 linux-ext4@vger.kernel.org, Amir Goldstein <amir73il@gmail.com>,
 Damien Le Moal <dlemoal@kernel.org>, ceph-devel@vger.kernel.org,
 Gao Xiang <xiang@kernel.org>,
 Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
 linux-nfs@vger.kernel.org, samba-technical@lists.samba.org,
 ntfs3@lists.linux.dev, linux-erofs@lists.ozlabs.org,
 jfs-discussion@lists.sourceforge.net, ntfs@lists.linux.dev,
 Dominique Martinet <asmadeus@codewreck.org>,
 Christian Schoenebeck <linux_oss@crudebyte.com>,
 David Howells <dhowells@redhat.com>, Joseph Qi <joseph.qi@linux.alibaba.com>,
 Andreas Dilger <adilger.kernel@dilger.ca>,
 Mikulas Patocka <mikulas@artax.karlin.mff.cuni.cz>,
 Anton Ivanov <anton.ivanov@cambridgegreys.com>, Yue Hu <zbestahu@gmail.com>,
 Vishal Verma <vishal.l.verma@intel.com>, Mark Fasheh <mark@fasheh.com>,
 Salah Triki <salah.triki@gmail.com>, Tom Talpey <tom@talpey.com>,
 Richard Weinberger <richard@nod.at>, Bharath SM <bharathsm@microsoft.com>,
 David Sterba <dsterba@suse.com>, Ryusuke Konishi <konishi.ryusuke@gmail.com>,
 Heming Zhao <heming.zhao@suse.com>, Luis de Bethencourt <luisbg@kernel.org>,
 v9fs@lists.linux.dev, linux-unionfs@vger.kernel.org,
 Jori Koolstra <jkoolstra@xs4all.nl>, Johannes Weiner <hannes@cmpxchg.org>,
 Phillip Lougher <phillip@squashfs.org.uk>,
 Johannes Berg <johannes@sipsolutions.net>, Johannes Thumshirn <jth@kernel.org>,
 David Woodhouse <dwmw2@infradead.org>, linux-btrfs@vger.kernel.org,
 Joel Becker <jlbec@evilplan.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 12:29:04PM +0100, Jan Kara wrote:
> Thanks for the patch! How did you generate it? I'm just slightly worried
> that merging this is error prone - if this patch races with anybody adding
> new user of these converted functions, we'll get mostly silent breakage.
> More robust would be to add a newly named function like iget5_locked_err()
> and iget_locked_err(), convert everybody and remove old functions, and then
> in the next release rename iget5_locked_err() and iget_locked_err() back.
> But I'm not sure if it's really worth the hassle - we don't get that many
> new iget users. I guess up to Christian how he feels about merging this.

That is an insane Cc/To list...

Whenever feasible we won't do incremental conversions anymore. Part is
LLMs now and the other part is that the actual conversion never happens
and we sit around with gazillion helpers. Let's just convert everyone in
one go. We don't get many new iget users. A new caller that still checks
for NULL is easy enough to catch in -next. I'd rather not carry *_err()
variants and then have the pinky-promise to fix it later.


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
