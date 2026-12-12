Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25653606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 12 Dec 2026 07:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=JQ0ahcVr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=On+OkqZJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jrq5HNJ+;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hE2ZCRU3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:To:Date:Sender:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mFCfuOcLPJCUg0TQNZhZn8YgGMZQIjO7WKb7psBXsDU=; b=JQ0ahcVrLylyQFv2ln8qy3J4or
	NTx4D1SSzo/2vucdozeRsZMwzclVQUHYoOpCv5UVOib1xImurY5u/LHn8LIIKaBN8HDpWqBTFQ5xS
	zgEkx4aBXcqETFPpWqwuDQ6B7tm+Xyq6btHJ2Fr8Xo71fo8qOFBOY9Z/iSDQJh2cgZz4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcH5l-0000000079W-2k3X;
	Sat, 12 Dec 2026 07:00:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <jaegeuk@kernel.org>) id 1xcH5c-0000000079J-1hRD
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 07:00:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:MIME-Version
 :References:In-Reply-To:Message-ID:Subject:To:From:Date:Sender:Reply-To:Cc:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=IMmD7CgdKa0Er83G+GQ6qHqoT+oesAXLLfbBBjbFFv8=; b=On+OkqZJ42660ReCPlcBYfjs6d
 8xeSLzYcaLOtd4rBfVnPA+k5RCFMelGq8ddGPt2/PLsbr5vhWARF15fTt3ybMAMhcdH1SMty6y9ge
 tNvfv2J6y2Ed+L6jT4PyAR2wHlDcYmqpZQs/ebEOygLvW130nuZMULv28CvmpFHd5daA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:References:
 In-Reply-To:Message-ID:Subject:To:From:Date:Sender:Reply-To:Cc:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=IMmD7CgdKa0Er83G+GQ6qHqoT+oesAXLLfbBBjbFFv8=; b=jrq5HNJ+fzvae5OSq8KlyTQ6Oq
 1ACBYchwGC+qwQqZv7bFYHn/SUq4Hjy0/H/bO48tzT/7r1QQLT0DXy2HPG3FzKl/rFqst61o5/3iH
 MLm0usJJxH/tzyP5lkkSMpkL2/EyGM9I/6bRujxSxaBQNb3CW2bOubZq7AHb8o2HjnEA=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcH5Y-0000000063o-0XeS
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 07:00:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B83C943ECF
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sat, 12 Dec 2026 07:00:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E6981F01562
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sat, 12 Dec 2026 07:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797058806;
 bh=IMmD7CgdKa0Er83G+GQ6qHqoT+oesAXLLfbBBjbFFv8=;
 h=Date:From:To:Subject:In-Reply-To:References;
 b=hE2ZCRU3GLLRSm/pNSatzNNOccfZVGTceyBPlAlIeVP7PEbixaUGEyZERs/N6Y3tQ
 slZ31QchxVFUGMTb/ZM92hxZt+ZYgxZnB1YEyOItETZG8StSTg08/A9kcPbDAUIJTH
 I46zSe/y0voWNPzI68oZoBVdhQmYtw7NsD20TGSIkbywrx09ZaM1OAAFFAauv5kQ87
 wFH6onvQ7d1FCIdXjxRicMqBYqkdv9EuJfpC3EED/FCz5p5M1uIuxPjjENz9pcV6bi
 q+9Uo5Ba+iwnz4KMPow7/FropXN8p5ru16nv2Dbbj72GxkxZ028oKMCqqAna7CPi+C
 0GqWmL74M/mkw==
Date: Sat, 12 Dec 2026 07:00:05 +0000
To: "Jaegeuk Kim via Linux-f2fs-devel" <linux-f2fs-devel@lists.sourceforge.net>
Message-ID: <20261212070005.efb6202a4eff7370@kernel.org>
In-Reply-To: <20261210172136.1317183-1-jaegeuk@kernel.org>
References: <20261210172136.1317183-1-jaegeuk@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Routine-Desk/1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xcH5Y-0000000063o-0XeS
Subject: Re: [f2fs-dev] [PATCH] fix build error on build (linux-mingw64-gcc)
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Jaegeuk Kim via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Jaegeuk Kim <jaegeuk@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGVzdC4KUmV2aWV3ZWQtYnk6IEphZWdldWsgS2ltIDxqYWVnZXVrQGtlcm5lbC5vcmc+CgpPbiAy
MDI2LTEyLTEwLCBKYWVnZXVrIEtpbSB2aWEgTGludXgtZjJmcy1kZXZlbCB3cm90ZToKPiBtb3Vu
dC5jOiBJbiBmdW5jdGlvbiDigJhmMmZzX2Vhcmx5X2luaXRfbmlkX2JpdG1hcOKAmToKPiBtb3Vu
dC5jOjE2OTI6MjQ6IGVycm9yOiB1bmtub3duIGNvbnZlcnNpb24gdHlwZSBjaGFyYWN0ZXIg4oCY
euKAmSBpbiBmb3JtYXQgWy1XZXJyb3I9Zm9ybWF0PV0KPiAgMTY5MiB8ICAgICAgICAgICAgICAg
ICBNU0coMCwgIlx0RXJyb3I6IGYyZnNfaW5pdF9uaWRfYml0bWFwIHRydW5jYXRlIG5fbmF0cygl
dSkgdG8gIgo+ICAgICAgIHwgICAgICAgICAgICAgICAgICAgICAgICBefn5+fn5+fn5+fn5+fn5+
fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+Cj4gLi4vaW5jbHVkZS9mMmZz
X2ZzLmg6Mjg5OjMyOiBub3RlOiBpbiBkZWZpbml0aW9uIG9mIG1hY3JvIOKAmE1TR+KAmQo+ICAg
Mjg5IHwgICAgICAgICAgICAgICAgICAgICAgICAgcHJpbnRmKGZtdCwgIyNfX1ZBX0FSR1NfXyk7
ICAgICAgICAgICAgICAgICAgICAgXAo+ICAgICAgIHwgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIF5+fgo+IG1vdW50LmM6MTY5MjoyNDogZXJyb3I6IHRvbyBtYW55IGFyZ3VtZW50cyBm
b3IgZm9ybWF0IFstV2Vycm9yPWZvcm1hdC1leHRyYS1hcmdzXQo+ICAxNjkyIHwgICAgICAgICAg
ICAgICAgIE1TRygwLCAiXHRFcnJvcjogZjJmc19pbml0X25pZF9iaXRtYXAgdHJ1bmNhdGUgbl9u
YXRzKCV1KSB0byAiCj4gICAgICAgfCAgICAgICAgICAgICAgICAgICAgICAgIF5+fn5+fn5+fn5+
fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn4KPiAuLi9pbmNsdWRl
L2YyZnNfZnMuaDoyODk6MzI6IG5vdGU6IGluIGRlZmluaXRpb24gb2YgbWFjcm8g4oCYTVNH4oCZ
Cj4gICAyODkgfCAgICAgICAgICAgICAgICAgICAgICAgICBwcmludGYoZm10LCAjI19fVkFfQVJH
U19fKTsgICAgICAgICAgICAgICAgICAgICBcCj4gICAgICAgfCAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgXn5+Cj4gbW91bnQuYzogSW4gZnVuY3Rpb24g4oCYYnVpbGRfc2l0X2VudHJp
ZXPigJk6Cj4gbW91bnQuYzoyNjk5OjI0OiBlcnJvcjogdW5rbm93biBjb252ZXJzaW9uIHR5cGUg
Y2hhcmFjdGVyIOKAmHrigJkgaW4gZm9ybWF0IFstV2Vycm9yPWZvcm1hdD1dCj4gIDI2OTkgfCAg
ICAgICAgICAgICAgICAgTVNHKDAsICJcdEVycm9yOiBidWlsZF9zaXRfZW50cmllcyB0cnVuY2F0
ZSBuX3NpdHMoJXUpIHRvICIKPiAgICAgICB8ICAgICAgICAgICAgICAgICAgICAgICAgXn5+fn5+
fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fgo+IC4uL2luY2x1
ZGUvZjJmc19mcy5oOjI4OTozMjogbm90ZTogaW4gZGVmaW5pdGlvbiBvZiBtYWNybyDigJhNU0fi
gJkKPiAgIDI4OSB8ICAgICAgICAgICAgICAgICAgICAgICAgIHByaW50ZihmbXQsICMjX19WQV9B
UkdTX18pOyAgICAgICAgICAgICAgICAgICAgIFwKPiAgICAgICB8ICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICBefn4KPiBtb3VudC5jOjI2OTk6MjQ6IGVycm9yOiB0b28gbWFueSBhcmd1
bWVudHMgZm9yIGZvcm1hdCBbLVdlcnJvcj1mb3JtYXQtZXh0cmEtYXJnc10KPiAgMjY5OSB8ICAg
ICAgICAgICAgICAgICBNU0coMCwgIlx0RXJyb3I6IGJ1aWxkX3NpdF9lbnRyaWVzIHRydW5jYXRl
IG5fc2l0cygldSkgdG8gIgo+ICAgICAgIHwgICAgICAgICAgICAgICAgICAgICAgICBefn5+fn5+
fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+Cj4gLi4vaW5jbHVk
ZS9mMmZzX2ZzLmg6Mjg5OjMyOiBub3RlOiBpbiBkZWZpbml0aW9uIG9mIG1hY3JvIOKAmE1TR+KA
mQo+ICAgQ0MgICAgICAgZGVmcmFnLm8KPiAgIDI4OSB8ICAgICAgICAgICAgICAgICAgICAgICAg
IHByaW50ZihmbXQsICMjX19WQV9BUkdTX18pOyAgICAgICAgICAgICAgICAgICAgIFwKPiAgICAg
ICB8ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBefn4KPgo+IFNpZ25lZC1vZmYtYnk6
IEphZWdldWsgS2ltIDxqYWVnZXVrQGtlcm5lbC5vcmc+Cj4gLS0tCj4gIGZzY2svbW91bnQuYyB8
IDEwICsrKysrKy0tLS0KPiAgMSBmaWxlIGNoYW5nZWQsIDYgaW5zZXJ0aW9ucygrKSwgNCBkZWxl
dGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9mc2NrL21vdW50LmMgYi9mc2NrL21vdW50LmMKPiBp
bmRleCBmNGQxMzYzNjE4Y2UuLjQ0MTEyMmY2ZDU4ZiAxMDA2NDQKPiAtLS0gYS9mc2NrL21vdW50
LmMKPiArKysgYi9mc2NrL21vdW50LmMKPiBAQCAtMTY5MCw4ICsxNjkwLDkgQEAgc3RhdGljIGlu
dCBmMmZzX2Vhcmx5X2luaXRfbmlkX2JpdG1hcChzdHJ1Y3QgZjJmc19zYl9pbmZvICpzYmkpCj4g
IAo+ICAJaWYgKG5hdHNfaW5fY3Vyc3VtKGpvdXJuYWwpID4gTkFUX0pPVVJOQUxfRU5UUklFUykg
ewo+ICAJCU1TRygwLCAiXHRFcnJvcjogZjJmc19pbml0X25pZF9iaXRtYXAgdHJ1bmNhdGUgbl9u
YXRzKCV1KSB0byAiCj4gLQkJCSJOQVRfSk9VUk5BTF9FTlRSSUVTKCV6dSlcbiIsCj4gLQkJCW5h
dHNfaW5fY3Vyc3VtKGpvdXJuYWwpLCBOQVRfSk9VUk5BTF9FTlRSSUVTKTsKPiArCQkJIk5BVF9K
T1VSTkFMX0VOVFJJRVMoJXUpXG4iLAo+ICsJCQluYXRzX2luX2N1cnN1bShqb3VybmFsKSwKPiAr
CQkJKHVuc2lnbmVkIGludClOQVRfSk9VUk5BTF9FTlRSSUVTKTsKPiAgCQlqb3VybmFsLT5uX25h
dHMgPSBjcHVfdG9fbGUxNihOQVRfSk9VUk5BTF9FTlRSSUVTKTsKPiAgCQljLmZpeF9vbiA9IDE7
Cj4gIAl9Cj4gQEAgLTI2OTcsOCArMjY5OCw5IEBAIHN0YXRpYyBpbnQgYnVpbGRfc2l0X2VudHJp
ZXMoc3RydWN0IGYyZnNfc2JfaW5mbyAqc2JpKQo+ICAKPiAgCWlmIChzaXRzX2luX2N1cnN1bShq
b3VybmFsKSA+IFNJVF9KT1VSTkFMX0VOVFJJRVMpIHsKPiAgCQlNU0coMCwgIlx0RXJyb3I6IGJ1
aWxkX3NpdF9lbnRyaWVzIHRydW5jYXRlIG5fc2l0cygldSkgdG8gIgo+IC0JCQkiU0lUX0pPVVJO
QUxfRU5UUklFUyglenUpXG4iLAo+IC0JCQlzaXRzX2luX2N1cnN1bShqb3VybmFsKSwgU0lUX0pP
VVJOQUxfRU5UUklFUyk7Cj4gKwkJCSJTSVRfSk9VUk5BTF9FTlRSSUVTKCV1KVxuIiwKPiArCQkJ
c2l0c19pbl9jdXJzdW0oam91cm5hbCksCj4gKwkJCSh1bnNpZ25lZCBpbnQpU0lUX0pPVVJOQUxf
RU5UUklFUyk7Cj4gIAkJam91cm5hbC0+bl9zaXRzID0gY3B1X3RvX2xlMTYoU0lUX0pPVVJOQUxf
RU5UUklFUyk7Cj4gIAkJYy5maXhfb24gPSAxOwo+ICAJfQo+IC0tIAo+IDIuNTYuMS45ODcuZzJl
YzBhYjQyNjAtZ29vZwo+Cj4KPgo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCj4gTGludXgtZjJmcy1kZXZlbCBtYWlsaW5nIGxpc3QKPiBMaW51eC1mMmZz
LWRldmVsQGxpc3RzLnNvdXJjZWZvcmdlLm5ldAo+IGh0dHBzOi8vbGlzdHMuc291cmNlZm9yZ2Uu
bmV0L2xpc3RzL2xpc3RpbmZvL2xpbnV4LWYyZnMtZGV2ZWwKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1mMmZzLWRldmVsIG1haWxpbmcgbGlz
dApMaW51eC1mMmZzLWRldmVsQGxpc3RzLnNvdXJjZWZvcmdlLm5ldApodHRwczovL2xpc3RzLnNv
dXJjZWZvcmdlLm5ldC9saXN0cy9saXN0aW5mby9saW51eC1mMmZzLWRldmVsCg==
