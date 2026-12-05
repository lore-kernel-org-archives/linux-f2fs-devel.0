Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F292E606A681
	for <linux-f2fs-devel@archiver.kernel.org>; Sat,  5 Dec 2026 07:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZyzZAJtV;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lZu2HAZo;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MsMVkJ0t;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdUFjBbs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Content-Transfer-Encoding:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RSl8LgAOR65iDt9Q+QMDVwkEuGRCMgcJLM+6SCOCrUA=; b=ZyzZAJtVCyt3VL
	7dismNx4NX2OvYlgknP1BBwt3NFpXVc7hykzvobmDbaWeTS+/FqADaMGTNZ503gK8B3v4KtMhHd6O
	JeMd++DCdTazpMEW1zz0X4glRXXhXYgori8+ytaIVuZnyXcgnhdYt39swLZCjFUv8e1K3Nnd6BiLo
	2jk=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZkQT-000000001I6-3pCt;
	Sat, 05 Dec 2026 07:43:21 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xZkQS-000000001Hz-1eMl
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 05 Dec 2026 07:43:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Q8gqQEAnKYJmFVMoZLk72+Q5oF/lN+ujab1yFLEGYB0=; b=lZu2HAZobxu2hp+yFRKTdQHYLn
 Aq58lUKClg6Ue/9hhwDtBvbqXRbppT1f+Gqvz1fnyCfiM4s79bNBdFXa1Rmr1Hv9iwVXKeCdTj/Bh
 +OL/jKep6SSuLDAl2cP+UsiBkABDdYES/XBzCjPfLntvPADzi+EEubvdC/GgmqZVXipo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Q8gqQEAnKYJmFVMoZLk72+Q5oF/lN+ujab1yFLEGYB0=; b=MsMVkJ0tqCwzpOiDoqBrtvPH9f
 8cY5FHFviW82YJR0U5V1tgC6fy4GxOp2XRZJMEdRSmori4afYQFexGCQCLMqqfQ2dyb6ix+zm7A5N
 OTGh8/o/gJ5szGXFC5daK/mRffyImdETzMpStaZRAqPEeUIVeq895KvkkqYh5cxowPFs=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZkQR-000000001JP-05fg
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 05 Dec 2026 07:43:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9E5CE4483C;
 Sat,  5 Dec 2026 07:43:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 189461F0092B;
 Sat,  5 Dec 2026 07:43:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796456593;
 bh=Q8gqQEAnKYJmFVMoZLk72+Q5oF/lN+ujab1yFLEGYB0=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=gdUFjBbsVsKvzRrHzyG0HFJKpGx6w0iz+kS8yNThos0uYYp0uLKlJgdvti1/rRpLS
 K64Rfj7XyTmgEIG2yENP1Zz1bkHEHat60zqzJhnAUjWyX4amv/qt9o27ZuYA6/QeXn
 hshUbq7s6lsJf6bg/KmrUKQSVLx20tA2wWDMvEug7he3nGGZJX+70uc3XqjEP/o2k6
 Y4WuVS0tx6pHgF3yb4fZxtbSCo+RGt+Cy/uQ3kMa+CnJss5udQQfRH4G8P2MAM+SzF
 NTfVKfrgx/R6CKm+J+ZCAcqTcIMN+P0MwPVRr2EprpsxtDymyU6pW7DWV2bSpvN1/7
 06eZUb1bhTx6g==
Message-ID: <54fce779-4920-4ece-b5fa-de97c7713689@kernel.org>
Date: Sat, 5 Dec 2026 15:43:10 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Daeho Jeong <daeho43@gmail.com>
References: <20261201110842.1825797-7-chao@kernel.org>
 <20261201110842.1825797-10-chao@kernel.org>
 <CACOAw_zPhEtLM7B2zdWK=5gEE--qZUjm_uT1bnx1zjQvjwB0ow@mail.gmail.com>
Content-Language: en-US
In-Reply-To: <CACOAw_zPhEtLM7B2zdWK=5gEE--qZUjm_uT1bnx1zjQvjwB0ow@mail.gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZkQR-000000001JP-05fg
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

T24gMTIvNC8yNiAwMjowNywgRGFlaG8gSmVvbmcgd3JvdGU6Cj4gT24gVHVlLCBEZWMgMSwgMjAy
NiBhdCAzOjEw4oCvQU0gQ2hhbyBZdSB2aWEgTGludXgtZjJmcy1kZXZlbAo+IDxsaW51eC1mMmZz
LWRldmVsQGxpc3RzLnNvdXJjZWZvcmdlLm5ldD4gd3JvdGU6Cj4+Cj4+IEZyb206IENoYW8gWXUg
PGNoYW9Aa2VybmVsLm9yZz4KPj4KPj4gV2l0aCBGMkZTX0lPQ19TVEFSVF9BVE9NSUNfUkVQTEFD
RSwgaV9zaXplIG9mIHRoZSBvcmlnaW5hbCBpbm9kZSBpcyBzZXQKPj4gdG8gemVybywgYW5kIHRo
ZSBvbGQgaV9zaXplIGlzIHNhdmVkIGluIGZpLT5vcmlnaW5hbF9pX3NpemUuIElmIGEgbGF0ZXIK
Pj4gd3JpdGUgcGFzdCBpX3NpemUgZmFpbHMgaW4gZjJmc193cml0ZV9iZWdpbigpLCBmMmZzX3dy
aXRlX2ZhaWxlZCgpIHdpbGwKPj4gdHJ1bmNhdGUgYmxvY2tzIG9mIHRoZSBvcmlnaW5hbCBpbm9k
ZSBiZXlvbmQgaV9zaXplLCBpLmUuIGNvbW1pdHRlZCBkYXRhOgo+Pgo+PiBmMmZzX2lvY19zdGFy
dF9hdG9taWNfd3JpdGUodHJ1bmNhdGU9dHJ1ZSkKPj4gICBvcmlnaW5hbF9pX3NpemUgPSA1MTJL
QiwgaV9zaXplID0gMAo+PiBwd3JpdGUoMCwgMTAwMDAwKQo+PiAgIGlfc2l6ZSA9IDEwMDAwMCwg
YmxvY2tzIGFyZSByZXNlcnZlZCBpbiBDT1cgaW5vZGUKPj4gcHdyaXRlKDMwMDAwMCwgNDA5NikK
Pj4gICBmMmZzX3dyaXRlX2JlZ2luCj4+ICAgIGYyZnNfZmlsZW1hcF9nZXRfZm9saW8gICAgICAg
ICAgICAgICAgLUVOT01FTQo+PiAgICBmMmZzX3dyaXRlX2ZhaWxlZChpbm9kZSwgMzA0MDk2KQo+
PiAgICAgZjJmc190cnVuY2F0ZV9ibG9ja3MoaW5vZGUsIDEwMDAwMCkgIGZyZWVzIGNvbW1pdHRl
ZCBibG9ja3MgMjUuLjEyNwo+PiBmMmZzX2lvY19hYm9ydF9hdG9taWNfd3JpdGUKPj4gICBpX3Np
emUgPSBvcmlnaW5hbF9pX3NpemUgKDUxMktCKQo+Pgo+PiBUaGVuLCBhYm9ydGluZyB0aGUgYXRv
bWljIHdyaXRlLCBvciBhIGNyYXNoIGJlZm9yZSBjb21taXQsIGxlYXZlcyBob2xlcwo+PiBpbiB0
aGUgb3JpZ2luYWwgZmlsZSwgb3IgbG9zZXMgdGhlIHdob2xlIGZpbGUgaWYgdGhlIGZhaWxpbmcg
d3JpdGUgY29tZXMKPj4gZmlyc3QsIHdoaWxlIGZzY2suZjJmcyByZXBvcnRzIG5vdGhpbmcuCj4+
Cj4+IFJlcHJvZHVjZXIgKDRLQiBibG9ja3MpOgo+PiAgICB3cml0ZSA1MTJLQiB0byBhIGZpbGUs
IGZzeW5jCj4+ICAgIGlvY3RsKGZkLCBGMkZTX0lPQ19TVEFSVF9BVE9NSUNfUkVQTEFDRSkKPj4g
ICAgcHdyaXRlKGZkLCBidWYsIDEwMDAwMCwgMCkKPj4gICAgcHdyaXRlKGZkLCBidWYsIDQwOTYs
IDMwMDAwMCkgIC0+IC1FTk9NRU0gdy8gRkFVTFRfUEFHRV9HRVQgaW5qZWN0ZWQKPj4gICAgaW9j
dGwoZmQsIEYyRlNfSU9DX0FCT1JUX0FUT01JQ19XUklURSkKPj4KPj4gQmVmb3JlOiAxMDMgb2Yg
MTI4IGJsb2NrcyBhcmUgemVyb2VkLCBhbmQgZnJlZWQgb24gZGlzawo+PiBBZnRlcjogIG9yaWdp
bmFsIGRhdGEgaXMgaW50YWN0Cj4+Cj4+IEZpeCBpdCBieSBuZXZlciB0cnVuY2F0aW5nIGFuIGF0
b21pYyBmaWxlIGJlbG93IG9yaWdpbmFsX2lfc2l6ZSBpbgo+PiBmMmZzX3dyaXRlX2ZhaWxlZCgp
LCBzbyB0aGF0IG9ubHkgYmxvY2tzIHByZWFsbG9jYXRlZCB3Lwo+PiBGQUxMT0NfRkxfS0VFUF9T
SVpFIGJleW9uZCBpdCBhcmUgZnJlZWQsIGFzIGZvciBhIHJlZ3VsYXIgZmlsZS4KPj4KPj4gQWxz
byByb3VuZCBpdCB1cCB0byB0aGUgYmxvY2sgc2l6ZSwgb3RoZXJ3aXNlIHRydW5jYXRlX3BhcnRp
YWxfZGF0YV9ibG9jaygpCj4+IHplcm9lcyBhbmQgZGlydGllcyB0aGUgcGFydGlhbCBibG9jayB2
aWEgdGhlIG9yaWdpbmFsIGlub2RlLCB3aGlsZSB0aGUKPj4gZm9saW8gbWF5IGhvbGQgdW5jb21t
aXR0ZWQgZGF0YSBhbmQgaGF2ZSBsb3N0IGl0cyBhdG9taWMgZmxhZyBhZnRlciBpdAo+PiB3YXMg
d3JpdHRlbiBiYWNrIHRvIHRoZSBDT1cgaW5vZGUsIHRoZW4gdGhlIHVuY29tbWl0dGVkIGRhdGEg
d291bGQgYmUKPj4gd3JpdHRlbiB0byB0aGUgb3JpZ2luYWwgaW5vZGUuCj4+Cj4+IEZvciBub24t
cmVwbGFjZSBhdG9taWMgd3JpdGUsIGlfc2l6ZSBuZXZlciBnb2VzIGJlbG93IG9yaWdpbmFsX2lf
c2l6ZSwKPj4gc28gb25seSB0aGUgcm91bmQgdXAgYXBwbGllcy4gUmVndWxhciBmaWxlcyBhcmUg
bm90IGFmZmVjdGVkLgo+Pgo+PiBGaXhlczogNDFlOGY4NWE3NWZjICgiZjJmczogaW50cm9kdWNl
IEYyRlNfSU9DX1NUQVJUX0FUT01JQ19SRVBMQUNFIikKPj4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5l
bC5vcmcKPj4gQ2M6IERhZWhvIEplb25nIDxkYWVob2plb25nQGdvb2dsZS5jb20+Cj4+IFNpZ25l
ZC1vZmYtYnk6IENoYW8gWXUgPGNoYW9Aa2VybmVsLm9yZz4KPj4gLS0tCj4+ICAgZnMvZjJmcy9k
YXRhLmMgfCAxMSArKysrKysrKysrKwo+PiAgIDEgZmlsZSBjaGFuZ2VkLCAxMSBpbnNlcnRpb25z
KCspCj4+Cj4+IGRpZmYgLS1naXQgYS9mcy9mMmZzL2RhdGEuYyBiL2ZzL2YyZnMvZGF0YS5jCj4+
IGluZGV4IGFlY2VkZDNhNDI5OC4uNWY2YWQzOGMwZGUxIDEwMDY0NAo+PiAtLS0gYS9mcy9mMmZz
L2RhdGEuYwo+PiArKysgYi9mcy9mMmZzL2RhdGEuYwo+PiBAQCAtNTE2OCw2ICs1MTY4LDE3IEBA
IHZvaWQgZjJmc193cml0ZV9mYWlsZWQoc3RydWN0IGlub2RlICppbm9kZSwgbG9mZl90IHRvKQo+
PiAgICAgICAgICAgICAgICAgIGZpbGVtYXBfaW52YWxpZGF0ZV9sb2NrKGlub2RlLT5pX21hcHBp
bmcpOwo+Pgo+PiAgICAgICAgICAgICAgICAgIHRydW5jYXRlX3BhZ2VjYWNoZShpbm9kZSwgaV9z
aXplKTsKPj4gKyAgICAgICAgICAgICAgIC8qCj4+ICsgICAgICAgICAgICAgICAgKiBUaGUgb3Jp
Z2luYWwgaW5vZGUgb2YgYW4gYXRvbWljIGZpbGUgaG9sZHMgY29tbWl0dGVkIGRhdGEKPj4gKyAg
ICAgICAgICAgICAgICAqIGJlbG93IG9yaWdpbmFsX2lfc2l6ZSwgZG9uJ3QgdHJ1bmNhdGUgaXQs
IGFzIGlfc2l6ZSBjYW4gYmUKPj4gKyAgICAgICAgICAgICAgICAqIHNtYWxsZXIgaW4gYXRvbWlj
IHJlcGxhY2UgbW9kZS4gUm91bmQgaXQgdXAgYXMgd2VsbCwgc28gdGhlCj4+ICsgICAgICAgICAg
ICAgICAgKiBwYXJ0aWFsIGJsb2NrLCB3aGljaCBtYXkgaG9sZCB1bmNvbW1pdHRlZCBkYXRhLCB3
b24ndCBiZQo+PiArICAgICAgICAgICAgICAgICogZGlydGllZCB2aWEgdGhlIG9yaWdpbmFsIGlu
b2RlLgo+PiArICAgICAgICAgICAgICAgICovCj4+ICsgICAgICAgICAgICAgICBpZiAoZjJmc19p
c19hdG9taWNfZmlsZShpbm9kZSkpCj4+ICsgICAgICAgICAgICAgICAgICAgICAgIGlfc2l6ZSA9
IHJvdW5kX3VwKG1heF90KGxvZmZfdCwgaV9zaXplLAo+PiArICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgRjJGU19JKGlub2RlKS0+b3JpZ2luYWxfaV9zaXplKSwKPj4gKyAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIEYyRlNfQkxLU0laRShGMkZTX0lf
U0IoaW5vZGUpKSk7Cj4+ICAgICAgICAgICAgICAgICAgZjJmc190cnVuY2F0ZV9ibG9ja3MoaW5v
ZGUsIGlfc2l6ZSwgdHJ1ZSk7Cj4+Cj4gCj4gSGkgQ2hhbywKPiAKPiBUaGUgYW5hbHlzaXMgbG9v
a3MgcmlnaHQgdG8gbWUsIGFuZCB0aGUgY2hhbmdlIGNvdmVycyBib3RoIGNhc2VzLgoKRGFlaG8s
IHRoYW5rcyBmb3IgdGhlIHJldmlldyEKCj4gCj4gT25lIHRob3VnaHQuIC0+d3JpdGVfYmVnaW4o
KSBvZiBhbiBhdG9taWMgd3JpdGUgcmVzZXJ2ZXMgYmxvY2tzIG9ubHkgaW4gdGhlCj4gQ09XIGlu
b2RlIChwcmVwYXJlX2F0b21pY193cml0ZV9iZWdpbigpIC0+IF9fcmVzZXJ2ZV9kYXRhX2Jsb2Nr
KGNvd19pbm9kZSkpLAo+IGFuZCB3LyA1LzYgZjJmc19wcmVhbGxvY2F0ZV9ibG9ja3MoKSBkb2Vz
bid0IHRvdWNoIHRoZSBvcmlnaW5hbCBpbm9kZQo+IGVpdGhlci4gU28gYSBmYWlsZWQgYXRvbWlj
IHdyaXRlIGxlYXZlcyBub3RoaW5nIGZvciBmMmZzX3RydW5jYXRlX2Jsb2NrcygpCj4gdG8gZnJl
ZSBpbiB0aGUgb3JpZ2luYWwgaW5vZGUuIFRoZSBvbmx5IHRoaW5nIGl0IGNhbiBzdGlsbCBkbyB0
aGVyZSBpcyB0bwo+IGZyZWUgdGhlIGJsb2NrcyBwcmVhbGxvY2F0ZWQgdy8gRkFMTE9DX0ZMX0tF
RVBfU0laRSwgYW5kIHRoYXQgaXMgYSBjaGFuZ2UKPiB0byB0aGUgb3JpZ2luYWwgaW5vZGUgd2hp
Y2ggYWJvcnQgY2FuJ3Qgcm9sbCBiYWNrLCBsaWtlIHRoZSBvbmVzIDUvNiBhbmQKPiA2LzYgcmVt
b3ZlLgo+IAo+IEhvdyBhYm91dCBza2lwcGluZyBmMmZzX3RydW5jYXRlX2Jsb2NrcygpIGZvciBh
biBhdG9taWMgZmlsZSBpbnN0ZWFkPwoKQWN0dWFsbHksIEkga2VwdCBleHRlbmQgdHJ1bmNhdGlv
biBpbnRlbnRpb25hbGx5LCBhcyBJIGludmVzdGlnYXRlZCB0aGF0IFNRTElURSB3LwphdG9taWMg
d3JpdGUgd2lsbCBkbyB0aGlzIGR1cmluZyBjb21taXQgcGhhc2UsIEkgZG9uJ3Qgd2FudCB0byBi
cmVhayB0aGlzIHRvIGNhdXNlCmFueSByZWdyZXNzaW9uLgoKQW5kIHByZXZpb3VzbHksIEkgbm90
aWNlZCB0aGUgcG9zdCBlb2YgaXNzdWUsIGFuZCBmaXhlZCBpbiBhbm90aGVyICdwb3N0IGVvZicg
cGF0Y2hzZXQsCndoaWNoIHdhcyBpbiBteSB0cmVlIGJlbG93LCBJIGhhdmUgbm90IHlldCBoYWQg
dGltZSB0byBzZW5kIHRoZW0gdG8gbWFpbGluZyBsaXN0LCBzb3JyeS4KCmh0dHBzOi8vZ2l0Lmtl
cm5lbC5vcmcvcHViL3NjbS9saW51eC9rZXJuZWwvZ2l0L2NoYW8vbGludXguZ2l0L2NvbW1pdC8/
aD1idWdmaXgvY29tbW9uJmlkPTJlY2Y2ODA0ZDZiNThiMDE0MDIyNjBjMTQwMTE1YTZhMzU3Y2E2
ZjUKClRoYW5rcywKCj4gCj4gVGhlbiBpdCBuZWVkcyBuZWl0aGVyIG9yaWdpbmFsX2lfc2l6ZSBu
b3IgdGhlIHJvdW5kIHVwLCBhcwo+IHRydW5jYXRlX3BhcnRpYWxfZGF0YV9ibG9jaygpIGlzIG5v
dCBjYWxsZWQgYXQgYWxsLiBJdCB3b3VsZCBiZSBiZXR0ZXIKPiB0byBwdXQgNS82Cj4gYmVmb3Jl
IHRoaXMgb25lIGluIHRoYXQgY2FzZS4KPiAKPiBUaGFua3MsCj4gCj4+ICAgICAgICAgICAgICAg
ICAgZmlsZW1hcF9pbnZhbGlkYXRlX3VubG9jayhpbm9kZS0+aV9tYXBwaW5nKTsKPj4gLS0KPj4g
Mi40OS4wCj4+Cj4+Cj4+Cj4+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCj4+IExpbnV4LWYyZnMtZGV2ZWwgbWFpbGluZyBsaXN0Cj4+IExpbnV4LWYyZnMt
ZGV2ZWxAbGlzdHMuc291cmNlZm9yZ2UubmV0Cj4+IGh0dHBzOi8vbGlzdHMuc291cmNlZm9yZ2Uu
bmV0L2xpc3RzL2xpc3RpbmZvL2xpbnV4LWYyZnMtZGV2ZWwKCgoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtZjJmcy1kZXZlbCBtYWlsaW5nIGxp
c3QKTGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vmb3JnZS5uZXQKaHR0cHM6Ly9saXN0cy5z
b3VyY2Vmb3JnZS5uZXQvbGlzdHMvbGlzdGluZm8vbGludXgtZjJmcy1kZXZlbAo=
