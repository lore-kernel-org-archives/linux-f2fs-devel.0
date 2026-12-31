Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99045606A683
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 31 Dec 2026 01:28:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HxDc4vSl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ZjSPW/si;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=iwAM8Ybu;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z1sDUY9u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=knRDkDZmv5iWaz3zkGTCOEwdUm12TuH9tZ3GrCASGgs=; b=HxDc4vSlYtwa6uocoDDQnKanTD
	orrB5JF10DxkggDH10RF+4O+hBzbdZaDhaawUdMpZbfBwUD0yQ9Tz+kBkPa74Lk3j5iqaXaxfV6RK
	vg7MDgYo0K2M3+VYVpYcPXIRCHyEDVImiSRsFmgH7Nz5HPvGBWmscAIiKKHqHHhG6syQ=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xj4yF-000000007zv-2FCW;
	Thu, 31 Dec 2026 01:28:47 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <jaegeuk@kernel.org>) id 1xj4yE-000000007zo-0t4S
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 01:28:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=unEtmhqph54Od3me3fOBmiDFFZ9qajY94vVrOiOOiho=; b=ZjSPW/siCA5kTaeibD6BPeVyxR
 rG+7cekJwEZ2TeOa4j1uzrr4W4h/v7gcSRYIs6/Y978scfkgI3QkdHjCI6rTJ90UmK2dbQpE/5tS7
 Kd5CpqbQpEZv0ydFmIb8o+tGsjiAjUj/z7XpB9OprVGSgTx7wpzJccF2zNQuHYv6F6qM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=unEtmhqph54Od3me3fOBmiDFFZ9qajY94vVrOiOOiho=; b=iwAM8YbuvM9MZ+ZdWlP5ge/YII
 yXYzMNK9mUTuGBHH6XT/PBpkNZlK21mjSDSP8+uMLaA2J2t55NsrErsVwImMiSJYtYgO5WDzGkxVl
 GqSP27V405Njnw5JyTLEYsTDWQV+VYXj636Ep+b395yy7zd6h+DZEoaiaK3VaDtSHG4A=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xj4yD-000000000o5-2qed
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 01:28:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0DA8E43455
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 31 Dec 2026 01:28:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBF681F000DA;
 Thu, 31 Dec 2026 01:28:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798680519;
 bh=unEtmhqph54Od3me3fOBmiDFFZ9qajY94vVrOiOOiho=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=Z1sDUY9uL5ML5dwjVJ0OJxaF7/CESjMJpvjV8Azw/SX0SfKeGERps4+BIrJ3JrKBv
 3kUijl4f9lcufhvvV7XicYeLCxwEEeZCfpRiDQ9o6GYfjEg9aEBOFsfPIBEnddE1N8
 03mrHPJ+y9dLMGdD5pH7rtDD38n/nLVjvGDUFrI05mtC6hhNo8sOOQcHtmNPckskKN
 xiYoC47nH5gaawZDafU0PxEXv3XMF+kgVm6QSbzF4MGAxewdEqt/hI6rmSTp8QqNQL
 NzGycK02VM2zgHSISd9Hr2L1hE2tt5C6/7gwcoc87CcCaqsd/iFYVkqTseE4C9bVsB
 07NeHDp/qv1Mg==
Date: Thu, 31 Dec 2026 01:28:39 +0000
To: Eric Biggers <ebiggers@kernel.org>
Message-ID: <20261231011657.2f6020747e57@kernel.org>
References: <20261230192004.2433114-1-jaegeuk@kernel.org>
 <20261230203103.GA2538@quark>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261230203103.GA2538@quark>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xj4yD-000000000o5-2qed
Subject: Re: [f2fs-dev] [PATCH] f2fs: unify bio crypt context setup and
 merge checks
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Jaegeuk Kim via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Jaegeuk Kim <jaegeuk@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/30, Eric Biggers wrote:
> ...
> > +	/*
> > +	 * The f2fs garbage collector sets ->encrypted_page when it wants to
> > +	 * read/write raw data without encryption.
> > +	 */
> > +	if (!fio || (!fio->encrypted_page && !fio->is_cache))
> > +		fscrypt_set_bio_crypt_ctx(bio, inode,
> > +				(loff_t)first_idx << inode->i_blkbits,
> > +				gfp_mask);
> > +}
>
> The comments in both f2fs_set_bio_crypt_ctx() and
> f2fs_crypt_mergeable_bio() should be updated to mention ->is_cache too.

Done.

>
> As a separate cleanup, ->encrypted_page appears to be dead code since
> commit 7a1cf2a76b710 ("f2fs: cache: use meta cache").

Yeah, I ended up this patch when applying that work.

https://lore.kernel.org/linux-f2fs-devel/20261120-f2fs-fio-folio-v1-1-c21f94f82279%40columbia.edu/

> ...
> > +	    !f2fs_crypt_mergeable_bio(io->bio, fio_inode(fio),
> > +			fio->is_cache ? 0 : F2FS_FIO_LBLK(fio), fio))
> > +		return false;
> > +	return true;
> >  }
>
> Returning true from io_is_mergeable() when !io->bio is confusing, since
> there is no bio to merge into.
>
> Better to keep 'if (io->bio && !io_is_mergeable(...))' in the two
> callers, while still dropping the redundant 'struct bio *bio' parameter.
>

Done.

> >  			if (f2fs_crypt_mergeable_bio(*bio,
> > -					fio_folio->mapping->host,
> > +					folio_inode(fio_folio),
> >  					fio_lblk, fio) &&
>
> This is an unrelated change and the only folio_inode() call in fs/f2fs/,
> whereas the rest of the file uses fio_inode(fio).  Perhaps use
> fio_inode(fio) consistently.

Done.


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
