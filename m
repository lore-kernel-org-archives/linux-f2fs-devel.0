Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E6B606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 21 Dec 2026 22:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LJNUZY/j;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=EkkgFYJM;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=k2FaPvjH;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SyfBrlxr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:Date:MIME-Version:References:In-Reply-To:To:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xPXFJsYKddYhz5zCaDIa5ZNx6wrggqL+KYJQNvF0A4c=; b=LJNUZY/jEg+2kF
	2xHM6JeJPmDv5lEvoOk8scW1V3wuMN2P0GUGRCQv11Y4X0nocA2diwRSrZviJmqhqnTpNMRK51oCl
	FJCitoz3+OgzYsiGYkr9ymualtqXh+Q4DtTQlVt1+w0BZLgFt73PK6iQm+armxJldcr9WzkUTeVTz
	u7Q=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfm3W-000000001WW-0bOe;
	Mon, 21 Dec 2026 22:40:34 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <sashiko-bot@kernel.org>) id 1xfm3V-000000001WQ-0buq
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 22:40:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Date:MIME-Version:Content-Transfer-Encoding:
 Content-Type:References:In-Reply-To:Cc:To:Reply-To:Subject:From:Message-ID:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=j5Jf6hsCgLmA+rH7/09jGKDpa08MQi4faW8C06GXaxo=; b=EkkgFYJM2jsBPPTjyRb9R6m3fP
 BHZ8yEdig174JXThXROry8AjGAC1FNPcpv/3bYcdY1S/vRhUOk0sAfBnYC4lczXN4GjWAPWhJBV4r
 aCsP5MiNZUA9jvyYc7SXSqRpZ8X5XcuSrbE4lxo9SjOLxBvXUZ0CmVy0yoyizmRNi3R8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Date:MIME-Version:Content-Transfer-Encoding:Content-Type:References:
 In-Reply-To:Cc:To:Reply-To:Subject:From:Message-ID:Sender:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=j5Jf6hsCgLmA+rH7/09jGKDpa08MQi4faW8C06GXaxo=; b=k2FaPvjH3TQp0LDKl2SlVKL/E8
 wlhc3TA00+mITIDoyUa45KrAQ/NgFuq7PF3BCrhSeWmvVPThjGn67f4GdhY8wo8ExYDOblRz6y3Ft
 VbCRu49goOlyA6FwPjxC+bEhf23rtkUI88M3UPk4VfiDw+uf3rWOeMe9QIpY6HfADVj4=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfm3T-000000008OK-27hT
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 22:40:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D7C49600DA;
 Mon, 21 Dec 2026 22:40:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19CE21F000DB;
 Mon, 21 Dec 2026 22:40:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797892825;
 bh=j5Jf6hsCgLmA+rH7/09jGKDpa08MQi4faW8C06GXaxo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SyfBrlxrudKLdc8/LA/p6HeDgT2TXhlhw1/Qmq1RPWuelIhKfOB2fUPrDM6wI0ULe
 8Bab4ox2tR5j3ApfedRlRRNAO7Drj8WW/jicVAkGVW3RqnvAFdqOx4ILRQbh3pWI1h
 +5rUxShOgMNfSvy994q5piNxn8MI2cFbZ+2W8mkRck9EPUVr7Iet+uhqyzVK25IAgX
 UfV4Hb1gFlQ9hIFMbMavYucb/R75P6zMR9kPXrEN3QLeAkkG4AHhB3mM4Pn1RQ3rdE
 nqRG0NUWbscerFzkIaeBCHn53ve5njWplszygMQCZSVBc/LahydAi0MgC2TrhkRw+O
 7r50MEBxR5M8A==
Message-ID: <sashiko-outbox-283426@kernel.org>
To: "Andrey Albershteyn via Linux-f2fs-devel"
 <linux-f2fs-devel@lists.sourceforge.net>,
 linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>,
 linux-xfs <linux-xfs@vger.kernel.org>
In-Reply-To: <20261221174645.47242-21-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
 <20261221174645.47242-21-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 22:40:24 +0000
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfm3T-000000008OK-27hT
Subject: Re: [f2fs-dev] [PATCH v23 20/27] xfs: add fs-verity support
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIHhmczogeGZzX2ZzdmVy
aXR5X2dldF9kZXNjcmlwdG9yKCkgcmV0dXJucyAtRVJBTkdFIG9uIGNvcnJ1cHQKICBtZXRhZGF0
YQotIFtNZWRpdW1dIHhmczogeGZzX2ZzdmVyaXR5X2V4aXQoKSBkZXN0cm95cyBiaW9zZXQgd2l0
aG91dCBmbHVzaGluZwogIHZlcmlmeSB3b3JrCi0tCgpjb21taXQgZmYwMTYzZjg1NWE3MTY1ZWRm
MzYzNGFhMTE5MGU4NTNlZDk5Y2YwNwpBdXRob3I6IEFuZHJleSBBbGJlcnNodGV5biB2aWEgTGlu
dXgtZjJmcy1kZXZlbCA8bGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vmb3JnZS5uZXQ+Cgp4
ZnM6IGFkZCBmcy12ZXJpdHkgc3VwcG9ydAoKVGhpcyBjb21taXQgaW1wbGVtZW50cyB0aGUgWEZT
IGZzdmVyaXR5X29wZXJhdGlvbnMgY2FsbGJhY2tzLCB3aXJlcyB0aGVtCmludG8gdGhlIHN1cGVy
YmxvY2ssIGFuZCBibG9ja3MgaW5jb21wYXRpYmxlIG9wZXJhdGlvbnMgc3VjaCBhcyBwTkZTCmxh
eW91dHMsIHJlZmxpbmsgZGVzdGluYXRpb25zLCBhbmQgY2VydGFpbiBmaWxlYXR0ciBjaGFuZ2Vz
IG9uIHZlcml0eQppbm9kZXMuCgo+IGRpZmYgLS1naXQgYS9mcy94ZnMveGZzX2ZzdmVyaXR5LmMg
Yi9mcy94ZnMveGZzX2ZzdmVyaXR5LmMKPiBpbmRleCAyODkwOTU2MTk2ODBkLi4yNTFhYTcwNGM2
NDM0IDEwMDY0NAo+IC0tLSBhL2ZzL3hmcy94ZnNfZnN2ZXJpdHkuYwo+ICsrKyBiL2ZzL3hmcy94
ZnNfZnN2ZXJpdHkuYwoKWyAuLi4gXQoKPiArCWRlc2Nfc2l6ZSA9IGJlMzJfdG9fY3B1KGRfZGVz
Y19zaXplKTsKPiArCWlmIChYRlNfSVNfQ09SUlVQVChtcCwgZGVzY19zaXplID4gRlNfVkVSSVRZ
X01BWF9ERVNDUklQVE9SX1NJWkUpKQo+ICsJCXJldHVybiAtRVJBTkdFOwo+ICsJaWYgKFhGU19J
U19DT1JSVVBUKG1wLCBkZXNjX3NpemUgPiBkZXNjX3NpemVfcG9zKSkKPiArCQlyZXR1cm4gLUVS
QU5HRTsKPiArCj4gKwlpZiAoIWJ1Zl9zaXplKQo+ICsJCXJldHVybiBkZXNjX3NpemU7Cj4gKwo+
ICsJaWYgKGRlc2Nfc2l6ZSA+IGJ1Zl9zaXplKQo+ICsJCXJldHVybiAtRVJBTkdFOwo+ICsKPiAr
CWRlc2NfcG9zID0gcm91bmRfZG93bihkZXNjX3NpemVfcG9zIC0gZGVzY19zaXplLCBibG9ja3Np
emUpOwo+ICsJaWYgKGRlc2NfcG9zIDwgeGZzX2ZzdmVyaXR5X21ldGFkYXRhX29mZnNldChpcCkp
Cj4gKwkJcmV0dXJuIC1FUkFOR0U7CgpbU2V2ZXJpdHk6IE1lZGl1bV0KU2hvdWxkIHRoZXNlIG9u
LWRpc2sgY29ycnVwdGlvbiBjaGVja3MgcmV0dXJuIC1FRlNDT1JSVVBURUQgaW5zdGVhZCBvZgot
RVJBTkdFPwoKUGVyIHN0cnVjdCBmc3Zlcml0eV9vcGVyYXRpb25zOjpnZXRfdmVyaXR5X2Rlc2Ny
aXB0b3IsIC1FUkFOR0UgbWVhbnMgdGhlCmNhbGxlcidzIG5vbi16ZXJvIGJ1ZmZlciBpcyB0b28g
c21hbGwsIHdoaWxlIGNvcnJ1cHQgZGVzY3JpcHRvciBtZXRhZGF0YQpzaG91bGQgcmV0dXJuIC1F
RlNDT1JSVVBURUQgKGFzIGV4dDQgYW5kIGYyZnMgZG8pLgoKVGhlIGRlc2NfcG9zIGxvd2VyLWJv
dW5kIGNoZWNrIGFsc28gcnVucyBhZnRlciB0aGUgIWJ1Zl9zaXplIGVhcmx5IHJldHVybgphbmQg
ZG9lcyBub3QgdXNlIFhGU19JU19DT1JSVVBUKCkuICBNb3ZpbmcgaXQgYmVmb3JlIHRoZSAhYnVm
X3NpemUgY2hlY2sKd291bGQgY2F0Y2ggYSBjb3JydXB0IGRlc2NfcG9zIG9uIHRoZSBpbml0aWFs
IHNpemUgcHJvYmUgaW4KZnN2ZXJpdHlfZ2V0X2Rlc2NyaXB0b3IoKSBiZWZvcmUgaXQgYWxsb2Nh
dGVzIGEgYnVmZmVyLgoKWyAuLi4gXQoKPiArCS8qCj4gKwkgKiBUYWtlIHRoZSBNTUFQIGxvY2sg
dG8gc2VyaWFsaXplIHdpdGggcGFnZSBmYXVsdHMgYW5kIHJlYWRhaGVhZC4KPiArCSAqIFJlYWRl
cnMgcGljayB0aGVpciByZWFkIG9wcywgYW5kIHRodXMgdGhlIGJpbyBzZXQgdGhleSBhbGxvY2F0
ZQo+ICsJICogZnJvbSwgYmVmb3JlIHN1Ym1pdHRpbmcgSS9PLiAgT25jZSBTX1ZFUklUWSBpcyBz
ZXQgZXZlcnkgcmVhZGVyIGdvZXMKPiArCSAqIHRocm91Z2ggdGhlIGZzdmVyaXR5IHJlYWQgcGlw
ZWxpbmUgYW5kIGFsbG9jYXRlcyBmcm9tIHRoZSBzZXBhcmF0ZQo+ICsJICogeGZzX2ZzdmVyaXR5
X2Jpb3NldC4KPiArCSAqLwo+ICsJeGZzX2lsb2NrKGlwLCBYRlNfTU1BUExPQ0tfRVhDTCk7Cj4g
Kwlpbm9kZV9zZXRfZmxhZ3MoaW5vZGUsIFNfVkVSSVRZLCBTX1ZFUklUWSk7Cj4gKwl4ZnNfaXVu
bG9jayhpcCwgWEZTX01NQVBMT0NLX0VYQ0wpOwoKW1NldmVyaXR5OiBNZWRpdW1dCkNhbiB4ZnNf
ZnN2ZXJpdHlfZXhpdCgpIGRlc3Ryb3kgeGZzX2ZzdmVyaXR5X2Jpb3NldCB3aGlsZQp4ZnNfZW5k
X2ZzdmVyaXR5X2lvX3JlYWQoKSBpcyBzdGlsbCBydW5uaW5nIG9uIGZzdmVyaXR5X3JlYWRfd29y
a3F1ZXVlPwoKX19pb21hcF9yZWFkX2VuZF9pbygpIHVubG9ja3MgYWxsIGZvbGlvcyBpbiB0aGUg
YmlvIGJlZm9yZSBjYWxsaW5nCmJpb19wdXQoYmlvKS4gIE9uY2UgdGhlIGZvbGlvcyBhcmUgdW5s
b2NrZWQsIG5vdGhpbmcgcGlucyB0aGUgaW5vZGUsCnN1cGVyYmxvY2ssIG9yIHhmcyBtb2R1bGUs
IGFuZCBleGl0X3hmc19mcygpIGRvZXMgbm90IGZsdXNoCmZzdmVyaXR5X3JlYWRfd29ya3F1ZXVl
IGJlZm9yZSB0ZWFyaW5nIGRvd24geGZzX2ZzdmVyaXR5X2Jpb3NldCBhbmQKdW5tYXBwaW5nIHhm
cy5rbzoKCmt3b3JrZXIgKGZzdmVyaXR5X3JlYWRfd29ya3F1ZXVlKSAgIENQVTEgKHVtb3VudCAv
IHJtbW9kIHhmcykKeGZzX2VuZF9mc3Zlcml0eV9pb19yZWFkKCkKICBmc3Zlcml0eV92ZXJpZnlf
YmlvKC4uLikKICBpb21hcF9maW5pc2hfaW9lbmRzKC4uLikKICAgIF9faW9tYXBfcmVhZF9lbmRf
aW8oKQogICAgICBpb21hcF9maW5pc2hfZm9saW9fcmVhZCgpCiAgICAgICAgLyogdW5sb2NrcyBh
bGwgZm9saW9zICovCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHVtb3VudCBl
dmljdHMgaW5vZGVzCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGV4aXRfeGZz
X2ZzKCkKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB4ZnNfZnN2ZXJpdHlf
ZXhpdCgpCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBiaW9zZXRfZXhp
dCgmeGZzX2ZzdmVyaXR5X2Jpb3NldCkKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgLyogeGZzLmtvIHVubWFwcGVkICovCiAgICAgIGJpb19wdXQoYmlvKQogICAgICAgIGJpb19m
cmVlKGJpbykKICAgICAgICAgIG1lbXBvb2xfZnJlZSguLi4pICAgICAgICAgPC0tIHVzZS1hZnRl
ci1mcmVlIG9uIGJpb3NldAogIC8qIHJldHVybiB0byB4ZnMua28gdGV4dCAqLyAgICAgICA8LS0g
dW5tYXBwZWQgbW9kdWxlIHRleHQKCldoZW4gdGhlIHdvcmtlciByZXN1bWVzLCBiaW9fZnJlZSgp
IGRlcmVmZXJlbmNlcyB0aGUgZGVzdHJveWVkCnhmc19mc3Zlcml0eV9iaW9zZXQgYW5kIHJldHVy
bmluZyBmcm9tIGlvbWFwX2ZpbmlzaF9pb2VuZHMoKSBqdW1wcyBpbnRvCnVubWFwcGVkIG1vZHVs
ZSB0ZXh0LiAgRmx1c2hpbmcgZnN2ZXJpdHlfcmVhZF93b3JrcXVldWUgYmVmb3JlCmJpb3NldF9l
eGl0KCkgaW4geGZzX2ZzdmVyaXR5X2V4aXQoKSB3b3VsZCBwcmV2ZW50IHRoaXMuCgotLSAKU2Fz
aGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjIx
MTc0NjQ1LjQ3MjQyLTEtYWFsYmVyc2hAa2VybmVsLm9yZz9wYXJ0PTIwCgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtZjJmcy1kZXZlbCBtYWls
aW5nIGxpc3QKTGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vmb3JnZS5uZXQKaHR0cHM6Ly9s
aXN0cy5zb3VyY2Vmb3JnZS5uZXQvbGlzdHMvbGlzdGluZm8vbGludXgtZjJmcy1kZXZlbAo=
