Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B5C606A683
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 30 Dec 2026 20:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YwMc/HC2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DPP0DHV3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CMX4Nw2w;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bKnSuTNJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XdAuNJz11X/PcrJ8oVfGwVpaWBJlB/z74hGvbituFsc=; b=YwMc/HC21uDO1pSb3iQSABx4fK
	ATFgKv1yg3AxeLidDNEht07xPZYGYjD+FgaTM4TQosAoM+hzw4AVr/Z3RtquPL06fV/XL8k+ds1Xw
	uY73IWlViq4pbU6WpWhZKaTP4Nptaw38iQvGpwDpvfxSsVRPW/PvplvK1ICCAWMqx6r8=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xj0W4-000000001vR-0IZN;
	Wed, 30 Dec 2026 20:43:24 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ebiggers@kernel.org>) id 1xj0W0-000000001vI-0vzo
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 20:43:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zV6LwmCqK3VuRppmQR1NFFMSaz7ho4M5BDRa5qDKK58=; b=DPP0DHV3XEeBftcNd+q4qiFEVd
 VEn7TCdrOV41p7DY/gcvq+2KTpVF+wH60jgDeIUPmDGGbrIT/0OUtAycbHrUPTeL1SgkBesxoDqPz
 Sn6SLZ3icHMUeMiJASTwGeaKX6LhbWRLLW4i+v5R5YEmqWzquZIJhm+HH34uAyjeBlDY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zV6LwmCqK3VuRppmQR1NFFMSaz7ho4M5BDRa5qDKK58=; b=CMX4Nw2w+8EJY/XT4q7Eag8Hav
 UHlvvRP7BRZL4FQkBpUNRq+zcdmeI7a4SjADXm8n+K1BDmNli/4wXzug4PCERzAyG67IeANpGe9Jg
 +zv9K+3JrY1QUyvYhVj68j2qo5KUwVL0w4sJqgEbsg7V76JwVqlgDD0hFLUEBZf2CFZQ=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xj0Vz-000000001uo-3S22
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 20:43:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6FD4443805;
 Wed, 30 Dec 2026 20:43:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E60621F000DA;
 Wed, 30 Dec 2026 20:43:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798663394;
 bh=zV6LwmCqK3VuRppmQR1NFFMSaz7ho4M5BDRa5qDKK58=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=bKnSuTNJQA4s00kdf4uP3TPIWnXnaj+4OnVtMe70FBxzJve7wl5FjZLTGjQ3JTTj9
 ng4+8C6GGECyQSRo3hehvD/7di96FE56J4fNiOKmgVamCVfuaCZUQ8FBa7VwIc2VF9
 id5Zh2YdFdzKkPCeYEJXGRjmc0l5QtqNqGVGsxpmH5NO8cZS0CoV7sn2svxb6V+v8h
 HILIc9d2F1w0jJBg5Rb4KVwXcL3pKJkJA9mXqTxSBAO/LQZcBDkuWLqBOTSVINPfg8
 Uet+k7JSTm0isdoVwNM6bu+ujJGWnWNPwbiuS790/lYUZ7UltDnfMXroSR4xNHay2W
 KNSY8EIglg++g==
Date: Wed, 30 Dec 2026 12:43:12 -0800
To: Chao Yu <chao@kernel.org>
Message-ID: <20261230204312.GB2538@quark>
References: <20261230084051.3372853-3-chao@kernel.org>
 <20261230084051.3372853-4-chao@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261230084051.3372853-4-chao@kernel.org>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xj0Vz-000000001uo-3S22
Subject: Re: [f2fs-dev] [PATCH v2 2/2] fscrypt: don't report errors as
 policy violation in permitted context check
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Eric Biggers via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 Xiubo Li <xiubo.li@clyso.com>, linux-fscrypt@vger.kernel.org,
 linux-mtd@lists.infradead.org, Jaegeuk Kim <jaegeuk@kernel.org>,
 ceph-devel@vger.kernel.org, linux-ext4@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 08:40:53AM +0000, Chao Yu wrote:
> From: Chao Yu <chao@kernel.org>

These two patches have no base-commit, and they don't apply to mainline
or linux-next.  There's also no cover letter.  So while I'd like to
apply these to fscrypt/for-current once they're ready, I can't really do
anything with them yet.

- Eric


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
