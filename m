Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B63C606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=mWwcOzrD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RA7eUvtb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=iXkesl0S;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZL080O1H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=o6g6KG30el+0Cu/14YFo2uN9So3zcXdtAcnXPCjX570=; b=mWwcOzrDhif7+8
	AvRXv6WIDr5CcHwpFpxzDU0xrVIWL4z/LWYCwhdpuCPuuWDaMO/D35GJsgP+SqLdtLmsTKOQoeKfV
	LSKNINip0u3a9ZNfd+wPp5h3Q64yumIwAPuGyLJq5vz2y/63T30DhqkhkW1DQbMhti/iZllaEzV9T
	qdg=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xj5hu-000000000fB-0TbW;
	Thu, 31 Dec 2026 02:15:58 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xj5hs-000000000f1-2Lbi
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 02:15:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=L+0wMwJm+/hJy+7x8yTp2sqMeMsvK8132bE3YdKDP2A=; b=RA7eUvtbJ1GLyHDyQunACxmXom
 UMlzApV97XJ9iSN9ORu9VpTbg2qW+Yf7M8oelvnr4mArzN+kjk/BW96NallhWMF/QqDoUP+XcZCxJ
 Iq4sT3ngWhUrdFEk+GxjWlVVTCdrfpYoRzrrt2vjhP/BI+itG9skXNfgufEhTNbxo7MQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=L+0wMwJm+/hJy+7x8yTp2sqMeMsvK8132bE3YdKDP2A=; b=iXkesl0SA3WN1fnEDdesPVaV1L
 m+F1dI65ZAHteUXFYUxkRojRar3alTH1Yu9fG2HV2cqmyngojUo4etxWcZlja4bRSvdzYIG61bYr5
 sbUI8Dk/3SP2azxWg0iHa6elu34TnCRgxf4qEurk5Xi4LQndBZEBZdlzff5BhFAWoD0A=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xj5hs-000000007dH-0QvP
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 02:15:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BA4BE41991;
 Thu, 31 Dec 2026 02:15:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02AC41F000DA;
 Thu, 31 Dec 2026 02:15:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798683350;
 bh=L+0wMwJm+/hJy+7x8yTp2sqMeMsvK8132bE3YdKDP2A=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=ZL080O1HMIuL8YKgeFKwPzXAw/OO9ovigmN6Gzt/888MpYN7M7LtgYMfq3DAGV10J
 vkfAq+9uPQ6/7xaZsLZq5kMTpJPptuzth2+0+Pns+xd+mb4GSTn3Qrf6MRQJtAh0Gq
 6PD6ufqQvZW9ioA1sEOQRWU1YTkiSiSkw5cyq+VzMbwi7puyaRG64sUQ7t1OcOi3DD
 ov2/f4ucB0raiLlkg00vQqq8WvjJVEU/+1/cro4vsVigSjCf5uBNbb5Po+O56f+bcW
 rvXqDn1F+ymYT2OqPfr5pWlzmO+//xNyYM7OE4gQ+lNNTKXU831wor0i9KxI9YAFw7
 Xj2Z582Ijdsow==
Message-ID: <d4ac49d9-f95a-45ce-8611-bb21d5be5bf5@kernel.org>
Date: Thu, 31 Dec 2026 10:15:47 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Eric Biggers <ebiggers@kernel.org>
References: <20261230084051.3372853-3-chao@kernel.org>
 <20261230084051.3372853-4-chao@kernel.org> <20261230204312.GB2538@quark>
Content-Language: en-US
In-Reply-To: <20261230204312.GB2538@quark>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xj5hs-000000007dH-0QvP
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
From: Chao Yu via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Chao Yu <chao@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 Xiubo Li <xiubo.li@clyso.com>, linux-fscrypt@vger.kernel.org,
 linux-mtd@lists.infradead.org, Jaegeuk Kim <jaegeuk@kernel.org>,
 ceph-devel@vger.kernel.org, linux-ext4@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/31/26 04:43, Eric Biggers wrote:
> These two patches have no base-commit, and they don't apply to mainline
> or linux-next.  There's also no cover letter.  So while I'd like to
> apply these to fscrypt/for-current once they're ready, I can't really do
> anything with them yet.

Updated in v3, please help to take a look.

Thanks,



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
