Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3488606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 14 Dec 2026 02:46:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=L5JQylGO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=S4hbm9wk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QCc9IL7R;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EKjN7cAN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:Date:MIME-Version:References:In-Reply-To:To:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WC317uRMPsUNkToZ8J/EJBG2D6H9UixPSHzJRjENhhc=; b=L5JQylGOCTmy5i
	Y6AG5LSdUrRXiAZC65BAKUR2AqZXv8nmArO6lUNgAE82RkNptddETMwliRKBRLaID4i+aPK7P0x3E
	HJt8HL3+5t1YeramhOc0AwiqNol/WgomNOyjwbuOXszTfDoqZzjlk+gfkL1bU8CjY8ShKVTEQp8zw
	OSM=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcw4p-000000003VQ-3o5R;
	Mon, 14 Dec 2026 02:46:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <sashiko-bot@kernel.org>) id 1xcw4o-000000003VJ-2mQZ
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 02:46:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Date:MIME-Version:Content-Transfer-Encoding:
 Content-Type:References:In-Reply-To:Cc:To:Reply-To:Subject:From:Message-ID:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=n4acXarVOkyfpBIhCBJ5XDLDP7Vk44xs2zFHf9PKuPA=; b=S4hbm9wkBNtTQC1LfhqL852usy
 4CC1oLtfzFPF3N5783wAFs/mOETTn+pI76o+ESIjAs2vTXO9D61CkTtHQSGGZNaCmlTUJhTz3tcjf
 IoFI3citbjwmlDU2UUoTwH8sFx22BqWF4VuaPJLkgZZDplQVkLB0UZv5xr8rJLF+xlMc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Date:MIME-Version:Content-Transfer-Encoding:Content-Type:References:
 In-Reply-To:Cc:To:Reply-To:Subject:From:Message-ID:Sender:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=n4acXarVOkyfpBIhCBJ5XDLDP7Vk44xs2zFHf9PKuPA=; b=QCc9IL7RdKMWWmz2DJeFnsU8Ur
 5bGtFgcChPY2VQ++Qy4qaclaG9EGabeYIT6qd/2K93W3tvsrKLHMMyLqeE0gEunkeWLEBXcAvhRsu
 7n9ot9mnuVnjGZqQO1CGQJpf0hpfWvZtr3MdaHxsZA46QQgwuvOE1zSs0dggp7Agu+m0=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcw4n-000000008Gz-0CT2
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 02:46:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BB21242A10;
 Mon, 14 Dec 2026 02:46:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 612A21F00936;
 Mon, 14 Dec 2026 02:46:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797216363;
 bh=n4acXarVOkyfpBIhCBJ5XDLDP7Vk44xs2zFHf9PKuPA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=EKjN7cANj2EBGmTkCN93L02dhuMNSUyfLkCx0doyc9UIDxrW5PU0x/gb3+7VO5mqb
 PqUNeHWe3XxotR549huEDhxTIM3CrBbb/svuydGb7WyIgc6biNmN5rqz4VE3foRTrx
 P8a5M3zhuuKQsfm5A4ERZIDQ1q3Lul4pI8OEBwPJPe1t/J8D19VMVA00+q97vzpwcn
 AyvtlBAtoUjvMvxdKl9jSSEsXgYMN6gn2Rucp08F6DO84aDLMKoRRLtLHx5Jqgic9q
 uatcSmLM9HlAGpf1jskT8m1S9cGKaGSBao7s2DFgIJ5A4oCE2AgUpOaOFY7y66O1iV
 ywwkgp1u82BWg==
Message-ID: <sashiko-outbox-267699@kernel.org>
To: "Eric Biggers via Linux-f2fs-devel"
 <linux-f2fs-devel@lists.sourceforge.net>, "Jens Axboe" <axboe@kernel.dk>
In-Reply-To: <20261214022608.72385-5-ebiggers@kernel.org>
References: <20261214022608.72385-1-ebiggers@kernel.org>
 <20261214022608.72385-5-ebiggers@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 02:46:02 +0000
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xcw4n-000000008Gz-0CT2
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
MyBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGJsay1jcnlwdG8tZmFs
bGJhY2s6IHVuYm91bmRlZCBpbmxpbmUgZGVjcnlwdGlvbiBidXJzdHMgaW4KICBCTE9DS19TT0ZU
SVJRCi0gW01lZGl1bV0gYmxrLWNyeXB0by1mYWxsYmFjazogaW5saW5lIGRlY3J5cHQgdW5kZXIg
c3Bpbl9sb2NrX2lycXNhdmUKICBvbiBQUkVFTVBUX1JUCi0gW0xvd10gYmxrLWNyeXB0by1mYWxs
YmFjazogb3V0ZGF0ZWQgd29ya3F1ZXVlLW9ubHkgbm90ZSBpbgogIGlubGluZS1lbmNyeXB0aW9u
LnJzdAotLQoKY29tbWl0IDQ5ZjI4ZjcxNWU2YjgwNDgwZGJhZTBkMjliZTg4MDhiYzQ2ZTcwMzIK
QXV0aG9yOiBFcmljIEJpZ2dlcnMgPGViaWdnZXJzQGtlcm5lbC5vcmc+CgpibGstY3J5cHRvLWZh
bGxiYWNrOiBTZWxlY3RpdmVseSBhdm9pZCB0aGUga3dvcmtlciBmb3IgZGVjcnlwdGlvbgoKVGhp
cyBjb21taXQgY2hhbmdlcyBibGtfY3J5cHRvX2ZhbGxiYWNrX2RlY3J5cHRfZW5kaW8oKSB0byBk
ZWNyeXB0IHNtYWxsCnJlYWQgYmlvcyBpbmxpbmUgb3IgdmlhIHN5c3RlbV9iaF93cSBpbnN0ZWFk
IG9mIGFsd2F5cyBkZWZlcnJpbmcgdGhlbSB0bwpibGtfY3J5cHRvX3dxLgoKPiBkaWZmIC0tZ2l0
IGEvYmxvY2svYmxrLWNyeXB0by1mYWxsYmFjay5jIGIvYmxvY2svYmxrLWNyeXB0by1mYWxsYmFj
ay5jCj4gaW5kZXggNjA0NjYxNTM2ZjYyZC4uMjdmNmFiYjc4ODM2ZCAxMDA2NDQKPiAtLS0gYS9i
bG9jay9ibGstY3J5cHRvLWZhbGxiYWNrLmMKPiArKysgYi9ibG9jay9ibGstY3J5cHRvLWZhbGxi
YWNrLmMKClsgLi4uIF0KCj4gQEAgLTQzOCwzMSArNDY3LDEzMCBAQCBzdGF0aWMgdm9pZCBibGtf
Y3J5cHRvX2ZhbGxiYWNrX2RlY3J5cHRfYmlvKHN0cnVjdCB3b3JrX3N0cnVjdCAqd29yaykKClsg
Li4uIF0KCj4gIC8qKgo+IC0gKiBibGtfY3J5cHRvX2ZhbGxiYWNrX2RlY3J5cHRfZW5kaW8gLSBx
dWV1ZSBiaW8gZm9yIGZhbGxiYWNrIGRlY3J5cHRpb24KPiArICogYmxrX2NyeXB0b19mYWxsYmFj
a19kZWNyeXB0X2VuZGlvIC0gZGVjcnlwdCBiaW8gb3IgcXVldWUgZm9yIGRlY3J5cHRpb24KPiAg
ICoKPiAtICogQGJpbzogdGhlIGJpbyB0byBxdWV1ZQo+ICsgKiBAYmlvOiB0aGUgYmlvIHRvIGRl
Y3J5cHQKPiAgICoKPiAtICogUmVzdG9yZSBiaV9wcml2YXRlIGFuZCBiaV9lbmRfaW8sIGFuZCBx
dWV1ZSB0aGUgYmlvIGZvciBkZWNyeXB0aW9uIGludG8gYQo+IC0gKiB3b3JrcXVldWUsIHNpbmNl
IHRoaXMgZnVuY3Rpb24gd2lsbCBiZSBjYWxsZWQgZnJvbSBhbiBhdG9taWMgY29udGV4dC4KPiAr
ICogUmVzdG9yZSBiaV9wcml2YXRlIGFuZCBiaV9lbmRfaW8sIHRoZW4gZGVjcnlwdCB0aGUgYmlv
IChlaXRoZXIgaW5saW5lIG9yCj4gKyAqIGRlZmVycmVkIHRvIGEgc29mdGlycSBvciBhIGt3b3Jr
ZXIsIGRlcGVuZGluZyBvbiB2YXJpb3VzIGNvbmRpdGlvbnMpLgo+ICAgKi8KCltTZXZlcml0eTog
TG93XQpTaG91bGQgRG9jdW1lbnRhdGlvbi9ibG9jay9pbmxpbmUtZW5jcnlwdGlvbi5yc3QgYmUg
dXBkYXRlZCBhcyB3ZWxsPyAgVGhlCmJsay1jcnlwdG8tZmFsbGJhY2sgc2VjdGlvbiBzdGlsbCBz
dGF0ZXMgIkRlY3J5cHRpb24gaGFwcGVucyBmcm9tIGEKd29ya3F1ZXVlLCBhcyBpdCBtYXkgc2xl
ZXAuIiwgd2hpY2ggbm8gbG9uZ2VyIG1hdGNoZXMgdGhlIG5ldyBpbmxpbmUgYW5kCnNvZnRpcnEg
ZGVjcnlwdGlvbiBwYXRocy4KClsgLi4uIF0KCj4gKwlpZiAoYnl0ZXMgPD0gQkxLX0NSWVBUT19C
SF9NQVhfQllURVMgJiYgIW5lZWRfcmVzY2hlZCgpKSB7Cj4gKwkJaW50IGNwdTsKPiArCQlsb2Nh
bF90ICpxdWV1ZWQ7Cj4gKwo+ICsJCS8qCj4gKwkJICogSWYgbm90IGluIGhhcmRpcnEgY29udGV4
dCBhbmQgaGFyZGlycXMgYXJlIGVuYWJsZWQsIHRoZW4ganVzdAo+ICsJCSAqIGRlY3J5cHQgaW5s
aW5lLiAgSWYgdGhlIGJsb2NrIGxheWVyIGNvbXBsZXRlcyBhIGxvdCBvZgo+ICsJCSAqIGNvbnNl
Y3V0aXZlIGJpb3MgaW4gc29mdGlycSwgd2UncmUgc3RpbGwgbGltaXRlZCBieQo+ICsJCSAqICFu
ZWVkX3Jlc2NoZWQoKSBhYm92ZS4KPiArCQkgKi8KPiArCQlpZiAoIWluX2hhcmRpcnEoKSAmJiAh
aXJxc19kaXNhYmxlZCgpKSB7Cj4gKwkJCWJsa19jcnlwdG9fZmFsbGJhY2tfZGVjcnlwdF9iaW9f
YXRvbWljKGZfY3R4KTsKPiArCQkJcmV0dXJuOwo+ICsJCX0KCltTZXZlcml0eTogTWVkaXVtXQpD
YW4gaGlnaCBxdWV1ZS1kZXB0aCBidXJzdHMgb2Ygc21hbGwgcmVhZHMgY29tcGxldGluZyBpbiBC
TE9DS19TT0ZUSVJRCmRlY3J5cHQgdW5ib3VuZGVkbHkgaW5saW5lIG9uIG9uZSBDUFU/CgpVbmxp
a2Ugc3lzdGVtX2JoX3dxLCB0aGlzIGJyYW5jaCBoYXMgbm8gcGVyLUNQVSBieXRlIGNhcCwgYW5k
CmJsa19jb21wbGV0ZV9yZXFzKCkgZHJhaW5zIGFsbCBwZW5kaW5nIGNvbXBsZXRpb25zIGluIGFu
IHVuYm91bmRlZCBsb29wLiAgSWYKbm8gcnVubmFibGUgdGFzayBvbiB0aGUgY29tcGxldGluZyBD
UFUgc2V0cyBUSUZfTkVFRF9SRVNDSEVEIChmb3IgZXhhbXBsZSwKd2hlbiB0aGUgc3VibWl0dGVy
IHJ1bnMgb24gYW5vdGhlciBDUFUpLCBuZWVkX3Jlc2NoZWQoKSBzdGF5cyBmYWxzZS4KCk9uIGEg
c2luZ2xlLWhhcmR3YXJlLXF1ZXVlIGRldmljZSwgYSBmdWxsIGJ1cnN0IG9mIDw9IDE2IEtpQiBy
ZWFkcyBpcyB0aGVuCmRlY3J5cHRlZCBzZXJpYWxseSBvbiBvbmUgQ1BVIGluc3RlYWQgb2Ygc3Bp
bGxpbmcgdG8gYmxrX2NyeXB0b193cSwgcmVkdWNpbmcKbXVsdGktQ1BVIGRlY3J5cHRpb24gdGhy
b3VnaHB1dCBhbmQgZGVsYXlpbmcgb3RoZXIgc29mdGlycXMgb24gdGhhdCBDUFUuCgpbU2V2ZXJp
dHk6IE1lZGl1bV0KV2lsbCB0aGlzIHJ1biBpbmxpbmUgZGVjcnlwdGlvbiB3aGlsZSBob2xkaW5n
IGEgZHJpdmVyIHF1ZXVlIGxvY2sgb24KQ09ORklHX1BSRUVNUFRfUlQ/CgpPbiBDT05GSUdfUFJF
RU1QVF9SVCwgdmlydGJsa19kb25lKCkgcnVucyBpbiBhIHRocmVhZGVkIElSUSAoaW5faGFyZGly
cSgpIGlzCmZhbHNlKSBob2xkaW5nIHNwaW5fbG9ja19pcnFzYXZlKCZ2YmxrLT52cXNbcWlkXS5s
b2NrLCBmbGFncyksIHdoaWNoIGxlYXZlcwppcnFzX2Rpc2FibGVkKCkgZmFsc2UuICBTaW5jZSBi
bGtfbXFfY29tcGxldGVfbmVlZF9pcGkoKSByZXR1cm5zIGZhbHNlIHVuZGVyCmZvcmNlX2lycXRo
cmVhZHMoKSwgY29tcGxldGlvbnMgcnVuIHN5bmNocm9ub3VzbHkgaW5zaWRlIHRoYXQgbG9jay4K
CkNvbnNlY3V0aXZlIDw9IDE2IEtpQiBjb21wbGV0aW9ucyB0aGVuIHJ1biBzb2Z0d2FyZSBkZWNy
eXB0aW9uIHdpdGgKdmJsay0+dnFzW3FpZF0ubG9jayBoZWxkIGFuZCB2aXJ0cXVldWUgY2FsbGJh
Y2tzIGRpc2FibGVkLCBibG9ja2luZwpjb25jdXJyZW50IHN1Ym1pc3Npb25zIGluIHZpcnRpb19x
dWV1ZV9ycSgpIGFuZCBkZWxheWluZyBzdG9wcGVkLXF1ZXVlCnJlc3RhcnRzLgoKLS0gClNhc2hp
a28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxNDAy
MjYwOC43MjM4NS0xLWViaWdnZXJzQGtlcm5lbC5vcmc/cGFydD00CgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtZjJmcy1kZXZlbCBtYWlsaW5n
IGxpc3QKTGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vmb3JnZS5uZXQKaHR0cHM6Ly9saXN0
cy5zb3VyY2Vmb3JnZS5uZXQvbGlzdHMvbGlzdGluZm8vbGludXgtZjJmcy1kZXZlbAo=
