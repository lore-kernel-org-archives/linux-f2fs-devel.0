Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F3F3606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:52:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=iWlfkQ0z;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fuZM4oV3;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VNqH2JGk;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUx29P/E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=afqHNgT9vfFTzZ+7GMBpUNL65E5UhCYDvHmaC0JHG+4=; b=iWlfkQ0zGjB15r
	joPlm08YQidQQ3CGkxLtxPUZMj0JAcOCBvA/niBYIt8Pv/qP5Ur40dFvyQwhr7bWIlA09Rkk39+bS
	76R49gksxH5gaiNsIUIR/2PbkwHB7phVyd3hsBds64Pul5cptnPBYIIWgszLvC4kEbT3wmUkOWBy8
	ncg=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdKWi-00000000380-3br2;
	Tue, 15 Dec 2026 04:52:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xdKWh-0000000037t-1RVE
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 04:52:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fo1UTmdWJYNgNu+c3nvqRBBXC5uJExwJbjxpILHyd4U=; b=fuZM4oV3nKnHARsfs6R30Rvsmv
 cm1YY028lv7Bfcm0qkGpgSfUz1oxzEpiP5RQLy2Co2BAXA5cIOO+ASuGJXcoZzs3xTccBSli9wDUc
 LsHrmB5Y3QFNHEQpci4r4Ux+Z4jpsteEvIJwwkLAJjs+lg4eb3JT8p1rVeUM0ar9QUKY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fo1UTmdWJYNgNu+c3nvqRBBXC5uJExwJbjxpILHyd4U=; b=VNqH2JGkfJocFkTaQO1fvzqLgg
 WrFg/1+WomMDlyJcmPR7VnHPg5AheUcvStY5PnoCGeoLMw1FvofWn1hQl6sLq5H8Q+ccJbv00BKes
 cSBb2ExIAxhf1o/eltl5q0HzhTomvCPKehxXOkm/XxsfpTy0uyQFKYesNbCEXPRegDzg=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdKWf-000000004qo-3p3O
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 04:52:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 462F76144B;
 Tue, 15 Dec 2026 04:52:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CA571F01571;
 Tue, 15 Dec 2026 04:52:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797310348;
 bh=fo1UTmdWJYNgNu+c3nvqRBBXC5uJExwJbjxpILHyd4U=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=dUx29P/ExCnuar7kFpdEcP8eSDI1t120y3HiHoxGS8fR5xBaWARt2nx/jlPBP+gGj
 q+czxEuFtciaLqqVWHZP7W/2Obk7F5PWH4LGCciAUvEf3oP6gm9GODskW7f9dtAK0I
 fW0NlHHjToS38dbXHYqFwn1h2a7O3uwfoRbTsCEnTdL0ikSZd2Vqa1UF+Vg+/nHiCf
 P4rTvgeBewu5XPrMzu+tW0RzyRDLSJddMYqSC3hWvb2Nh8my0QVvkj7COMk7MAX53n
 EPnugnny6g2cUSG5AdzspC3zaQkDWPveO65Pavp8RLELqtsccaPB0MMLlD0GiF7ES3
 GO1i0oNuQJyMw==
Message-ID: <05c29d51-6752-435a-9dca-813f25dd8b2f@kernel.org>
Date: Tue, 15 Dec 2026 12:52:24 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Zhan Xusheng <zhanxusheng1024@gmail.com>, jaegeuk@kernel.org
References: <20261117063959.2925223-1-zhanxusheng1024@gmail.com>
Content-Language: en-US
In-Reply-To: <20261117063959.2925223-1-zhanxusheng1024@gmail.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdKWf-000000004qo-3p3O
Subject: Re: [f2fs-dev] [PATCH v2] f2fs: fold casefolded names of
 F2FS_NAME_LEN bytes or more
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
Cc: zhanxusheng@xiaomi.com, andrealmeid@igalia.com,
 linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 ebiggers@kernel.org, krisman@kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTEvMTcvMjYgMTQ6MzksIFpoYW4gWHVzaGVuZyB3cm90ZToKPiBGcm9tOiBaaGFuIFh1c2hl
bmcgPHpoYW54dXNoZW5nQHhpYW9taS5jb20+Cj4gCj4gZjJmc19pbml0X2Nhc2Vmb2xkZWRfbmFt
ZSgpIGZvbGRzIGludG8gYW4gRjJGU19OQU1FX0xFTiBieXRlIGJ1ZmZlciwKPiBidXQgdXRmOF9j
YXNlZm9sZCgpIGFsc28gd3JpdGVzIGEgdGVybWluYXRpbmcgTlVMLCBhbmQgY2Fub25pY2FsCj4g
ZGVjb21wb3NpdGlvbiBjYW4gbWFrZSBhIG5hbWUgdXAgdG8gdGhyZWUgdGltZXMgbG9uZ2VyLiAg
QSBuYW1lIHRoYXQKPiBmb2xkcyB0byBGMkZTX05BTUVfTEVOIGJ5dGVzIG9yIG1vcmUgaXMgdGhl
cmVmb3JlIG5vdCBmb2xkZWQsIGFuZCBpcwo+IGhhc2hlZCBhbmQgY29tcGFyZWQgYXMgZ2l2ZW4u
ICBJbiBhIGNhc2Vmb2xkZWQgZGlyZWN0b3J5LCBjcmVhdGluZwo+ICdBJyB4IDI1NSBmYWlscyB3
aXRoIEVJTlZBTCB1bmRlciB1dGY4OnN0cmljdC4gIFdpdGhvdXQgc3RyaWN0LCBhZnRlcgo+IGNy
ZWF0aW5nICdBJyB4IDI1NSwgc3RhdCBvZiAnYScgeCAyNTUgcmV0dXJucyBFTk9FTlQgYW5kIGNy
ZWF0aW5nIGl0Cj4gYWRkcyBhIHNlY29uZCBlbnRyeSwgYW5kICfDhScgeCAxMjcgKDI1NCBieXRl
cykgY2Fubm90IGJlIGZvdW5kIGFzCj4gJ8OlJyB4IDEyNy4KPiAKPiBGb2xkIGludG8gMyAqIEYy
RlNfTkFNRV9MRU4gKyAxIGJ5dGVzLiAgRW50cmllcyBjcmVhdGVkIGJlZm9yZSB0aGlzCj4gZm9y
IHN1Y2ggbmFtZXMgYXJlIGhhc2hlZCBieSB0aGUgbmFtZSBhcyBnaXZlbiwgc28gc2VhcmNoIGxp
bmVhcmx5Cj4gZm9yIHRoZW0gYmVmb3JlIGNvbmNsdWRpbmcgdGhhdCB0aGUgbmFtZSBpcyBhYnNl
bnQuCj4gCgpDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwoKPiBGaXhlczogNDNjNzgwYmEyNjI0
ICgiZjJmczogcmV3b3JrIGZpbGVuYW1lIGhhbmRsaW5nIikKPiBTaWduZWQtb2ZmLWJ5OiBaaGFu
IFh1c2hlbmcgPHpoYW54dXNoZW5nQHhpYW9taS5jb20+CgpSZXZpZXdlZC1ieTogQ2hhbyBZdSA8
Y2hhb0BrZXJuZWwub3JnPgoKVGhhbmtzLAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkxpbnV4LWYyZnMtZGV2ZWwgbWFpbGluZyBsaXN0CkxpbnV4LWYy
ZnMtZGV2ZWxAbGlzdHMuc291cmNlZm9yZ2UubmV0Cmh0dHBzOi8vbGlzdHMuc291cmNlZm9yZ2Uu
bmV0L2xpc3RzL2xpc3RpbmZvL2xpbnV4LWYyZnMtZGV2ZWwK
