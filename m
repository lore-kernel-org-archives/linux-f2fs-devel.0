Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE7BA606A33A
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 26 Dec 2026 03:16:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Rp7XNK4b;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CrL4HeEA;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bNEmqG61;
	dkim=neutral header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=iNkkcVCC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=2fr8XHPf6Xgdqw/k0HFWrF68ULHobdTm58kStdZ0k58=; b=Rp7XNK4bqa1uKjYZbDMwPV0Eqt
	IMvnTKC+w3EcHCZU0PnKUkpFiE33HsI1xiQBds+kjSMFtJGOHeGZSSPAfuEyagu5mIUNrc4du7UiL
	pXtx5++Flb6SydocE/MczLL3igrfbHKwna11YHv+4IJ18p4QqS5iVkBAmrknaJsUeK+I=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xhIGE-000000006bc-1DcI;
	Sat, 26 Dec 2026 03:15:58 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <laveeshb@laveeshbansal.com>)
 id 1xhIGD-000000006bV-08hw
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 03:15:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AsDAMuQVNw0k7cW2iv1HyukTd/UbMKUmeaKJElj4vrY=; b=CrL4HeEAK0HrkRxeazYEDNcuMM
 gspN2I2r0m1PXjYMRa99JvMdqyfCMm8Is9oSFWnR1NWh+h/hU81GIDq1YxVDSlKzEw3Xy4wC98Sz9
 s1HhlO/hE5eNgILAbC91dH+vziCYYIsmyvIuFuNcjzCgFuRxAPnZBz+OKn3E427Y3N60=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AsDAMuQVNw0k7cW2iv1HyukTd/UbMKUmeaKJElj4vrY=; b=bNEmqG61YYEX8ngZxn1Azubnqb
 nWt5m+03Ez6lG4sGNIop6tDKxk42hMEAWMLmmZaqW4ameCoLIh8u3qyBNvKPhAHxZ6XKvtFFUr0Eh
 Vka7WahFqunYgD45c2dDBceHEez2VFo6YHH2LY/nD7sCo55Tfwf87li0tYKanV4TxhRI=;
Received: from sender6-op-o15.zoho.com ([165.173.180.15])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xhIGC-000000000pm-2czT
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 03:15:56 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1798254942; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=WiZwi+XAK+FYqaJNtqWKPI9vpAS++ow5H9moWASvYGedVXRV/hmiLfN1mz2zgW03s9vm2cRyHS6AF+He25X+QMphh6xJyEATAP9nCT2XMObnkcz2hvQ6HH3dnwfhlJxGFno28EQzvwKdqaHpfWprxbMonKRo5L4P26+0f1qOLqA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1798254942;
 h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=AsDAMuQVNw0k7cW2iv1HyukTd/UbMKUmeaKJElj4vrY=; 
 b=AA2VhzNx76M4mw28w3BJSnCJCazXXLYFdLpS1wFl2WX+54w2CDc5Xms2aOjyzwtLn3UCL5x5KIHxBRrhhhwYC8hzIOgRzWptXkDXON8P0MrLwFDrV2jkZYs73ll7haYodYaCWXluMRUT8NloHd1ci+VMIDNFTYSgmwAmO6srzvU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=laveeshbansal.com;
 spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
 dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256;
 b=iNkkcVCCt6knvmoMkS/NOawjWyyzaDBqFXaMLqMzwVaJ8RclLc3FNIwNgfxlzpqrwTTlzT8mSEnvX5gcYsveKJTUvnMmAjV7TuWoLMKAXg2JsudwGdFgZVmwpfs5FYrr+E5TE94/p8Jy77E46wPoXws7sQVqImsknzjKeePP4EU=;
 c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1;
 bh=AsDAMuQVNw0k7cW2iv1HyukTd/UbMKUmeaKJElj4vrY=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798254940850404.1285651293865;
 Fri, 25 Dec 2026 19:15:40 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Eric Biggers <ebiggers@kernel.org>
Date: Fri, 25 Dec 2026 19:15:31 -0800
Message-ID: <20261226031532.71214-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214022608.72385-1-ebiggers@kernel.org>
References: <20261214022608.72385-1-ebiggers@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ZohoMailClient: External
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhIGC-000000000pm-2czT
Subject: Re: [f2fs-dev] [PATCH 0/5] blk-crypto: Avoid kworker overhead and
 optimize keyslot lookups
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org,
 linux-fscrypt@vger.kernel.org, linux-ext4@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 06:26:03PM -0800, Eric Biggers wrote:
> Benchmarks show large improvements with random reads, especially under
> CPU load.

I tested this series in KVM guests on x86_64 and arm64, with AES-XTS and
also Adiantum.

On x86_64 I see large gains too. With busy CPUs, 4K random reads at QD=1
on virtio-blk got over 700% more IOPS with either cipher.

arm64 is less clear. Some cases gained, but p99 for those busy reads got
worse with AES-XTS. My arm64 guest was nested inside another VM and ran
with preempt=full while the x86_64 one used preempt=lazy, so the
difference may not be the architecture FWIW.

The clearest slowdowns were on x86_64, in both boots. XTS 4K QD=8 on
idle virtio-blk lost 13% to 22% and Adiantum 16K QD=1 on busy null_blk
lost about 15%.

KASAN and lockdep reported nothing, the data read back fine and the
KUnit tests passed on arm64.

I am giving this tag for all patches:
Tested-by: Laveesh Bansal <laveeshb@laveeshbansal.com>

Thanks
Laveesh


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
