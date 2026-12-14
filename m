Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD8D606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 14 Dec 2026 02:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Ehu9jM0x;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=L6BezXwH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=EXrYA4Xg;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k1pchjPp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:Date:MIME-Version:References:In-Reply-To:To:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RJUOt/Sc4p7FVROpa9ERz2K/P8Rrl04r8783SnBrBVo=; b=Ehu9jM0xePmabv
	Xx+GTOWfFi/zn0s1SybI/MY32B3QUmVoj8uDGoz79EXy1MhET7OxBcQeJTGYPcFOm9DK3I5DzWvK4
	QqvguzjlXoEjhYZHXPGBQkU9CGUs5Z2nPPYPaazD7Lj3A39xD/flQQzUCPsLUFR6pIErg9uskleFm
	ocI=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcwBT-000000003er-3dXT;
	Mon, 14 Dec 2026 02:53:03 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <sashiko-bot@kernel.org>) id 1xcwBS-000000003ec-1Bwo
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 02:53:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Date:MIME-Version:Content-Transfer-Encoding:
 Content-Type:References:In-Reply-To:Cc:To:Reply-To:Subject:From:Message-ID:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bNUscA6sUqRynVDMJHhabWKKRWm3vdRW+qnqspHXQBo=; b=L6BezXwH8KfJ3CDsCRNlf1/D4s
 DYyEJoPVH6F7KCvmOmhm4VipR+W3nB3263v0Y5R4woE98l5x4wiOXudKZgwScM9uRDLd+wlpQ2R6R
 Pa+7T5LbrFLpwRUYEVbTvG26sq/HjPtJAYqGyCOmCaGsBOVH+eC5D46bkmCUSbwRMopY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Date:MIME-Version:Content-Transfer-Encoding:Content-Type:References:
 In-Reply-To:Cc:To:Reply-To:Subject:From:Message-ID:Sender:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bNUscA6sUqRynVDMJHhabWKKRWm3vdRW+qnqspHXQBo=; b=EXrYA4Xg+WsFhmJ02IkUcHffs2
 tVxiDtTJacZctJ79P9d4/TUEAaEMzu1TjfV0/OOOaPGukDMMQKu3dBhzbC9e+2CSPcugvifnqtC1J
 PSvPoRXBhtgGKavqcNaDbWa4xFrB7FjhBqGQ8tY4iY+NEe0BhqwXCHNYKrwImuEGkTCA=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcwBR-000000000GT-2UsX
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 02:53:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 38CCD40A41;
 Mon, 14 Dec 2026 02:52:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D62881F01563;
 Mon, 14 Dec 2026 02:52:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797216776;
 bh=bNUscA6sUqRynVDMJHhabWKKRWm3vdRW+qnqspHXQBo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=k1pchjPpBKgxbd6Ij2/NPdPM6/01DKSK0Am+8s4/5P8yHiAPbioS3abnjv6wWiLz7
 0zfZgjrN/37CK0wJgw+ej1LntcbLpwRdCtNlYR0Oof4N58xx+0vedXtiEj3xGrbcbW
 ZRsR7u7bLxyeQ7mJjhqoqdEaWpq9zXnED08P++eZfHt3hCVdWX1tBhh8fbaS/q6dD9
 L3tmjWOYp9OvucRbdQL9CHs9NEs8tPA5vAgjU4DiISQiVwUdPJQuRy8cS81J/G61RI
 r29Y3F12Xqyh8iVL4EboxicCDbVMJ7Pf91rAOixa7rcpdJFFcrl5c1MMRTYjhPBoTj
 Dw/tDF9+NxnuA==
Message-ID: <sashiko-outbox-267704@kernel.org>
To: "Eric Biggers via Linux-f2fs-devel"
 <linux-f2fs-devel@lists.sourceforge.net>, "Jens Axboe" <axboe@kernel.dk>
In-Reply-To: <20261214022608.72385-5-ebiggers@kernel.org>
References: <20261214022608.72385-1-ebiggers@kernel.org>
 <20261214022608.72385-5-ebiggers@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 02:52:55 +0000
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xcwBR-000000000GT-2UsX
Subject: Re: [f2fs-dev] [PATCH 4/5] blk-crypto-fallback: Selectively avoid
 the kworker for decryption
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
Cc: sashiko-bot@kernel.org, Eric Biggers <ebiggers@kernel.org>,
 linux-fscrypt@vger.kernel.org, linux-ext4@vger.kernel.org, tytso@mit.edu
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGJsay1jcnlwdG86IGlu
bGluZSBCTE9DS19TT0ZUSVJRIGRlY3J5cHRpb24gYnlwYXNzZXMgcGVyLUNQVQogIGJ5dGUgYnVk
Z2V0Ci0gW01lZGl1bV0gYmxrLWNyeXB0bzogaW5saW5lIGRlY3J5cHRpb24gcnVucyB1bmRlciBk
cml2ZXIgc3BpbmxvY2tzIG9uCiAgUFJFRU1QVF9SVAotLQoKY29tbWl0IDEyNmQ3NGFhMGZiZDVm
ZjgzMzZmMWJjMWFhZjFjZjMwZjE4ZWMzZDkKQXV0aG9yOiBFcmljIEJpZ2dlcnMgdmlhIExpbnV4
LWYyZnMtZGV2ZWwgPGxpbnV4LWYyZnMtZGV2ZWxAbGlzdHMuc291cmNlZm9yZ2UubmV0PgoKYmxr
LWNyeXB0by1mYWxsYmFjazogU2VsZWN0aXZlbHkgYXZvaWQgdGhlIGt3b3JrZXIgZm9yIGRlY3J5
cHRpb24KClRoaXMgY29tbWl0IGF2b2lkcyBvZmZsb2FkaW5nIHNtYWxsIHJlYWQgYmlvIGRlY3J5
cHRpb25zIHRvIGJsa19jcnlwdG9fd3EKYnkgZGVjcnlwdGluZyB0aGVtIGlubGluZSB3aGVuIG5v
dCBpbiBoYXJkaXJxIHdpdGggSVJRcyBlbmFibGVkLCBvciBieQpkZWZlcnJpbmcgYm91bmRlZCBh
bW91bnRzIHRvIHN5c3RlbV9iaF93cSBmcm9tIGhhcmRpcnEgY29udGV4dC4KCj4gZGlmZiAtLWdp
dCBhL2Jsb2NrL2Jsay1jcnlwdG8tZmFsbGJhY2suYyBiL2Jsb2NrL2Jsay1jcnlwdG8tZmFsbGJh
Y2suYwo+IGluZGV4IDVlMGRkNzRhMjNhODAuLjMxYzFmNjBhZWJjZmQgMTAwNjQ0Cj4gLS0tIGEv
YmxvY2svYmxrLWNyeXB0by1mYWxsYmFjay5jCj4gKysrIGIvYmxvY2svYmxrLWNyeXB0by1mYWxs
YmFjay5jCgpbIC4uLiBdCgo+ICBzdGF0aWMgdm9pZCBibGtfY3J5cHRvX2ZhbGxiYWNrX2RlY3J5
cHRfZW5kaW8oc3RydWN0IGJpbyAqYmlvKQo+ICB7CgpbIC4uLiBdCgo+ICsJaWYgKGJ5dGVzIDw9
IEJMS19DUllQVE9fQkhfTUFYX0JZVEVTICYmICFuZWVkX3Jlc2NoZWQoKSkgewo+ICsJCWludCBj
cHU7Cj4gKwkJbG9jYWxfdCAqcXVldWVkOwo+ICsKPiArCQkvKgo+ICsJCSAqIElmIG5vdCBpbiBo
YXJkaXJxIGNvbnRleHQgYW5kIGhhcmRpcnFzIGFyZSBlbmFibGVkLCB0aGVuIGp1c3QKPiArCQkg
KiBkZWNyeXB0IGlubGluZS4gIElmIHRoZSBibG9jayBsYXllciBjb21wbGV0ZXMgYSBsb3Qgb2YK
PiArCQkgKiBjb25zZWN1dGl2ZSBiaW9zIGluIHNvZnRpcnEsIHdlJ3JlIHN0aWxsIGxpbWl0ZWQg
YnkKPiArCQkgKiAhbmVlZF9yZXNjaGVkKCkgYWJvdmUuCj4gKwkJICovCj4gKwkJaWYgKCFpbl9o
YXJkaXJxKCkgJiYgIWlycXNfZGlzYWJsZWQoKSkgewo+ICsJCQlibGtfY3J5cHRvX2ZhbGxiYWNr
X2RlY3J5cHRfYmlvX2F0b21pYyhmX2N0eCk7Cj4gKwkJCXJldHVybjsKPiArCQl9CgpbU2V2ZXJp
dHk6IE1lZGl1bV0KQ2FuIGlubGluZSBkZWNyeXB0aW9uIGluIEJMT0NLX1NPRlRJUlEgYnlwYXNz
IHRoZQpCTEtfQ1JZUFRPX0JIX01BWF9RVUVVRURfQllURVMgY2FwIGFuZCBzZXJpYWxpemUgcmVh
ZCBidXJzdHMgb24gYSBzaW5nbGUKQ1BVPwoKT24gc2luZ2xlLXF1ZXVlIGRldmljZXMgKG5yX2h3
X3F1ZXVlcyA9PSAxKSwKYmxrX21xX2NvbXBsZXRlX3JlcXVlc3RfcmVtb3RlKCkgcm91dGVzIGNv
bXBsZXRpb25zIHRvIEJMT0NLX1NPRlRJUlEsCndoZXJlIGJsa19jb21wbGV0ZV9yZXFzKCkgZHJh
aW5zIGJsa19jcHVfZG9uZSBpbiBhbiB1bmJvdW5kZWQgbG9vcC4KRXZlcnkgPD0gMTYgS2lCIGJp
byAoaW5jbHVkaW5nIG1lcmdlZCBzbWFsbCBiaW9zKSB0aGVuIGRlY3J5cHRzIGlubGluZS4KCldo
ZW4gcmVhZGVyIHRocmVhZHMgcnVuIG9uIG90aGVyIENQVXMgc2hhcmluZyBjYWNoZSB3aXRoIHRo
ZSBjb21wbGV0aW5nCkNQVSwgd2FraW5nIHRoZW0gZG9lcyBub3Qgc2V0IG5lZWRfcmVzY2hlZCgp
IGxvY2FsbHkgdW50aWwgdGhlIG5leHQgdGljay4KCkJ1cnN0cyBvZiBzbWFsbCByZWFkcyB0aGVu
IHNlcmlhbGl6ZSBvbiBvbmUgQ1BVIGluc3RlYWQgb2Ygc3BpbGxpbmcgdG8KYmxrX2NyeXB0b193
cS4gIEJlY2F1c2UgQkxPQ0tfU09GVElSUSBydW5zIGFoZWFkIG9mIEhSVElNRVJfU09GVElSUSBh
bmQKUkNVX1NPRlRJUlEsIHVuY2FwcGVkIGlubGluZSBkZWNyeXB0aW9uIGFsc28gZGVsYXlzIGxv
d2VyLXByaW9yaXR5CnNvZnRpcnFzIHVudGlsIHRoZSBiYXRjaCBkcmFpbnMgb3IgYSB0aWNrIGFy
cml2ZXMuCgpbU2V2ZXJpdHk6IE1lZGl1bV0KRG9lcyBjaGVja2luZyBvbmx5ICFpbl9oYXJkaXJx
KCkgJiYgIWlycXNfZGlzYWJsZWQoKSBjYXVzZSBpbmxpbmUKZGVjcnlwdGlvbiB0byBydW4gd2hp
bGUgaG9sZGluZyBkcml2ZXIgc3BpbmxvY2tzIG9uIENPTkZJR19QUkVFTVBUX1JUPwoKT24gQ09O
RklHX1BSRUVNUFRfUlQsIGludGVycnVwdHMgYXJlIGZvcmNlLXRocmVhZGVkIChpbl9oYXJkaXJx
KCkgaXMKZmFsc2UpLCBzcGluX2xvY2tfaXJxc2F2ZSgpIGRvZXMgbm90IGRpc2FibGUgSVJRcyAo
aXJxc19kaXNhYmxlZCgpIGlzCmZhbHNlKSwgYW5kIGJsa19tcV9jb21wbGV0ZV9uZWVkX2lwaSgp
IHJldHVybnMgZmFsc2Ugd2hlbgpmb3JjZV9pcnF0aHJlYWRzKCkgaXMgdHJ1ZS4KCkluIHZpcnRp
b19ibGssIHZpcnRibGtfZG9uZSgpIGhvbGRzIHZxc1txaWRdLmxvY2sgYWNyb3NzIGl0cyBjb21w
bGV0aW9uCmxvb3AgY2FsbGluZyBibGtfbXFfY29tcGxldGVfcmVxdWVzdCgpLiAgRXZlcnkgPD0g
MTYgS2lCIGJpbyB0aGVuCmRlY3J5cHRzIGlubGluZSB1bmRlciB2cXNbcWlkXS5sb2NrIGluIGFu
IFJUIElSUSB0aHJlYWQsIHN0YWxsaW5nCnZpcnRpb19xdWV1ZV9ycSgpIHN1Ym1pc3Npb25zIGFu
ZCBkZWxheWluZyB2aXJ0cXVldWVfZW5hYmxlX2NiKCkuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcg
wrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjE0MDIyNjA4LjcyMzg1LTIt
ZWJpZ2dlcnNAa2VybmVsLm9yZz9wYXJ0PTQKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpMaW51eC1mMmZzLWRldmVsIG1haWxpbmcgbGlzdApMaW51eC1m
MmZzLWRldmVsQGxpc3RzLnNvdXJjZWZvcmdlLm5ldApodHRwczovL2xpc3RzLnNvdXJjZWZvcmdl
Lm5ldC9saXN0cy9saXN0aW5mby9saW51eC1mMmZzLWRldmVsCg==
