Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A74BC606A680
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=F9sqo4gs;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Hy8heRPp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XBp6T8gr;
	dkim=neutral header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=P8OE9S4O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:
	List-Id:Subject:References:Date:Message-ID:In-Reply-To:To:From:Mime-Version:
	Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=zOXrcWgJndN9Ym4TCwnnmiIdp3QrAQ1s9ASQbInZAGA=; b=F9sqo4gsl2Bty61hQBK6t10PGs
	DF05b+8ltl2rcnqMGNh5wxFobiBPcxYm/EDnIWVii3Aux/H7/GcMUh8BQ8Hou6q15Z2jXBA0PD7ku
	aTzDTIxySgc5o6LjHFA+BKeC2YILPZTcIFUgDlrWVuUjd7ZcWch4JcrPCAgMZGWme1YM=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbbCg-000000001KV-2aJ0;
	Thu, 10 Dec 2026 10:16:46 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <keosung.park@samsung.com>) id 1xbbCf-000000001KI-11Fa
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 10:16:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:Content-Type:Content-Transfer-Encoding:
 Date:Message-ID:In-Reply-To:CC:To:From:Sender:Reply-To:Subject:Mime-Version:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LrMs304GB/WbHAGCkx8XZspGWFNVHcskV6b+ktDO1J0=; b=Hy8heRPpls6MowHAdsTdeDaT4/
 vm4eMB4EnZ1N1KRXfbIjNALleY7o/t/iMs1aTmtKbcXO1KrOF/dChCIu477AydEPAKOt5GMLTd++Z
 mRiObz5qDBbetfDqt37tCUjkiPbDBbNK5GJ9k0G50xsiMw/bZTlD8r6skI9/hJ/U/TA0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:Content-Type:Content-Transfer-Encoding:Date:Message-ID:
 In-Reply-To:CC:To:From:Sender:Reply-To:Subject:Mime-Version:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LrMs304GB/WbHAGCkx8XZspGWFNVHcskV6b+ktDO1J0=; b=XBp6T8grJUCVUxB3T0wximvciq
 VFa3jf2a+wUfxMzZVnWifKtdhLpEZ7cpIdln4HxgROJTp/nvYNtENfbRn7UVPJ/7soWBlo+ThFq/1
 7XCqUoP3ZkGuekdbYMvPtIg9Xi9LMyaqhl0U2A7S2mYzLtGJnACkorsbE5IqH1TxV3LA=;
Received: from mailout3.samsung.com ([203.254.224.33])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbbCd-000000002XU-0pMb
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 10:16:45 +0000
Received: from epcas2p3.samsung.com (unknown [182.195.41.55])
 by mailout3.samsung.com (KnoxPortal) with ESMTP id
 20261210100050epoutp03aac23098fa1ae7f27a4ddee21d107170~v3Co2jVJ71503515035epoutp03f
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 10:00:50 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com
 20261210100050epoutp03aac23098fa1ae7f27a4ddee21d107170~v3Co2jVJ71503515035epoutp03f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1796896850;
 bh=LrMs304GB/WbHAGCkx8XZspGWFNVHcskV6b+ktDO1J0=;
 h=Subject:Reply-To:From:To:CC:In-Reply-To:Date:References:From;
 b=P8OE9S4OwHXK85aWbAhq7Y88BOad9Gj1Z9ty5/lVn6SUIH584/btwU3Uq0bDv+fql
 d3OkrCb92iCYi4Zu4i2QzxBfE3IK+mGXacEcUlNghhvFgEenHdHLVcSq4E9j/i1H5+
 3jsw1WNoAl7lFOIJT/pJ8Oxza2gpxLlHolyvwRIQ=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
 epcas2p1.samsung.com (KnoxPortal) with ESMTPS id
 20261210100049epcas2p1f8d39ff3a966869e2c0f8ecdb44559c3~v3CohvmHd0456404564epcas2p13;
 Thu, 10 Dec 2026 10:00:49 +0000 (GMT)
Received: from epcas2p2.samsung.com (unknown [182.195.38.203]) by
 epsnrtp04.localdomain (Postfix) with ESMTP id 4jlSrd4Zf3z6B9mF; Thu, 10 Dec
 2026 10:00:49 +0000 (GMT)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: Keoseong Park <keosung.park@samsung.com>
To: Chao Yu <chao@kernel.org>, "jaegeuk@kernel.org" <jaegeuk@kernel.org>
X-Priority: 3
X-Content-Kind-Code: NORMAL
In-Reply-To: <06e0d2ca-0c0e-4f06-afa0-cc2c93c26507@kernel.org>
X-CPGS-Detection: blocking_info_exchange
X-Drm-Type: N,general
X-Msg-Generator: Mail
X-Msg-Type: PERSONAL
X-Reply-Demand: N
Message-ID: <20261210100049epcms2p5103ad42327c7a3e7c62372669d167550@epcms2p5>
Date: Thu, 10 Dec 2026 19:00:49 +0900
X-CMS-MailID: 20261210100049epcms2p5103ad42327c7a3e7c62372669d167550
X-Sendblock-Type: AUTO_CONFIDENTIAL
CMS-TYPE: 102P
X-CPGSPASS: Y
X-CPGSPASS: Y
cpgsPolicy: CPGSC10-223,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261026043535epcms2p875f882afc533a2d9a450cdd567f197c6
References: <06e0d2ca-0c0e-4f06-afa0-cc2c93c26507@kernel.org>
 <20261026043535epcms2p875f882afc533a2d9a450cdd567f197c6@epcms2p8>
 <CGME20261026043535epcms2p875f882afc533a2d9a450cdd567f197c6@epcms2p5>
X-Spam-Score: -1.0 (-)
X-Headers-End: 1xbbCd-000000002XU-0pMb
Subject: Re: [f2fs-dev] [PATCH] f2fs: fix to keep m_last_pblk across direct
 write mappings
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Reply-To: keosung.park@samsung.com
Cc: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "linux-f2fs-devel@lists.sourceforge.net"
 <linux-f2fs-devel@lists.sourceforge.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 17:08, Chao Yu wrote:
> 	if ((flags & dio_write) == dio_write)
>
> It needs to update type of map.m_last_pblk from unsigned long to block_t?

Thanks for the review. I'll fix both in v2. The mask will be named
dio_write_flags, since dio_write is already used for the pointer.

Thanks,
Keoseong


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
