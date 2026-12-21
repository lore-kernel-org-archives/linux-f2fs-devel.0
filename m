Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8EDF606A33F
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 21 Dec 2026 22:00:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bo5oqq5G;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=eeJFtYB8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=nMbHI+Gz;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJewXsTM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:Date:MIME-Version:References:In-Reply-To:To:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4FIQ/Lnv0gcc0kgns45mevOEoVWCG/A/e/ynJMBzRTk=; b=bo5oqq5G4iZ6Jx
	ah2T4/883q4bEt3EmChRBa8AAAvQ/UvHWFhXgKv/WZYzoka5oyQXrl2uuwaXGURwhDSemPsFgapdI
	wcreLJy+rj3YOapwxvQXPp4PbAVjjFRWmYfN67bC8WMzPEfeeqrLofVE+ed//AYTSTPJXILFssNCK
	WzI=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xflQS-000000000J7-1TSN;
	Mon, 21 Dec 2026 22:00:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <sashiko-bot@kernel.org>) id 1xflQR-000000000J1-0CHU
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 22:00:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Date:MIME-Version:Content-Transfer-Encoding:
 Content-Type:References:In-Reply-To:Cc:To:Reply-To:Subject:From:Message-ID:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XkiG5JdJuMceG3UAaz8iINDcDUmjSiydY/GuVxHf2ZA=; b=eeJFtYB8K4z6EYgLFVXkfhs0mT
 QLCl2HxHe31Jv+fagsj4yVTinl9BBZxCLF7zqnlx3qQ/8wdZKNQ2PUKKFMzXLhjc4ZtfRSV93yuY9
 IPgtIuBKr5YTm5RPrTlxRyk06a6ujsFhye3HqjfNn0ftX7fnzktrfUnUAY+8y4lEHMmc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Date:MIME-Version:Content-Transfer-Encoding:Content-Type:References:
 In-Reply-To:Cc:To:Reply-To:Subject:From:Message-ID:Sender:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XkiG5JdJuMceG3UAaz8iINDcDUmjSiydY/GuVxHf2ZA=; b=nMbHI+GzhG/5KunL5fOqu5VRxT
 T11fAZE5DCTF4f/CNH+s8dzdEjgr2TYV5D+QSWatDvWu4Vmm45ViY1xTa0iZuWGk/rjYQmJIjsMiO
 BUjLxBad1IP9fpWV7HYIu0hlSc9Jvs5vqCTuxspna6xFnkehO1UayO3hAgXRvB/KrREQ=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xflQQ-000000007pu-1a7R
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 22:00:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EBF20401D7;
 Mon, 21 Dec 2026 22:00:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E05041F000D9;
 Mon, 21 Dec 2026 22:00:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797890404;
 bh=XkiG5JdJuMceG3UAaz8iINDcDUmjSiydY/GuVxHf2ZA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=AJewXsTMhWQ8wrOGkJZIbQPXGWiG+9johcR3M1QVkCR7mY1k0q2myiDNIXyFc3xKH
 1MBcwblV+J3QfZF/nkDCOz6JnasjZdDJ4NTP1OZ+LihwSEXlPFDzZ+UeijgwEGKXKe
 tCbPUeW5dAPMJFszWeuN9EL28502clLXrEuk23z2OZFxpegOPEylp4NUgQcLvByJLp
 qbw7zSbJSSKVQX5mZsaG7dvNno5A+TZ89z78E1DO0PnrMgmypc3qeinlfdcLBY9vlQ
 D/ujQIQ54PY0E3sJc9QieoHVnm78Jc5lFeuuKYCxiKgTLpNWsjzukxXkh9C3BCvc/a
 uVhcyCYHNsjBA==
Message-ID: <sashiko-outbox-283378@kernel.org>
To: "Andrey Albershteyn via Linux-f2fs-devel"
 <linux-f2fs-devel@lists.sourceforge.net>,
 linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>,
 linux-xfs <linux-xfs@vger.kernel.org>
In-Reply-To: <20261221174645.47242-18-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
 <20261221174645.47242-18-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 22:00:02 +0000
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xflQQ-000000007pu-1a7R
Subject: Re: [f2fs-dev] [PATCH v23 17/27] xfs: use read ioend for fsverity
 data verification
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIHhmczogc2xhYiB1bmRl
cmZsb3cgaW4geGZzX2lvZW5kX3N1Ym1pdF9yZWFkKCkgb24KICB1cHJvYmVzL2ZzdmVyaXR5IHJh
Y2UKLSBbTWVkaXVtXSB4ZnM6IHhmc19mc3Zlcml0eV9leGl0KCkgZGVzdHJveXMgYmlvc2V0IHdp
dGhvdXQgZHJhaW5pbmcKICByZWFkIGlvZW5kcwotLQoKY29tbWl0IGU3MDhiOWVjZDhkYTE1OGFl
NGEwYjhjMmNmMDliNWM0MmViZjBkNzUKQXV0aG9yOiBBbmRyZXkgQWxiZXJzaHRleW4gdmlhIExp
bnV4LWYyZnMtZGV2ZWwgPGxpbnV4LWYyZnMtZGV2ZWxAbGlzdHMuc291cmNlZm9yZ2UubmV0PgoK
eGZzOiB1c2UgcmVhZCBpb2VuZCBmb3IgZnN2ZXJpdHkgZGF0YSB2ZXJpZmljYXRpb24KClRoaXMg
Y29tbWl0IHJvdXRlcyBidWZmZXJlZCBmc3Zlcml0eSBkYXRhIHJlYWRzIHRocm91Z2ggYSBkZWRp
Y2F0ZWQKeGZzX2ZzdmVyaXR5X2Jpb3NldCBhbmQgcmVhZCBpb2VuZHMsIG9mZmxvYWRpbmcgZnN2
ZXJpdHkgdmVyaWZpY2F0aW9uIHRvCnRoZSBmc3Zlcml0eSB3b3JrcXVldWUgb24gY29tcGxldGlv
bi4KCj4gZGlmZiAtLWdpdCBhL2ZzL3hmcy94ZnNfaW9lbmQuYyBiL2ZzL3hmcy94ZnNfaW9lbmQu
Ywo+IGluZGV4IDdmNGE0YTk1YWZlNTAuLjZmZmQ4NmVlMDE5ZmMgMTAwNjQ0Cj4gLS0tIGEvZnMv
eGZzL3hmc19pb2VuZC5jCj4gKysrIGIvZnMveGZzL3hmc19pb2VuZC5jCgpbIC4uLiBdCgo+IEBA
IC0xMzksMTAgKzE4MCwzMSBAQCB4ZnNfaW9lbmRfc3VibWl0X3JlYWQoCj4gIAkJcmV0dXJuOwo+
ICAJfQo+ICAKPiArCS8qCj4gKwkgKiBUaGUgZnN2ZXJpdHkgaW9lbmQgYW5kIGl0cyB2ZXJpZmlj
YXRpb24gd29yayBpdGVtIGFyZSBwYXJ0IG9mIHRoZSBiaW8KPiArCSAqIGFsbG9jYXRpb24uCj4g
KwkgKi8KPiArCWlmIChJU19FTkFCTEVEKENPTkZJR19GU19WRVJJVFkpICYmIHZpICYmCj4gKwkg
ICAgeGZzX2ZzdmVyaXR5X2lzX2ZpbGVfZGF0YShpcCwgaW9lbmQtPmlvX29mZnNldCkpIHsKPiAr
CQlzdHJ1Y3QgeGZzX2ZzdmVyaXR5X2lvZW5kICpmc3ZfaW9lbmQgPQo+ICsJCQkJeGZzX2ZzdmVy
aXR5X2lvZW5kX2Zyb21faW9lbmQoaW9lbmQpOwo+ICsKPiArCQlJTklUX1dPUksoJmZzdl9pb2Vu
ZC0+d29yaywgeGZzX2VuZF9mc3Zlcml0eV9pb19yZWFkKTsKPiArCQlpb2VuZC0+aW9fcHJpdmF0
ZSA9IGZzdl9pb2VuZDsKPiArCX0KCltTZXZlcml0eTogTWVkaXVtXQpDYW4geGZzX2ZzdmVyaXR5
X2lvZW5kX2Zyb21faW9lbmQoKSB1bmRlcmZsb3cgdGhlIHNsYWIgb2JqZWN0IGhlcmUgaWYgdGhl
CmJpbyB3YXMgYWxsb2NhdGVkIGZyb20gaW9tYXBfaW9lbmRfYmlvc2V0IGluc3RlYWQgb2YgeGZz
X2ZzdmVyaXR5X2Jpb3NldD8KCnhmc19pb21hcF9yZWFkX29wcyBhbGxvY2F0ZXMgZnJvbSBpb21h
cF9pb2VuZF9iaW9zZXQgKHdoaWNoIGhhcyBubwpwcmVjZWRpbmcgc3RydWN0IHdvcmtfc3RydWN0
KSwgeWV0IHNoYXJlcyB4ZnNfYmlvX3N1Ym1pdF9yZWFkKCkgYW5kIHBhc3NlcwpjdHgtPnZpIGlu
dG8geGZzX2lvZW5kX3N1Ym1pdF9yZWFkKCkuICBCZWNhdXNlIHhmc19nZXRfaW9tYXBfcmVhZF9v
cHMoKQpjaGVja3MgZnN2ZXJpdHlfYWN0aXZlKCkgYmVmb3JlIGlvbWFwX3JlYWRfZm9saW8oKSBm
ZXRjaGVzIGN0eC0+dmksIGEKY2FsbGVyIGVudGVyaW5nIHhmc192bV9yZWFkX2ZvbGlvKCkgd2l0
aG91dCBtYXBwaW5nLT5pbnZhbGlkYXRlX2xvY2ssIHN1Y2gKYXMgdXByb2JlcyB2aWEgX19jb3B5
X2luc24oKSAtPiByZWFkX21hcHBpbmdfcGFnZSgpLCBjYW4gcmFjZSB3aXRoCkZTX0lPQ19FTkFC
TEVfVkVSSVRZIG9uIGFuIGludGVncml0eS1jYXBhYmxlIGJsb2NrIGRldmljZToKCkNQVTAgKHVw
cm9iZXMgcmVhZF9mb2xpbykgICAgICAgICBDUFUxIChGU19JT0NfRU5BQkxFX1ZFUklUWSkKeGZz
X3ZtX3JlYWRfZm9saW8oKQogIHhmc19nZXRfaW9tYXBfcmVhZF9vcHMoKQogICAgLyogU19WRVJJ
VFkgbm90IHNldCB5ZXQgKi8KICAgIC0+ICZ4ZnNfaW9tYXBfcmVhZF9vcHMKICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIGVuYWJsZV92ZXJpdHkoKQogICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICBmc3Zlcml0eV9zZXRfaW5mbyh2aSkKICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgaW5vZGVfc2V0X2ZsYWdzKC4uLiwgU19WRVJJVFkpCiAgaW9tYXBf
cmVhZF9mb2xpbygpCiAgICBjdHgtPnZpID0gZnN2ZXJpdHlfZ2V0X2luZm8oKQogICAgYmlvX2Fs
bG9jX2Jpb3NldCguLi4sICZpb21hcF9pb2VuZF9iaW9zZXQpCiAgICB4ZnNfYmlvX3N1Ym1pdF9y
ZWFkKCkKICAgICAgeGZzX2lvZW5kX3N1Ym1pdF9yZWFkKCkKICAgICAgICBJTklUX1dPUksoJmZz
dl9pb2VuZC0+d29yaywgLi4uKSAgPC0tIHNsYWIgYnVmZmVyIHVuZGVyZmxvdwoKSU5JVF9XT1JL
KCkgd3JpdGVzIGJlZm9yZSB0aGUgc3RhcnQgb2YgdGhlIGlvbWFwX2lvZW5kX2Jpb3NldCBvYmpl
Y3QsIGFuZAp4ZnNfZW5kX2lvX3JlYWQoKSB0aGVuIGVucXVldWVzIHRoYXQgb3V0LW9mLWJvdW5k
cyB3b3JrX3N0cnVjdCBvbnRvCmZzdmVyaXR5X3JlYWRfd29ya3F1ZXVlLiAgT24gbm9uLWludGVn
cml0eSBibG9jayBkZXZpY2VzLCB0aGUgc2FtZSByYWNlCnBpY2tzIGlvbWFwX2Jpb19yZWFkX29w
cyBhbmQgc2tpcHMgZnN2ZXJpdHlfdmVyaWZ5X2JpbygpIGV2ZW4gYWZ0ZXIKY3R4LT52aSBpcyBu
b24tTlVMTC4KCkdpdmluZyB4ZnNfaW9tYXBfcmVhZF9vcHMgaXRzIG93biBzdWJtaXRfcmVhZCBj
YWxsYmFjayB0aGF0IHBhc3NlcyBOVUxMCmZvciB2aSwgb3IgY2hlY2tpbmcgYmlvLT5iaV9wb29s
ID09ICZ4ZnNfZnN2ZXJpdHlfYmlvc2V0IGhlcmUsIHdvdWxkIGF2b2lkCnRvdWNoaW5nIHN0cnVj
dCB4ZnNfZnN2ZXJpdHlfaW9lbmQgb24gbm9uLWZzdmVyaXR5IGJpb3MuCgpbIC4uLiBdCgo+IGRp
ZmYgLS1naXQgYS9mcy94ZnMveGZzX3N1cGVyLmMgYi9mcy94ZnMveGZzX3N1cGVyLmMKPiBpbmRl
eCAyZjY5OTliNjk0N2U2Li41Mjk1ZmU0YWYzYzkxIDEwMDY0NAo+IC0tLSBhL2ZzL3hmcy94ZnNf
c3VwZXIuYwo+ICsrKyBiL2ZzL3hmcy94ZnNfc3VwZXIuYwoKWyAuLi4gXQoKPiBAQCAtMjc2Myw2
ICsyNzcwLDcgQEAgZXhpdF94ZnNfZnModm9pZCkKPiAgCWZyZWVfcGVyY3B1KHhmc3N0YXRzLnhz
X3N0YXRzKTsKPiAgCXhmc19tcnVfY2FjaGVfdW5pbml0KCk7Cj4gIAl4ZnNfZGVzdHJveV93b3Jr
cXVldWVzKCk7Cj4gKwl4ZnNfZnN2ZXJpdHlfZXhpdCgpOwo+ICAJeGZzX2Rlc3Ryb3lfY2FjaGVz
KCk7Cj4gIAl4ZnNfdXVpZF90YWJsZV9mcmVlKCk7Cj4gIH0KCltTZXZlcml0eTogTWVkaXVtXQpD
YW4geGZzX2ZzdmVyaXR5X2V4aXQoKSBkZXN0cm95IHhmc19mc3Zlcml0eV9iaW9zZXQgd2hpbGUg
YW4gaW4tZmxpZ2h0CmZzdmVyaXR5IHJlYWQgYmlvIGlzIHN0aWxsIGNvbXBsZXRpbmc/Cgp4ZnNf
ZW5kX2ZzdmVyaXR5X2lvX3JlYWQoKSBydW5zIG9uIHRoZSBnbG9iYWwgZnN2ZXJpdHlfcmVhZF93
b3JrcXVldWUgYW5kCmNhbGxzIGlvbWFwX2ZpbmlzaF9pb2VuZHMoKSAtPiAuLi4gLT4gX19pb21h
cF9yZWFkX2VuZF9pbygpLCB3aGljaCB1bmxvY2tzCmV2ZXJ5IGZvbGlvIHZpYSBmb2xpb19lbmRf
cmVhZCgpIGJlZm9yZSBjYWxsaW5nIGJpb19wdXQoYmlvKS4gIE9uY2UgdGhlCmxhc3QgZm9saW8g
aXMgdW5sb2NrZWQsIHVubW91bnQgY2FuIGZpbmlzaCBldmljdGluZyBpbm9kZXMgYW5kIGRyb3Ag
dGhlCm1vZHVsZSByZWZlcmVuY2UgYmVmb3JlIGJpb19wdXQoKSBydW5zOgoKQ1BVMCAoZnN2ZXJp
dHlfcmVhZF93b3JrcXVldWUpICAgIENQVTEgKHVtb3VudCArIHJtbW9kIHhmcykKeGZzX2VuZF9m
c3Zlcml0eV9pb19yZWFkKCkKICBpb21hcF9maW5pc2hfaW9lbmRzKCkKICAgIF9faW9tYXBfcmVh
ZF9lbmRfaW8oKQogICAgICBpb21hcF9maW5pc2hfZm9saW9fcmVhZCgpCiAgICAgICAgZm9saW9f
ZW5kX3JlYWQoKQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgZXZpY3RfaW5vZGVz
KCkKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHhmc191bm1vdW50ZnMoKQogICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgbW9kdWxlX3B1dCgpCiAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICBleGl0X3hmc19mcygpCiAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIHhmc19mc3Zlcml0eV9leGl0KCkKICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICBiaW9zZXRfZXhpdCgmeGZzX2ZzdmVyaXR5X2Jpb3NldCkKICAgICAgYmlv
X3B1dChiaW8pCiAgICAgICAgbWVtcG9vbF9mcmVlKCkgIDwtLSBOVUxMIHBvaW50ZXIgZGVyZWZl
cmVuY2UgLyB1c2UtYWZ0ZXItZnJlZQoKYmlvc2V0X2V4aXQoKSBmcmVlcyBhbmQgTlVMTHMgYmlv
X3Bvb2wuZWxlbWVudHMgd2hpbGUgbGVhdmluZyBtaW5fbnIgc2V0LApzbyBtZW1wb29sX2ZyZWUo
KSBoaXRzIGEgTlVMTCBwb2ludGVyIGRlcmVmZXJlbmNlIChvciBhY2Nlc3NlcyB1bm1hcHBlZAp4
ZnMua28gZGF0YSBhbmQgdGV4dCBvbmNlIHRoZSBtb2R1bGUgaXMgZnJlZWQpLgoKLS0gClNhc2hp
a28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIyMTE3
NDY0NS40NzI0Mi0xLWFhbGJlcnNoQGtlcm5lbC5vcmc/cGFydD0xNwoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LWYyZnMtZGV2ZWwgbWFpbGlu
ZyBsaXN0CkxpbnV4LWYyZnMtZGV2ZWxAbGlzdHMuc291cmNlZm9yZ2UubmV0Cmh0dHBzOi8vbGlz
dHMuc291cmNlZm9yZ2UubmV0L2xpc3RzL2xpc3RpbmZvL2xpbnV4LWYyZnMtZGV2ZWwK
