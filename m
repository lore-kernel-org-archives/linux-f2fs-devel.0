Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3075606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 30 Dec 2026 08:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=UkG8F/C3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=PJAmhhL7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CTdzjx1O;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NaVw4QAx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6PRdDAtGshwn76rgFmrNaEN4Q11DQ3+7xM+E+N7+CzE=; b=UkG8F/C3Va+Dvy
	RLJy/6euHqCnPMuFYN4FS7BH5xbdwxO4CXzjYEcRKpn/j3zFiOqJ54U9d3ms9m5Js0WqWJO8ZKMcZ
	3NYkK0Z9ZpuQ3XEmXpSkLupQwe//Y83vNzKtMBgeqd0RY+w6AZOCdeG2jMdxOza7nu/p4qB+UhRSj
	c1w=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xip2O-000000006Mr-07jo;
	Wed, 30 Dec 2026 08:28:00 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xip24-000000006LX-0j7P
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 08:27:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=QPY8k3Eox2tBF6UgQKPTZ43bs9HVBuUZub8/U5f6600=; b=PJAmhhL77FxH9xHpy81m4mm+fZ
 1/QxBZbErvwTYrQbGlqPMcvjidLteXHoUiA24ObsDo+aYWB/ugfEFYHNU+Q0Qnq09rKOZd2nttg+t
 HvsNHW1o38iOxMlj6UStZOMSVD6BM6m/eFX1Q2ZE+bqfmRGY/aC+quVcnelvFDinLjxg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=QPY8k3Eox2tBF6UgQKPTZ43bs9HVBuUZub8/U5f6600=; b=CTdzjx1OQolwBPBD2X+P1FB2DB
 +jyJjZpRtdVL8Ew98AwvfavyCR+Ru3BiNoY4VfPvudjTauzzj6uGWSkxG6yO3PNyc99YghHUqVJxm
 lSGKyAsvs2hVs3SwXr/pqf5EJ0P87Vh+VM7Q0X13w9myVaKCuN7L3bBblcpON6/uGb1A=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xip23-0000000011W-0O3d
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 08:27:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7314161145;
 Wed, 30 Dec 2026 08:27:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C738D1F000D9;
 Wed, 30 Dec 2026 08:27:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798619253;
 bh=QPY8k3Eox2tBF6UgQKPTZ43bs9HVBuUZub8/U5f6600=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=NaVw4QAxgUycd1F3x1C8XG9agcIIbQ7vpzopQhg+TVx8QwUNBrOu1mmDo61mgQ9yE
 TRuemnCk2Y6GBakSDqzslJHVF1zy/0WPbbTRy8wicZXiLnRTCOU0m7tBYxZFfan5J8
 FBJ2TTaN3dboCASJxHAGrCaaUVUB3gm4IxKB/3Bgi9h5KSvt/Kf6XMjzSBLTX4+oKI
 jqlrXKrQ3IgBXpIHzuo6iqYeGWKxQCik4jqG0VVnPNTfMAcdig2KiO5m6eWVJXla54
 Roe3hmLCHq+JljLTl5iZgAeoAI7kB9/r+MtcCCoTm3vrv1Ljx5Ai/7XX73FWk1pxNn
 fy6Qd9ZelkQXA==
Message-ID: <f4a06c73-533e-4ebb-b3cb-55c6e094e6e2@kernel.org>
Date: Wed, 30 Dec 2026 16:27:28 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Xiubo Li <xiubo.li@clyso.com>, linux-fscrypt@vger.kernel.org,
 Eric Biggers <ebiggers@kernel.org>
References: <20261218120533.2866891-3-chao@kernel.org>
 <20261218120533.2866891-4-chao@kernel.org>
 <b08c8359-0a79-4dae-ace4-34b1de4a9556@clyso.com>
 <953b151e-4168-4392-acf6-22c69fbe0063@kernel.org>
 <57c614be-21e0-4f39-abb3-1aa9942734c4@clyso.com>
Content-Language: en-US
In-Reply-To: <57c614be-21e0-4f39-abb3-1aa9942734c4@clyso.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xip23-0000000011W-0O3d
Subject: Re: [f2fs-dev] [PATCH 2/2] fscrypt: don't report errors as policy
 violation in permitted context check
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
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, linux-mtd@lists.infradead.org,
 Jaegeuk Kim <jaegeuk@kernel.org>, ceph-devel@vger.kernel.org,
 linux-ext4@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTIvMjEvMjYgMjE6MDgsIFhpdWJvIExpIHdyb3RlOgo+IE9uIE1vbiwgRGVjIDIxLCAyMDI2
IGF0IDA4OjE1OjA3UE0gKzA4MDAsIENoYW8gWXUgd3JvdGU6Cj4+IFNlZW1zIGV2ZW4gdy9vIHBh
dGNoIDIvMiwgcHJldmlvdXNseSwgb3BlbigpIG1heSByZXR1cm4gRU5PQlVGUyB3aGVuIGRlbnRy
eQo+PiBjYWNoZSBleGlzdHMsIHRoZW4gYWZ0ZXIgcGF0Y2ggMi8yLCBpdCBiZWNvbWVzIG1vcmUg
Y29uc2lzdGVudCBmb3IgYWxsIGVycm9yCj4+IHBhdGhzIG5vdy4KPiAKPiBZZXMuwqAgLUVOT0JV
RlMgaGFzIGJlZW4gdGhlcmUgc2luY2UgMmQzMzJkNWJjNDI0ICgiY2VwaDogZnNjcnlwdF9hdXRo
Cj4gaGFuZGxpbmcgZm9yIGNlcGgiKSwgaXQgaXMgbm90IHNvbWV0aGluZyB0aGlzIHNlcmllcyBh
ZGRzLsKgIDIvMiBvbmx5Cj4gbGV0cyBpdCByZWFjaCB0aGUgZmlyc3Qgb3BlbigpLCBsaW5rKCkg
YW5kIHJlbmFtZSgpIHRvby4KPiAKPiBPbmUgc21hbGwgbm90ZTogdGhlIGNhY2hlZCBvcGVuKCkg
Z2l2ZXMgLUVOT0JVRlMgZm9yIHJlZ3VsYXIgZmlsZXMKPiBvbmx5LsKgIGNlcGhfb3BlbigpIGNh
bGxzIGZzY3J5cHRfZmlsZV9vcGVuKCkgb25seSBmb3IgU19JU1JFRywgc28gYQo+IGNhY2hlZCBv
cGVuKCkgb2YgYSBkaXJlY3Rvcnkgd2l0aCBhIGJyb2tlbiBjb250ZXh0IHN0aWxsIHN1Y2NlZWRz
Lgo+IFRoYXQgaXMgdGhlIHNlcGFyYXRlIGNlcGggaXNzdWUgZnJvbSB0aGUgZW5kIG9mIG15IGxh
c3QgbWFpbC4KPiAKPj4gRm9yIHRoZSBsb2csIHdlIGNhbiByZXR1cm4gLUVQRVJNIGZyb20gY2Vw
aF9jcnlwdF9nZXRfY29udGV4dCgpIHRvIGtlZXAgY2FsbGVyCj4+IHRvIHByaW50ICJJbmNvbnNp
c3RlbnQgZW5jcnlwdGlvbiBjb250ZXh0IiBtZXNzYWdlLCBvciBtYXliZSB3ZSBjYW4gcHJpbnQg
bW9yZQo+PiBkZXRhaWxzIGluIGJlbG93IGVycm9yIHBhdGggaW5zaWRlIGNlcGhfY3J5cHRfZ2V0
X2NvbnRleHQoKT8gRG8geW91IGhhdmUgYW55Cj4+IHN1Z2dlc3Rpb24gb24gdGhpcz8gOikKPiAK
PiBJIHdvdWxkIGRvIG5laXRoZXIsIGFuZCBsZWF2ZSBjZXBoX2NyeXB0X2dldF9jb250ZXh0KCkg
YWxvbmUgaW4gdGhpcwo+IHNlcmllcy4KCkkgc2VlLgoKPiAKPiAtRVBFUk0gZnJvbSAtPmdldF9j
b250ZXh0KCkgZG9lcyBub3QgbG9vayByaWdodCB0byBtZToKPiAKPiAtIC0+Z2V0X2NvbnRleHQo
KSBpcyBub3Qgb25seSBjYWxsZWQgZm9yIHRoZSBwZXJtaXR0ZWQgY29udGV4dCBjaGVjay4KPiDC
oCBFdmVyeSBmc2NyeXB0X2dldF9lbmNyeXB0aW9uX2luZm8oKSBjYWxsZXIgZ2V0cyBpdHMgcmV0
dXJuIHZhbHVlLCBzbwo+IMKgIG9wZW4oKSBhbmQgdHJ1bmNhdGUgKHRocm91Z2ggZnNjcnlwdF9y
ZXF1aXJlX2tleSgpKSwgcmVhZGRpcigpIGFuZAo+IMKgIHNvIG9uIHdvdWxkIGZhaWwgd2l0aCAt
RVBFUk0sIHdpdGggbm8gIkluY29uc2lzdGVudCBlbmNyeXB0aW9uCj4gwqAgY29udGV4dCIgbWVz
c2FnZSB0aGVyZS4KPiAKPiAtIEFmdGVyIDIvMiwgLUVQRVJNIGZyb20gZnNjcnlwdF9jaGVja19w
ZXJtaXR0ZWRfY29udGV4dCgpIG1lYW5zICJ0aGUKPiDCoCB0d28gcG9saWNpZXMgZGlmZmVyIi7C
oCBJZiBhIGZpbGVzeXN0ZW0gcmV0dXJucyAtRVBFUk0gZm9yIGEgY29udGV4dAo+IMKgIGl0IGNh
bm5vdCByZWFkLCB0aGUgdHdvIGNhc2VzIGFyZSBtaXhlZCBhZ2Fpbiwgb25seSBvbmUgbGV2ZWwg
ZG93biwKPiDCoCBhbmQgbGluay9yZW5hbWUgbWFwIGl0IGJhY2sgdG8gLUVYREVWLgo+IAo+IFRo
ZSBjZXBoIGNhc2UgaXMgdGhlIHNhbWUgcXVlc3Rpb24gYXMgdGhlIGV4dDQgb25lIGluIDIpOiB0
aGUgaW5vZGUgaXMKPiBtYXJrZWQgZW5jcnlwdGVkLCBidXQgdGhlcmUgaXMgbm8gY29udGV4dCB0
aGF0IGNhbiBiZSByZWFkLsKgIGV4dDQKPiByZXBvcnRzIGl0IGFzIC1FTk9EQVRBLCBjZXBoIGFz
IC1FTk9CVUZTLsKgIFRoZSBNRFMgc3RvcmVzIGZzY3J5cHRfYXV0aAo+IGFzIGFuIG9wYXF1ZSBi
bG9iIGFuZCBkb2VzIG5vdCBjaGVjayBpdCwgc28gZm9yIGNlcGggdGhpcyBpcyB0aGUKPiAic29t
ZWJvZHkgZWxzZSB3cm90ZSBhIGJhZCBjb250ZXh0IiBjYXNlIGFzIHdlbGwuwqAgSSB0aGluayBi
b3RoIHNob3VsZAo+IGdldCB0aGUgc2FtZSBhbnN3ZXIuwqAgSWYgRXJpYyB3YW50cyB0aGVtIHRv
IHN0YXkgYSBwb2xpY3kgdmlvbGF0aW9uLAo+IHRoZSBwbGFjZSBmb3IgdGhhdCBpcyBmc2NyeXB0
X2NoZWNrX3Blcm1pdHRlZF9jb250ZXh0KCksIHdoaWNoIGNhbiBtYXAKPiB0aGUgLT5nZXRfY29u
dGV4dCgpIGVycm9yIGZvciBldmVyeSBmaWxlc3lzdGVtLCBub3QgY2VwaCdzCj4gLT5nZXRfY29u
dGV4dCgpLsKgIElmIHRoZSBlcnJvciBpcyByZXR1cm5lZCBhcyBpcywgYXMgRXJpYyBzdWdnZXN0
ZWQgdG8KPiB5b3UgYmVmb3JlLCB0aGF0IGlzIGZpbmUgZm9yIGNlcGggdG9vLgo+IAo+IEZvciB0
aGUgbG9nLCBJIGRvbid0IHRoaW5rIGNlcGggbmVlZHMgbW9yZS4gZnNjcnlwdF9nZXRfZW5jcnlw
dGlvbl9pbmZvKCkgYWxyZWFkeSBwcmludHMKPiAKPiDCoCBmc2NyeXB0IChjZXBoLCBpbm9kZSAu
Li4pOiBFcnJvciAtMTA1IGdldHRpbmcgZW5jcnlwdGlvbiBjb250ZXh0Cj4gCj4gd2hpY2ggaGFz
IHRoZSBpbm9kZSBhbmQgdGhlIHJlYXNvbiwgYW5kIGl0IGlzIHJhdGUgbGltaXRlZC7CoCBMb3Np
bmcgdGhlCj4gIkluY29uc2lzdGVudCBlbmNyeXB0aW9uIGNvbnRleHQiIGxpbmUgZm9yIHRoaXMg
Y2FzZSBpcyBPSywgc2luY2UgdGhhdAo+IG1lc3NhZ2UgaXMgbm93IGZvciBhIHJlYWwgcG9saWN5
IG1pc21hdGNoIG9ubHkuCj4gCj4gLUVOT0JVRlMgaXRzZWxmIGlzIGFuIG9kZCBlcnJubyB0byBy
ZXR1cm4gdG8gdXNlcnNwYWNlLCBJIGFncmVlLCBidXQKPiB0aGF0IGlzIGZvciBjZXBoIHRvIHNv
cnQgb3V0IGFuZCBub3QgZm9yIGEgZml4IHRoYXQgZ29lcyB0byBmcy9jcnlwdG8uCj4gSWYgd2Ug
Y2hhbmdlIGl0LCBJIHdpbGwgc2VuZCBpdCBhcyBhIHNlcGFyYXRlIGNlcGggcGF0Y2guCgpZZXMs
IGl0IG1ha2VzIHNlbnNlLgoKPiAKPiAKPj4gRWl0aGVyIHdheSwgSSdsbCB1cGRhdGUgdGhlIGNv
bW1pdCBtZXNzYWdlIHRhYmxlIHRvIG5vdCBpbXBseSBvbmx5Cj4+IHRyYW5zaWVudCBlcnJvcnMg
d2lsbCBiZSBwcm9wYWdhdGVkLgo+IAo+IFRoYW5rcy7CoCBNYXliZSBuYW1lIHRoZSB0d28gY2Fz
ZXMgdGhlcmUsIGEgbWlzc2luZyBjb250ZXh0ICgtRU5PREFUQSwKPiBzZWVuIG9uIGV4dDQpIGFu
ZCBhIGNvbnRleHQgdGhhdCBjZXBoIGNhbm5vdCBwYXJzZSAoLUVOT0JVRlMpLCBzbyB0aGUKPiBl
cnJubyBjaGFuZ2UgaXMgZWFzeSB0byBmaW5kIGxhdGVyLgoKU3VyZSwgSSdsbCBleHBsaWNpdGx5
IGxpc3QgYm90aCBjYXNlcyAoLUVOT0RBVEEgZm9yIG1pc3NpbmcgY29udGV4dCBhbmQKLUVOT0JV
RlMgZm9yIHVucGFyc2VhYmxlIGNlcGggY29udGV4dCkgaW4gdGhlIGNvbW1pdCBtZXNzYWdlIHRh
YmxlIGFuZApzZW5kIHYyIHNvb24uCgpUaGFua3MgZm9yIHRoZSB0aG9yb3VnaCB0ZXN0aW5nIGFu
ZCBmZWVkYmFjayEKClRoYW5rcywKCj4gCj4gVGhhbmtzLAo+IC0gWGl1Ym8KCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtZjJmcy1kZXZlbCBt
YWlsaW5nIGxpc3QKTGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vmb3JnZS5uZXQKaHR0cHM6
Ly9saXN0cy5zb3VyY2Vmb3JnZS5uZXQvbGlzdHMvbGlzdGluZm8vbGludXgtZjJmcy1kZXZlbAo=
