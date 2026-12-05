Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1889606A32F
	for <linux-f2fs-devel@archiver.kernel.org>; Sat,  5 Dec 2026 07:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cp1MZvQE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Qwrl3RAW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=UGdybLQl;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JUFZouXU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Content-Transfer-Encoding:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MQ+Knk/0mNyZuN8KgpbsunG+I+g/bZecB4ssKeb3fDI=; b=cp1MZvQEthdjsA
	hUz/+OSoyQTYEXMXVUM/QkT/luJmU9LJs7cGP8ir4On4FbsesyyxZwYq4CCsz5ciGU52XEVjkpGZn
	olg30OHR6O6IqT3OmLL25CJOrItG24YbVkFRsE6wMO6yEaCLB26lK/0zccK0/mo/1+SOaakw3r3EL
	OSY=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZkRc-000000002oS-2CJ8;
	Sat, 05 Dec 2026 07:44:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xZkRa-000000002oH-2O8x
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 05 Dec 2026 07:44:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=V3ExJaIX79VUYltp/GvUuTRIBeN7pBv+f4JLYwJUP1w=; b=Qwrl3RAWPPRegbEHVCLMQmkvfB
 0L/NNz55Lr6cqWcwipeQw/sBS9rlojOaXKDpzcA7iUoe/F0qQaJYHLp01XVd7OUxdocKlHdjATIgz
 H38smEgOUROpp6BGYrgTz6Oeh0tQSOiIIDfVtdz1hSDBkiGkgKmZZGP7adcURQFlpIh8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=V3ExJaIX79VUYltp/GvUuTRIBeN7pBv+f4JLYwJUP1w=; b=UGdybLQl2qYBq8p1UXcQlRBDDK
 qSKuI/ofq7FTv7cHbuN0QS+crQkyT/ukYKk0NS5fsbxVe6Pk39IiTEUu6P/BvvjpQ56jbkYX50iZq
 Vyn6Gjl/n/JsNv6hduA/O51weXSJ49XmzZLc1wWtRurQ6XVw/ME8rjAouEqPVAWVXTw0=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZkRZ-000000001KO-3A1a
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 05 Dec 2026 07:44:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6DC7145C9F;
 Sat,  5 Dec 2026 07:44:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2471C1F0092B;
 Sat,  5 Dec 2026 07:44:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796456664;
 bh=V3ExJaIX79VUYltp/GvUuTRIBeN7pBv+f4JLYwJUP1w=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=JUFZouXUd8gQ1DUxPzCLd2TePBz+F2IQhjzz9ISnUgRCfzHoQXwOiGAOKg4xCqT5Y
 ws6R3rZ0iIt8UMxF6BjiKL+s+fdJmxYNwXJEw600emNrxjRdOitlJgknN+ugq7vxtf
 O84Cs4L1BS5X1Wm/nrruGZK+2jBMG7hSNGHr+/ltdlGqQRhxMLkTzB5P9BSf0OoWCZ
 qEBqATp1WKzNf91urLnwgTvmzF9Zt+5BuruLG5mFYXK7zy5gQVfqFfnb1ZL6VhVPbz
 hymJgpxR5A0J5tLDnbowa91jnNeJVmYRLhFAiUlHE5fQBClBcQoXXgoRNDUk5+E3zX
 UO7ckT4C4r2Uw==
Message-ID: <64a8c25c-25be-42dc-85f0-1ff77b29ec85@kernel.org>
Date: Sat, 5 Dec 2026 15:44:21 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Daeho Jeong <daeho43@gmail.com>
References: <20261201110842.1825797-7-chao@kernel.org>
 <20261201110842.1825797-10-chao@kernel.org>
 <CACOAw_zPhEtLM7B2zdWK=5gEE--qZUjm_uT1bnx1zjQvjwB0ow@mail.gmail.com>
 <54fce779-4920-4ece-b5fa-de97c7713689@kernel.org>
Content-Language: en-US
In-Reply-To: <54fce779-4920-4ece-b5fa-de97c7713689@kernel.org>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZkRZ-000000001KO-3A1a
Subject: Re: [f2fs-dev] [PATCH 4/6] f2fs: atomic: fix to keep committed data
 of atomic file in f2fs_write_failed()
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
Cc: Daeho Jeong <daehojeong@google.com>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 jaegeuk@kernel.org
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
X-Spam-Status: No, score=-22.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTIvNS8yNiAxNTo0MywgQ2hhbyBZdSB3cm90ZToKPiBPbiAxMi80LzI2IDAyOjA3LCBEYWVo
byBKZW9uZyB3cm90ZToKPj4gT24gVHVlLCBEZWMgMSwgMjAyNiBhdCAzOjEw4oCvQU0gQ2hhbyBZ
dSB2aWEgTGludXgtZjJmcy1kZXZlbAo+PiA8bGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vm
b3JnZS5uZXQ+IHdyb3RlOgo+Pj4KPj4+IEZyb206IENoYW8gWXUgPGNoYW9Aa2VybmVsLm9yZz4K
Pj4+Cj4+PiBXaXRoIEYyRlNfSU9DX1NUQVJUX0FUT01JQ19SRVBMQUNFLCBpX3NpemUgb2YgdGhl
IG9yaWdpbmFsIGlub2RlIGlzIHNldAo+Pj4gdG8gemVybywgYW5kIHRoZSBvbGQgaV9zaXplIGlz
IHNhdmVkIGluIGZpLT5vcmlnaW5hbF9pX3NpemUuIElmIGEgbGF0ZXIKPj4+IHdyaXRlIHBhc3Qg
aV9zaXplIGZhaWxzIGluIGYyZnNfd3JpdGVfYmVnaW4oKSwgZjJmc193cml0ZV9mYWlsZWQoKSB3
aWxsCj4+PiB0cnVuY2F0ZSBibG9ja3Mgb2YgdGhlIG9yaWdpbmFsIGlub2RlIGJleW9uZCBpX3Np
emUsIGkuZS4gY29tbWl0dGVkIGRhdGE6Cj4+Pgo+Pj4gZjJmc19pb2Nfc3RhcnRfYXRvbWljX3dy
aXRlKHRydW5jYXRlPXRydWUpCj4+PiDCoCBvcmlnaW5hbF9pX3NpemUgPSA1MTJLQiwgaV9zaXpl
ID0gMAo+Pj4gcHdyaXRlKDAsIDEwMDAwMCkKPj4+IMKgIGlfc2l6ZSA9IDEwMDAwMCwgYmxvY2tz
IGFyZSByZXNlcnZlZCBpbiBDT1cgaW5vZGUKPj4+IHB3cml0ZSgzMDAwMDAsIDQwOTYpCj4+PiDC
oCBmMmZzX3dyaXRlX2JlZ2luCj4+PiDCoMKgIGYyZnNfZmlsZW1hcF9nZXRfZm9saW/CoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgLUVOT01FTQo+Pj4gwqDCoCBmMmZzX3dyaXRlX2ZhaWxl
ZChpbm9kZSwgMzA0MDk2KQo+Pj4gwqDCoMKgIGYyZnNfdHJ1bmNhdGVfYmxvY2tzKGlub2RlLCAx
MDAwMDApwqAgZnJlZXMgY29tbWl0dGVkIGJsb2NrcyAyNS4uMTI3Cj4+PiBmMmZzX2lvY19hYm9y
dF9hdG9taWNfd3JpdGUKPj4+IMKgIGlfc2l6ZSA9IG9yaWdpbmFsX2lfc2l6ZSAoNTEyS0IpCj4+
Pgo+Pj4gVGhlbiwgYWJvcnRpbmcgdGhlIGF0b21pYyB3cml0ZSwgb3IgYSBjcmFzaCBiZWZvcmUg
Y29tbWl0LCBsZWF2ZXMgaG9sZXMKPj4+IGluIHRoZSBvcmlnaW5hbCBmaWxlLCBvciBsb3NlcyB0
aGUgd2hvbGUgZmlsZSBpZiB0aGUgZmFpbGluZyB3cml0ZSBjb21lcwo+Pj4gZmlyc3QsIHdoaWxl
IGZzY2suZjJmcyByZXBvcnRzIG5vdGhpbmcuCj4+Pgo+Pj4gUmVwcm9kdWNlciAoNEtCIGJsb2Nr
cyk6Cj4+PiDCoMKgIHdyaXRlIDUxMktCIHRvIGEgZmlsZSwgZnN5bmMKPj4+IMKgwqAgaW9jdGwo
ZmQsIEYyRlNfSU9DX1NUQVJUX0FUT01JQ19SRVBMQUNFKQo+Pj4gwqDCoCBwd3JpdGUoZmQsIGJ1
ZiwgMTAwMDAwLCAwKQo+Pj4gwqDCoCBwd3JpdGUoZmQsIGJ1ZiwgNDA5NiwgMzAwMDAwKcKgIC0+
IC1FTk9NRU0gdy8gRkFVTFRfUEFHRV9HRVQgaW5qZWN0ZWQKPj4+IMKgwqAgaW9jdGwoZmQsIEYy
RlNfSU9DX0FCT1JUX0FUT01JQ19XUklURSkKPj4+Cj4+PiBCZWZvcmU6IDEwMyBvZiAxMjggYmxv
Y2tzIGFyZSB6ZXJvZWQsIGFuZCBmcmVlZCBvbiBkaXNrCj4+PiBBZnRlcjrCoCBvcmlnaW5hbCBk
YXRhIGlzIGludGFjdAo+Pj4KPj4+IEZpeCBpdCBieSBuZXZlciB0cnVuY2F0aW5nIGFuIGF0b21p
YyBmaWxlIGJlbG93IG9yaWdpbmFsX2lfc2l6ZSBpbgo+Pj4gZjJmc193cml0ZV9mYWlsZWQoKSwg
c28gdGhhdCBvbmx5IGJsb2NrcyBwcmVhbGxvY2F0ZWQgdy8KPj4+IEZBTExPQ19GTF9LRUVQX1NJ
WkUgYmV5b25kIGl0IGFyZSBmcmVlZCwgYXMgZm9yIGEgcmVndWxhciBmaWxlLgo+Pj4KPj4+IEFs
c28gcm91bmQgaXQgdXAgdG8gdGhlIGJsb2NrIHNpemUsIG90aGVyd2lzZSB0cnVuY2F0ZV9wYXJ0
aWFsX2RhdGFfYmxvY2soKQo+Pj4gemVyb2VzIGFuZCBkaXJ0aWVzIHRoZSBwYXJ0aWFsIGJsb2Nr
IHZpYSB0aGUgb3JpZ2luYWwgaW5vZGUsIHdoaWxlIHRoZQo+Pj4gZm9saW8gbWF5IGhvbGQgdW5j
b21taXR0ZWQgZGF0YSBhbmQgaGF2ZSBsb3N0IGl0cyBhdG9taWMgZmxhZyBhZnRlciBpdAo+Pj4g
d2FzIHdyaXR0ZW4gYmFjayB0byB0aGUgQ09XIGlub2RlLCB0aGVuIHRoZSB1bmNvbW1pdHRlZCBk
YXRhIHdvdWxkIGJlCj4+PiB3cml0dGVuIHRvIHRoZSBvcmlnaW5hbCBpbm9kZS4KPj4+Cj4+PiBG
b3Igbm9uLXJlcGxhY2UgYXRvbWljIHdyaXRlLCBpX3NpemUgbmV2ZXIgZ29lcyBiZWxvdyBvcmln
aW5hbF9pX3NpemUsCj4+PiBzbyBvbmx5IHRoZSByb3VuZCB1cCBhcHBsaWVzLiBSZWd1bGFyIGZp
bGVzIGFyZSBub3QgYWZmZWN0ZWQuCj4+Pgo+Pj4gRml4ZXM6IDQxZThmODVhNzVmYyAoImYyZnM6
IGludHJvZHVjZSBGMkZTX0lPQ19TVEFSVF9BVE9NSUNfUkVQTEFDRSIpCj4+PiBDYzogc3RhYmxl
QHZnZXIua2VybmVsLm9yZwo+Pj4gQ2M6IERhZWhvIEplb25nIDxkYWVob2plb25nQGdvb2dsZS5j
b20+Cj4+PiBTaWduZWQtb2ZmLWJ5OiBDaGFvIFl1IDxjaGFvQGtlcm5lbC5vcmc+Cj4+PiAtLS0K
Pj4+IMKgIGZzL2YyZnMvZGF0YS5jIHwgMTEgKysrKysrKysrKysKPj4+IMKgIDEgZmlsZSBjaGFu
Z2VkLCAxMSBpbnNlcnRpb25zKCspCj4+Pgo+Pj4gZGlmZiAtLWdpdCBhL2ZzL2YyZnMvZGF0YS5j
IGIvZnMvZjJmcy9kYXRhLmMKPj4+IGluZGV4IGFlY2VkZDNhNDI5OC4uNWY2YWQzOGMwZGUxIDEw
MDY0NAo+Pj4gLS0tIGEvZnMvZjJmcy9kYXRhLmMKPj4+ICsrKyBiL2ZzL2YyZnMvZGF0YS5jCj4+
PiBAQCAtNTE2OCw2ICs1MTY4LDE3IEBAIHZvaWQgZjJmc193cml0ZV9mYWlsZWQoc3RydWN0IGlu
b2RlICppbm9kZSwgbG9mZl90IHRvKQo+Pj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqAgZmlsZW1hcF9pbnZhbGlkYXRlX2xvY2soaW5vZGUtPmlfbWFwcGluZyk7Cj4+Pgo+Pj4gwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgdHJ1bmNhdGVfcGFnZWNhY2hlKGlub2RlLCBp
X3NpemUpOwo+Pj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgLyoKPj4+ICvCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgKiBUaGUgb3JpZ2luYWwgaW5vZGUgb2YgYW4gYXRvbWlj
IGZpbGUgaG9sZHMgY29tbWl0dGVkIGRhdGEKPj4+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqAgKiBiZWxvdyBvcmlnaW5hbF9pX3NpemUsIGRvbid0IHRydW5jYXRlIGl0LCBhcyBpX3Np
emUgY2FuIGJlCj4+PiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgICogc21hbGxlciBp
biBhdG9taWMgcmVwbGFjZSBtb2RlLiBSb3VuZCBpdCB1cCBhcyB3ZWxsLCBzbyB0aGUKPj4+ICvC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgKiBwYXJ0aWFsIGJsb2NrLCB3aGljaCBtYXkg
aG9sZCB1bmNvbW1pdHRlZCBkYXRhLCB3b24ndCBiZQo+Pj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoCAqIGRpcnRpZWQgdmlhIHRoZSBvcmlnaW5hbCBpbm9kZS4KPj4+ICvCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgKi8KPj4+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgIGlmIChmMmZzX2lzX2F0b21pY19maWxlKGlub2RlKSkKPj4+ICvCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBpX3NpemUgPSByb3VuZF91cChtYXhfdChsb2Zm
X3QsIGlfc2l6ZSwKPj4+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIEYyRlNfSShpbm9kZSktPm9yaWdp
bmFsX2lfc2l6ZSksCj4+PiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBGMkZTX0JMS1NJWkUoRjJGU19J
X1NCKGlub2RlKSkpOwo+Pj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgZjJmc190
cnVuY2F0ZV9ibG9ja3MoaW5vZGUsIGlfc2l6ZSwgdHJ1ZSk7Cj4+Pgo+Pgo+PiBIaSBDaGFvLAo+
Pgo+PiBUaGUgYW5hbHlzaXMgbG9va3MgcmlnaHQgdG8gbWUsIGFuZCB0aGUgY2hhbmdlIGNvdmVy
cyBib3RoIGNhc2VzLgo+IAo+IERhZWhvLCB0aGFua3MgZm9yIHRoZSByZXZpZXchCj4gCj4+Cj4+
IE9uZSB0aG91Z2h0LiAtPndyaXRlX2JlZ2luKCkgb2YgYW4gYXRvbWljIHdyaXRlIHJlc2VydmVz
IGJsb2NrcyBvbmx5IGluIHRoZQo+PiBDT1cgaW5vZGUgKHByZXBhcmVfYXRvbWljX3dyaXRlX2Jl
Z2luKCkgLT4gX19yZXNlcnZlX2RhdGFfYmxvY2soY293X2lub2RlKSksCj4+IGFuZCB3LyA1LzYg
ZjJmc19wcmVhbGxvY2F0ZV9ibG9ja3MoKSBkb2Vzbid0IHRvdWNoIHRoZSBvcmlnaW5hbCBpbm9k
ZQo+PiBlaXRoZXIuIFNvIGEgZmFpbGVkIGF0b21pYyB3cml0ZSBsZWF2ZXMgbm90aGluZyBmb3Ig
ZjJmc190cnVuY2F0ZV9ibG9ja3MoKQo+PiB0byBmcmVlIGluIHRoZSBvcmlnaW5hbCBpbm9kZS4g
VGhlIG9ubHkgdGhpbmcgaXQgY2FuIHN0aWxsIGRvIHRoZXJlIGlzIHRvCj4+IGZyZWUgdGhlIGJs
b2NrcyBwcmVhbGxvY2F0ZWQgdy8gRkFMTE9DX0ZMX0tFRVBfU0laRSwgYW5kIHRoYXQgaXMgYSBj
aGFuZ2UKPj4gdG8gdGhlIG9yaWdpbmFsIGlub2RlIHdoaWNoIGFib3J0IGNhbid0IHJvbGwgYmFj
aywgbGlrZSB0aGUgb25lcyA1LzYgYW5kCj4+IDYvNiByZW1vdmUuCj4+Cj4+IEhvdyBhYm91dCBz
a2lwcGluZyBmMmZzX3RydW5jYXRlX2Jsb2NrcygpIGZvciBhbiBhdG9taWMgZmlsZSBpbnN0ZWFk
PwoKWWVzLCBJIGFncmVlZC4KCj4gCj4gQWN0dWFsbHksIEkga2VwdCBleHRlbmQgdHJ1bmNhdGlv
biBpbnRlbnRpb25hbGx5LCBhcyBJIGludmVzdGlnYXRlZCB0aGF0IFNRTElURSB3Lwo+IGF0b21p
YyB3cml0ZSB3aWxsIGRvIHRoaXMgZHVyaW5nIGNvbW1pdCBwaGFzZSwgSSBkb24ndCB3YW50IHRv
IGJyZWFrIHRoaXMgdG8gY2F1c2UKPiBhbnkgcmVncmVzc2lvbi4KPiAKPiBBbmQgcHJldmlvdXNs
eSwgSSBub3RpY2VkIHRoZSBwb3N0IGVvZiBpc3N1ZSwgYW5kIGZpeGVkIGluIGFub3RoZXIgJ3Bv
c3QgZW9mJyBwYXRjaHNldCwKPiB3aGljaCB3YXMgaW4gbXkgdHJlZSBiZWxvdywgSSBoYXZlIG5v
dCB5ZXQgaGFkIHRpbWUgdG8gc2VuZCB0aGVtIHRvIG1haWxpbmcgbGlzdCwgc29ycnkuCj4gCj4g
aHR0cHM6Ly9naXQua2VybmVsLm9yZy9wdWIvc2NtL2xpbnV4L2tlcm5lbC9naXQvY2hhby9saW51
eC5naXQvY29tbWl0Lz9oPWJ1Z2ZpeC9jb21tb24maWQ9MmVjZjY4MDRkNmI1OGIwMTQwMjI2MGMx
NDAxMTVhNmEzNTdjYTZmNQo+IAo+IFRoYW5rcywKClNvcnJ5LCBwbGVhc2UgaWdub3JlIHRoaXMs
IG15IGJhZCwgcmVwbHkgdG8gd3JvbmcgZW1haWwuIDpQCgpUaGFua3MsCgo+IAo+Pgo+PiBUaGVu
IGl0IG5lZWRzIG5laXRoZXIgb3JpZ2luYWxfaV9zaXplIG5vciB0aGUgcm91bmQgdXAsIGFzCj4+
IHRydW5jYXRlX3BhcnRpYWxfZGF0YV9ibG9jaygpIGlzIG5vdCBjYWxsZWQgYXQgYWxsLiBJdCB3
b3VsZCBiZSBiZXR0ZXIKPj4gdG8gcHV0IDUvNgo+PiBiZWZvcmUgdGhpcyBvbmUgaW4gdGhhdCBj
YXNlLgo+Pgo+PiBUaGFua3MsCj4+Cj4+PiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oCBmaWxlbWFwX2ludmFsaWRhdGVfdW5sb2NrKGlub2RlLT5pX21hcHBpbmcpOwo+Pj4gLS0gCj4+
PiAyLjQ5LjAKPj4+Cj4+Pgo+Pj4KPj4+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCj4+PiBMaW51eC1mMmZzLWRldmVsIG1haWxpbmcgbGlzdAo+Pj4gTGlu
dXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vmb3JnZS5uZXQKPj4+IGh0dHBzOi8vbGlzdHMuc291
cmNlZm9yZ2UubmV0L2xpc3RzL2xpc3RpbmZvL2xpbnV4LWYyZnMtZGV2ZWwKPiAKCgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtZjJmcy1kZXZl
bCBtYWlsaW5nIGxpc3QKTGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vmb3JnZS5uZXQKaHR0
cHM6Ly9saXN0cy5zb3VyY2Vmb3JnZS5uZXQvbGlzdHMvbGlzdGluZm8vbGludXgtZjJmcy1kZXZl
bAo=
