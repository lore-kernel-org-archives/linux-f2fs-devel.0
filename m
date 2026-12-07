Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E247606A31C
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=nT+dT33C;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IHeK70Zd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=UteIjOpn;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lrGQ7e5J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive
	:List-Unsubscribe:List-Id:Subject:Date:References:In-Reply-To:To:Message-ID:
	Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=OoGcZt8nWpKfE98WZldXcVL1lxu/cAnHX22u1/vJNfM=; b=nT+dT33CC3YWGQ/tzN94z2KV/r
	zz5W3aKRrA4gZ3x9Vli/DYv7r24WoHIzdtI8UWBoc08jqL1PzX5KnjdXsF8InbFg65iFdHsZeThi2
	bLEChy3nSq2HXCw1ueFMGYCw89YGbUO/ECyX+AnrN2psXuyNamRiaMIjGK5DeqhkXdCU=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaeXZ-0000000081D-1pCP;
	Mon, 07 Dec 2026 19:38:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <sashiko-bot@kernel.org>) id 1xaeXY-00000000812-2FYu
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 19:38:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Date:Content-Transfer-Encoding:Content-Type:
 References:In-Reply-To:Cc:To:Reply-To:Subject:From:Message-ID:Sender:
 MIME-Version:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
 List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
 List-Archive; bh=fzsf734nQDz/jQphtGloMAEOUqc+DkJQlF33PoP+HKc=; b=IHeK70Zd65xp
 NSLam1ayFk9SaBZIlQfn5BnfHLt8xyUHoIlxpg1pDf2mVXqkDSRCpvzaoZHrUDgpuZwVCzoo7wG9B
 edjpEpeRrOlc4uBDsBdzo3IwenFg9f02jfy2UzmZXtTZ0GXO489FpMWqQTAwKCEFmz/QVru+jJevd
 cCtmE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Date:Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:
 Reply-To:Subject:From:Message-ID:Sender:MIME-Version:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fzsf734nQDz/jQphtGloMAEOUqc+DkJQlF33PoP+HKc=; b=UteIjOpn5OtJAlScY6yFoW7iOP
 dfZdTF6U9osTt8Id7Gk0YeXL7Mtnk6xCRarr89JwInRHBGApeJJWG/bsRWiSVJDWEEIFookvt38cL
 +2DhF1SYc4EJAnRTc1RR2zXe8govcrVY84rFYXJm134p+MT1s6LVZ/dIUB7+hSsuq2ME=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaeXW-000000006oM-3lSE
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 19:38:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8325F455EC;
 Mon,  7 Dec 2026 19:38:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDE021F00A07;
 Mon,  7 Dec 2026 19:38:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796672297;
 bh=fzsf734nQDz/jQphtGloMAEOUqc+DkJQlF33PoP+HKc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=lrGQ7e5JJ3kTMBaJ2XHLf0mVMnMS8Ud9fVICVUqPZkeJeIdhJ6y2aHTpvWxKNwM6u
 RNY4prmNumzp5z0lkXxhClCzZsD40lke0LeI/tslUK+4sYUj/nLyT6ro7c8NM+jKAd
 7jdUv/GX7GuACpv9LAq2FRD96bbMwkBYw67H4mMVU4VOg46ZBnwXhViI3aUrPm1DTQ
 B3TLitk04uGAsGxGjLinl03pZe6ZQSn28W8JIST7pMElRWY+TVq3f98thO6wu2jd/5
 J5csDkIVxdX5bDK0vZpv0yvkeDvtUVUc0fRfrzD+u8QVCkv0v+J4nDZBKoO+A+bKjp
 pEFJRm48VOkNw==
Message-ID: <sashiko-outbox-254906@kernel.org>
To: "Andrey Albershteyn via Linux-f2fs-devel"
 <linux-f2fs-devel@lists.sourceforge.net>,
 linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
In-Reply-To: <20261207171031.147822-9-aalbersh@kernel.org>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-9-aalbersh@kernel.org>
Date: Mon, 07 Dec 2026 19:38:16 +0000
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaeXW-000000006oM-3lSE
Subject: Re: [f2fs-dev] [PATCH v21 08/23] xfs: introduce fsverity on-disk
 changes
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: sashiko-bot--- via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: sashiko-reviews@lists.linux.dev
Cc: sashiko-bot@kernel.org, tytso@mit.edu,
 Andrey Albershteyn <aalbersh@kernel.org>,
 Christian Brauner <brauner@kernel.org>, david@fromorbit.com, dsterba@suse.cz
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIHhmczogeGZzX2RpZmxhZ3Nf
dG9faWZsYWdzKCkgbm9uLWF0b21pY2FsbHkgY2xlYXJzIFNfVkVSSVRZIG9uCiAgbGl2ZSBpbm9k
ZXMKLS0KCmNvbW1pdCBiMmYxZTE2MjNlM2FiMzc4YThiYzNiMWRlMTRkOTk0ZWIzY2E4ZjY1CkF1
dGhvcjogQW5kcmV5IEFsYmVyc2h0ZXluIHZpYSBMaW51eC1mMmZzLWRldmVsIDxsaW51eC1mMmZz
LWRldmVsQGxpc3RzLnNvdXJjZWZvcmdlLm5ldD4KCnhmczogaW50cm9kdWNlIGZzdmVyaXR5IG9u
LWRpc2sgY2hhbmdlcwoKVGhpcyBjb21taXQgYWRkcyB0aGUgWEZTX0RJRkxBRzJfVkVSSVRZIGlu
b2RlIGZsYWcsIHRoZQpYRlNfU0JfRkVBVF9ST19DT01QQVRfVkVSSVRZIHN1cGVyYmxvY2sgZmVh
dHVyZSBiaXQsIGFuZCB0aGUgY29ycmVzcG9uZGluZwppbm9kZSB2ZXJpZmljYXRpb24gYW5kIGZs
YWcgY29udmVyc2lvbiB3aXJpbmcgZm9yIGZzLXZlcml0eS4KClsgLi4uIF0KCj4gZGlmZiAtLWdp
dCBhL2ZzL3hmcy94ZnNfaW9wcy5jIGIvZnMveGZzL3hmc19pb3BzLmMKPiBpbmRleCBlMDRiN2Q5
ZDIxMmQ4Li44YzJjMDZjYWRmNzAzIDEwMDY0NAo+IC0tLSBhL2ZzL3hmcy94ZnNfaW9wcy5jCj4g
KysrIGIvZnMveGZzL3hmc19pb3BzLmMKPiBAQCAtMTQxOSwxMiArMTQxOSwxNSBAQCB4ZnNfZGlm
bGFnc190b19pZmxhZ3MoCj4gIAkJZmxhZ3MgfD0gU19OT0FUSU1FOwo+ICAJaWYgKGluaXQgJiYg
eGZzX2lub2RlX3Nob3VsZF9lbmFibGVfZGF4KGlwKSkKPiAgCQlmbGFncyB8PSBTX0RBWDsKPiAr
CWlmICh4ZmxhZ3MgJiBGU19YRkxBR19WRVJJVFkpCj4gKwkJZmxhZ3MgfD0gU19WRVJJVFk7Cj4g
IAo+ICAJLyoKPiAgCSAqIFNfREFYIGNhbiBvbmx5IGJlIHNldCBkdXJpbmcgaW5vZGUgaW5pdGlh
bGl6YXRpb24gYW5kIGlzIG5ldmVyIHNldCBieQo+ICAJICogdGhlIFZGUywgc28gd2UgY2Fubm90
IG1hc2sgb2ZmIFNfREFYIGluIGlfZmxhZ3MuCj4gIAkgKi8KPiAtCWlub2RlLT5pX2ZsYWdzICY9
IH4oU19JTU1VVEFCTEUgfCBTX0FQUEVORCB8IFNfU1lOQyB8IFNfTk9BVElNRSk7Cj4gKwlpbm9k
ZS0+aV9mbGFncyAmPQo+ICsJCX4oU19JTU1VVEFCTEUgfCBTX0FQUEVORCB8IFNfU1lOQyB8IFNf
Tk9BVElNRSB8IFNfVkVSSVRZKTsKPiAgCWlub2RlLT5pX2ZsYWdzIHw9IGZsYWdzOwo+ICB9Cgpb
U2V2ZXJpdHk6IEhpZ2hdCkNhbiBjbGVhcmluZyBTX1ZFUklUWSBpbiBpbm9kZS0+aV9mbGFncyBi
ZWZvcmUgcmUtc2V0dGluZyBpdCBvcGVuIGEgd2luZG93CndoZXJlIGNvbmN1cnJlbnQgcmVhZGVy
cyBvYnNlcnZlIElTX1ZFUklUWShpbm9kZSkgYXMgZmFsc2Ugb24gYSBsaXZlIHZlcml0eQppbm9k
ZT8KCkFuIHVucHJpdmlsZWdlZCBmaWxlIG93bmVyIGNhbiBpbnZva2UgRlNfSU9DX1NFVEZMQUdT
IG9uIGEgdmVyaXR5LWVuYWJsZWQKZmlsZSwgcmVhY2hpbmcgeGZzX2RpZmxhZ3NfdG9faWZsYWdz
KGlwLCBmYWxzZSkgd2hpbGUgb3BlbigpIGNoZWNrcwpJU19WRVJJVFkoaW5vZGUpIHdpdGhvdXQg
aG9sZGluZyB0aGUgaW5vZGUgbG9jazoKCkNQVTAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICBDUFUxCnhmc19maWxlYXR0cl9zZXQoKQogIHhmc19pb2N0bF9zZXRhdHRyX3hmbGFncygp
CiAgICB4ZnNfZGlmbGFnc190b19pZmxhZ3MoLi4uLCBmYWxzZSkKICAgICAgaW5vZGUtPmlfZmxh
Z3MgJj0gfiguLi4gfCBTX1ZFUklUWSkKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIGRvX2RlbnRyeV9vcGVuKE9fV1JPTkxZKQogICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICB4ZnNfZmlsZV9vcGVuKCkKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICBmc3Zlcml0eV9maWxlX29wZW4oKQogICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgSVNfVkVSSVRZKGlub2RlKSA9PSAwCiAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIDwtLSBieXBhc3NlcyAtRVBFUk0KICAgICAgaW5v
ZGUtPmlfZmxhZ3MgfD0gZmxhZ3MKCkEgcmFjaW5nIG9wZW4oT19XUk9OTFkpIGNhbiBvYnNlcnZl
IFNfVkVSSVRZIHRyYW5zaWVudGx5IGNsZWFyZWQgYW5kIG9idGFpbiBhCndyaXRhYmxlIGZpbGUg
ZGVzY3JpcHRvciB0byBhIHNlYWxlZCB2ZXJpdHkgZmlsZS4gIEluIGFkZGl0aW9uLCBwbGFpbgpy
ZWFkLW1vZGlmeS13cml0ZSB1cGRhdGVzIHRvIGlub2RlLT5pX2ZsYWdzIG9taXQgdGhlIGF0b21p
YyB0cnlfY21weGNoZwpiYXJyaWVyIGluIHNldF9tYXNrX2JpdHMoKSB0aGF0IGZzdmVyaXR5X2Fj
dGl2ZSgpJ3Mgc21wX21iKCkgcGFpcnMgd2l0aC4KClVwZGF0aW5nIGlub2RlLT5pX2ZsYWdzIHZp
YSBpbm9kZV9zZXRfZmxhZ3MoKSBhbmQgbGVhdmluZyBTX1ZFUklUWSBvdXQgb2YgdGhlCmNsZWFy
IG1hc2sgKGxpa2UgU19EQVgpIHdvdWxkIHByZXZlbnQgdGhlIHRyYW5zaWVudCBjbGVhciBhbmQg
cHJlc2VydmUgdGhlCnJlcXVpcmVkIG9yZGVyaW5nLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3
IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwNzE3MTAzMS4xNDc4MjItMS1h
YWxiZXJzaEBrZXJuZWwub3JnP3BhcnQ9OAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkxpbnV4LWYyZnMtZGV2ZWwgbWFpbGluZyBsaXN0CkxpbnV4LWYy
ZnMtZGV2ZWxAbGlzdHMuc291cmNlZm9yZ2UubmV0Cmh0dHBzOi8vbGlzdHMuc291cmNlZm9yZ2Uu
bmV0L2xpc3RzL2xpc3RpbmZvL2xpbnV4LWYyZnMtZGV2ZWwK
