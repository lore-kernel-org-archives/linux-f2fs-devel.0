Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C46A5606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 21 Dec 2026 21:47:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Hb07uN6F;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hiSFQjk9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=A+X+Uq2+;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlFxGf1Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:Date:MIME-Version:References:In-Reply-To:To:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JeafywaEWPreSk6Y1IZfPnJ6P2tGUWmCbnh+7kUZqSg=; b=Hb07uN6FJ3BDh5
	A8lKvq2c/pGvOJHzdqxYD+XxrOnW0O0xhfJMkq2/DNcU9YBfiKuDPaCHLhG1po2pBm6u9s33d3o0t
	qh84jw++ZBK1GHQeSjRH8GOXkrla6YypAgyK1HjjXleHRwHkMbjsm04y711r1QJHd/5DEcBXVumpu
	22Y=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xflEE-000000000MJ-3HKT;
	Mon, 21 Dec 2026 21:47:34 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <sashiko-bot@kernel.org>) id 1xflED-000000000MD-46rx
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 21:47:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Date:MIME-Version:Content-Transfer-Encoding:
 Content-Type:References:In-Reply-To:Cc:To:Reply-To:Subject:From:Message-ID:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=DzQjgI5azMgs9Qyb8/5l9emwNdriZi0sBS4clcu7HlA=; b=hiSFQjk9ER/A9cfp62Q7ClBNNo
 GSoL7sZB5/pKSYeKfrQAMhFVsWFxZUikYF9LlkIzMDrkNOOEXksjlzZwOslY96ngk1YcwWmCOlkkl
 TRXatMgs8Yy/nn6T+Dpv2/Hc+uQ9e6msCmYHYgxSZhics4D7+ztIfhxlUnh77uzy5A0w=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Date:MIME-Version:Content-Transfer-Encoding:Content-Type:References:
 In-Reply-To:Cc:To:Reply-To:Subject:From:Message-ID:Sender:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=DzQjgI5azMgs9Qyb8/5l9emwNdriZi0sBS4clcu7HlA=; b=A+X+Uq2+8INsqcNtYBETx5YsQC
 McXdSvaQdZ0npFHs0gGqLZk8AlVTD4K1F3O45XwWLyn5f0Hr4c7GfE/1Ao7xeKWd+jQjAz9wzjjmv
 KYrwDpc9HDm/udvJMVghZgynbz2d4gU8K9qewcAgWolq4G5Ai1PXRWtCWXVQ/57icArE=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xflEB-000000007fW-18xd
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 21:47:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9AA0B600C8;
 Mon, 21 Dec 2026 21:47:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE5051F000D9;
 Mon, 21 Dec 2026 21:47:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797889645;
 bh=DzQjgI5azMgs9Qyb8/5l9emwNdriZi0sBS4clcu7HlA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=RlFxGf1Zi1o2+vyXBD0qwcGrjulCt8rFz0H2/+OBE9VfvnjatjI9M8nl/LFWn+Qtg
 FlsSQ3ZJIdUA2/jlW8r2WuDdw2ZBpMRVQEY5BgM274vOjAijvw0D30hpOQysAuVTtW
 wVY6P+P1+qfABnzmSYd2cNvMEV3M88njQHkm97bVclevqp2c8G0HDmTKONYvaVtRp7
 gp3IAYCfXIWh1VGWXhEYU85V8o3JJWa0xiIM9XoR9mzD5VW7Ipo5N1jIrPbE1fff7/
 JCG4VyrUg0OuppphTE1d+eYYCTau2Hjs/xhWUCXHvowLLkdIqf/+R4MblJifez86Ld
 I2Ee0mYOAGLdA==
Message-ID: <sashiko-outbox-283362@kernel.org>
To: "Andrey Albershteyn via Linux-f2fs-devel"
 <linux-f2fs-devel@lists.sourceforge.net>,
 linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>,
 linux-xfs <linux-xfs@vger.kernel.org>
In-Reply-To: <20261221174645.47242-17-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
 <20261221174645.47242-17-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 21:47:24 +0000
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xflEB-000000007fW-18xd
Subject: Re: [f2fs-dev] [PATCH v23 16/27] xfs: handle fsverity I/O in
 write/read path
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10geGZzOiBsb2NrbGVzcyBmc3Zl
cml0eSBmbGFnIGNoZWNrIG9yZGVyaW5nIHJhY2UgaW4KICB4ZnNfcmVwb3J0X2Rpb2FsaWduKCkK
LS0KCmNvbW1pdCAxZTA5MDY1MTI0NjZmMThmMmQ3ZGNlY2QzNWI4NzhjYWJjMjM1YWZiCkF1dGhv
cjogQW5kcmV5IEFsYmVyc2h0ZXluIHZpYSBMaW51eC1mMmZzLWRldmVsIDxsaW51eC1mMmZzLWRl
dmVsQGxpc3RzLnNvdXJjZWZvcmdlLm5ldD4KCnhmczogaGFuZGxlIGZzdmVyaXR5IEkvTyBpbiB3
cml0ZS9yZWFkIHBhdGgKClRoaXMgY29tbWl0IGFkZHMgaGVscGVycyB0byBpZGVudGlmeSBmcy12
ZXJpdHkgbWV0YWRhdGEgb2Zmc2V0cyBhbmQgc2V0cwpJT01BUF9GX0ZTVkVSSVRZIGluIHhmc19i
bWJ0X3RvX2lvbWFwKCkgc28gaW9tYXAgaGFuZGxlcyBmcy12ZXJpdHkgbWV0YWRhdGEKcmVhZHMg
YW5kIHNraXBzIHNpemUgdXBkYXRlcyBvbiBtZXRhZGF0YSB3cml0ZXMuICBJdCBhbHNvIHVwZGF0
ZXMKeGZzX2lvZW5kX2lzX2FwcGVuZCgpIHRvIHJldHVybiBmYWxzZSBmb3IgZnMtdmVyaXR5IG1l
dGFkYXRhIEkvTy4KCj4gZGlmZiAtLWdpdCBhL2ZzL3hmcy94ZnNfZnN2ZXJpdHkuYyBiL2ZzL3hm
cy94ZnNfZnN2ZXJpdHkuYwo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAwMDAwMDAw
MDAwMC4uYzdlMzBlNGNlMGFjMQo+IC0tLSAvZGV2L251bGwKPiArKysgYi9mcy94ZnMveGZzX2Zz
dmVyaXR5LmMKClsgLi4uIF0KCj4gK2Jvb2wKPiAreGZzX2ZzdmVyaXR5X2lzX21ldGFkYXRhKAo+
ICsJc3RydWN0IHhmc19pbm9kZQkqaXAsCj4gKwlsb2ZmX3QJCQlvZmZzZXQpCj4gK3sKPiArCXN0
cnVjdCBpbm9kZQkJKmlub2RlID0gVkZTX0koaXApOwo+ICsKPiArCWlmICghKGZzdmVyaXR5X2Fj
dGl2ZShpbm9kZSkgfHwgZnN2ZXJpdHlfaXNfYnVpbGRpbmcoaW5vZGUpKSkKPiArCQlyZXR1cm4g
ZmFsc2U7CgpbU2V2ZXJpdHk6IExvd10KQ2FuIHRoZSBsb2NrbGVzcyBmc3Zlcml0eV9hY3RpdmUo
KSB8fCBmc3Zlcml0eV9pc19idWlsZGluZygpIGNoZWNrIGluCnhmc19yZXBvcnRfZGlvYWxpZ24o
KSByYWNlIHdpdGggRlNfSU9DX0VOQUJMRV9WRVJJVFkgY29tcGxldGlvbiBhbmQgcmVwb3J0Cm5v
bi16ZXJvIERJTyBhbGlnbm1lbnQgb24gYW4gZnMtdmVyaXR5IGZpbGU/CgpJbiBjb21taXQgInhm
czogZG9uJ3QgcmVwb3J0IGRpb19tZW1fYWxpZ24gYW5kIGRpb19vZmZzZXRfYWxpZ24gZm9yIGZz
dmVyaXR5CmZpbGVzIiwgeGZzX3JlcG9ydF9kaW9hbGlnbigpIGNoZWNrcyBTX1ZFUklUWSBiZWZv
cmUgSV9WRVJJVFlfQlVJTERJTkcKd2l0aG91dCBob2xkaW5nIGlub2RlLT5pX3J3c2VtLCBYRlNf
TU1BUExPQ0ssIG9yIGlub2RlLT5pX2xvY2s6Cgpmcy94ZnMveGZzX2lvcHMuYzp4ZnNfcmVwb3J0
X2Rpb2FsaWduKCkgewogICAgLi4uCglpZiAoZnN2ZXJpdHlfYWN0aXZlKFZGU19JKGlwKSkgfHwg
ZnN2ZXJpdHlfaXNfYnVpbGRpbmcoVkZTX0koaXApKSkKCQlyZXR1cm47CiAgICAuLi4KfQoKZW5h
YmxlX3Zlcml0eSgpIHRyYW5zaXRpb25zIHRob3NlIGZsYWdzIGluIHRoZSBvcHBvc2l0ZSBvcmRl
ciwgc2V0dGluZwpTX1ZFUklUWSBpbnNpZGUgZW5kX2VuYWJsZV92ZXJpdHkoKSBiZWZvcmUgY2xl
YXJpbmcgSV9WRVJJVFlfQlVJTERJTkcgdW5kZXIKaW5vZGUtPmlfbG9jazoKCkNQVTAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICBDUFUxCnhmc192bl9nZXRhdHRyKCkKICB4ZnNfcmVwb3J0
X2Rpb2FsaWduKCkKICAgIGZzdmVyaXR5X2FjdGl2ZSgpIC0+IGZhbHNlCiAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICBlbmFibGVfdmVyaXR5KCkKICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgZW5kX2VuYWJsZV92ZXJpdHkoKQogICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIGlub2RlX3NldF9mbGFncyguLi4sIFNfVkVSSVRZKQogICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICBzcGluX2xvY2soJmlub2RlLT5pX2xvY2spCiAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGlub2RlX3N0YXRlX2NsZWFyKElfVkVSSVRZ
X0JVSUxESU5HKQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzcGluX3VubG9j
aygmaW5vZGUtPmlfbG9jaykKICAgIGZzdmVyaXR5X2lzX2J1aWxkaW5nKCkgLT4gZmFsc2UKICAg
IHN0YXQtPmRpb19tZW1fYWxpZ24gPSAuLi4gICAgIDwtLSBub24temVybyBESU8gYWxpZ25tZW50
IHJlcG9ydGVkCgpBIGNvbmN1cnJlbnQgc3RhdHgoMikgcmVxdWVzdGluZyBTVEFUWF9ESU9BTElH
TiBvciBTVEFUWF9ESU9fUkVBRF9BTElHTgpkdXJpbmcgdGhpcyBoYW5kb2ZmIGNhbiB0cmFuc2ll
bnRseSByZXR1cm4gbm9uLXplcm8gZGlvX21lbV9hbGlnbiBhbmQKZGlvX29mZnNldF9hbGlnbiBl
dmVuIHRob3VnaCBkaXJlY3QgSS9PIGlzIG5vdCBzdXBwb3J0ZWQgb24gZnMtdmVyaXR5IGZpbGVz
LgpDaGVja2luZyBmc3Zlcml0eV9pc19idWlsZGluZygpIGZpcnN0IGZvbGxvd2VkIGJ5IHNtcF9y
bWIoKSBhbmQKZnN2ZXJpdHlfYWN0aXZlKCkgd291bGQgY2xvc2UgdGhpcyB3aW5kb3cuCgotLSAK
U2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYx
MjIxMTc0NjQ1LjQ3MjQyLTEtYWFsYmVyc2hAa2VybmVsLm9yZz9wYXJ0PTE2CgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtZjJmcy1kZXZlbCBt
YWlsaW5nIGxpc3QKTGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vmb3JnZS5uZXQKaHR0cHM6
Ly9saXN0cy5zb3VyY2Vmb3JnZS5uZXQvbGlzdHMvbGlzdGluZm8vbGludXgtZjJmcy1kZXZlbAo=
