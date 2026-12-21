Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97689606A334
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 21 Dec 2026 23:47:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=H/nZkXIS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IE9AccyS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=F5o+WFUo;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e/RdZZ1J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:Date:MIME-Version:References:In-Reply-To:To:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ND8tGX0oBjX4AAEjocXkasmSv+MKVYS/6Fqfw0EK8aw=; b=H/nZkXISxSVzob
	lIN5nzVoPg3nk0y9jOiZwXUne2fhezN6lsCmNxoMkykOCSf4WY0sk7Et5kcK+820/sCFy1QvBPNSz
	0Z5dbHznYG1hEyA7/70ncgu2QxY8R9JQ0DAc5ZO7udDTQfiTeQC4ZUjdCMQUoMz9TmTuaiBXAxH4D
	yw8=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfn68-000000002s8-2IHh;
	Mon, 21 Dec 2026 23:47:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <sashiko-bot@kernel.org>) id 1xfn5p-000000002rs-3vkC
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 23:47:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Date:MIME-Version:Content-Transfer-Encoding:
 Content-Type:References:In-Reply-To:Cc:To:Reply-To:Subject:From:Message-ID:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lAAAKbZalEDXa4ezpF058rEdJAcHzLMQrQ+Fs5qjMZg=; b=IE9AccySwCSAaBWS1YMHEACADi
 5/6UoaeJdC4/o/UMa4UKWJ92cv1YIz5BhOReSiOY+AHPMBcitc7YYbzC460y98+W2yb/uqnltUV7g
 b/Ct5Dx5YrAlc0EbEZbVfc10czTK3ctSpuN53jGTth29I7IykpT6TC/uhHQyJRWRKobU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Date:MIME-Version:Content-Transfer-Encoding:Content-Type:References:
 In-Reply-To:Cc:To:Reply-To:Subject:From:Message-ID:Sender:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lAAAKbZalEDXa4ezpF058rEdJAcHzLMQrQ+Fs5qjMZg=; b=F5o+WFUoSQS7arxykdFe3Lm09d
 p+I0dpMR9hmTk6oD5yYiQ6zUF7hJxYYYTvdDtfO/PZw38Lzp6xlVBSeqaZBwtUvEeDZeSIlAiEzWQ
 9M2AqMTIIffqo/ln4ECDA64kCCJZBgVUC1vGAMMkfITx8K9xqlbZGVcROkK+BM7Vs/j4=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfn5p-0000000019m-0SWO
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 23:47:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6E11C60DEA;
 Mon, 21 Dec 2026 23:46:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EB6B1F000DE;
 Mon, 21 Dec 2026 23:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797896815;
 bh=lAAAKbZalEDXa4ezpF058rEdJAcHzLMQrQ+Fs5qjMZg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=e/RdZZ1JRTxHKPILbmZ7DApQJgrsEyJgiSnjWN9dCMuPvyne8sf62hp4D+kywsnqe
 ctIV99TrM4oHpkyParhCYvuWprj8f3NlABBNLvjFi9o9KlGXZwp6xAeDYTkEW5X+Kc
 7vFvPlncRACz2GiIx8uTgkOGK4v519i4wfmJGgpcAuZNG3LinJSGWOppxsWfeRsMzI
 f4X0whlahXWQ7Pa5uFeQDqaA2TzND+coUD1C/CwYp6EsY05lI7a2oQ5Pek5NU5ij2B
 RIlgP20X9fSlMhx6ZkpGb9PymAzlKKP3jJjIM7Z81ZwmEZFu7PbioTutJPoKfWFZIE
 PmTBvVt4IgS7w==
Message-ID: <sashiko-outbox-283496@kernel.org>
To: "Andrey Albershteyn via Linux-f2fs-devel"
 <linux-f2fs-devel@lists.sourceforge.net>,
 linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>,
 linux-xfs <linux-xfs@vger.kernel.org>
In-Reply-To: <20261221174645.47242-27-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
 <20261221174645.47242-27-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 23:46:53 +0000
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfn5p-0000000019m-0SWO
Subject: Re: [f2fs-dev] [PATCH v23 26/27] xfs: check and repair the verity
 inode flag state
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
Cc: sashiko-bot@kernel.org, Christian Brauner <brauner@kernel.org>,
 tytso@mit.edu, "Darrick J. Wong" <djwong@kernel.org>, david@fromorbit.com,
 dsterba@suse.cz, Andrey Albershteyn <aalbersh@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10geGZzOiB4Y2hrX2Rpbm9kZSgp
IG9taXRzIGRpX3NpemUgY2hlY2sgZm9yIFhGU19ESUZMQUcyX1ZFUklUWQotLQoKY29tbWl0IGMz
ODg1ODFmNTJkOTcxM2RkMzUzYWJiNDYxMDcwNzM4ZjY2OTgyMmQKQXV0aG9yOiBBbmRyZXkgQWxi
ZXJzaHRleW4gdmlhIExpbnV4LWYyZnMtZGV2ZWwgPGxpbnV4LWYyZnMtZGV2ZWxAbGlzdHMuc291
cmNlZm9yZ2UubmV0PgoKeGZzOiBjaGVjayBhbmQgcmVwYWlyIHRoZSB2ZXJpdHkgaW5vZGUgZmxh
ZyBzdGF0ZQoKVGhpcyBwYXRjaCBhZGRzIHNjcnViIGNoZWNrcyBpbiB4Y2hrX2lub2RlX2ZsYWdz
MigpIGZvciBYRlNfRElGTEFHMl9WRVJJVFkKYW5kIGFkZHMgcmVwYWlyIGxvZ2ljIGluIHhyZXBf
ZGlub2RlX2ZsYWdzKCkgYW5kIHhyZXBfZGlub2RlX3NpemUoKSB0byBjbGVhcgppbnZhbGlkIHZl
cml0eSBmbGFncyBhbmQgbWFyayB0aGUgaW5vZGUgd2l0aCBYRlNfU0lDS19JTk9fRlNWRVJJVFlf
WkFQUEVELgoKPiBkaWZmIC0tZ2l0IGEvZnMveGZzL3NjcnViL2lub2RlLmMgYi9mcy94ZnMvc2Ny
dWIvaW5vZGUuYwo+IGluZGV4IGJiOGQyYmMwMDhlMDEuLjFlMGI0YmFiZDBjMDAgMTAwNjQ0Cj4g
LS0tIGEvZnMveGZzL3NjcnViL2lub2RlLmMKPiArKysgYi9mcy94ZnMvc2NydWIvaW5vZGUuYwo+
IEBAIC0zODgsNiArMzg4LDM0IEBAIHhjaGtfaW5vZGVfZmxhZ3MyKAo+ICAJaWYgKChmbGFnczIg
JiBYRlNfRElGTEFHMl9OUkVYVDY0KSAmJiAheGZzX2hhc19sYXJnZV9leHRlbnRfY291bnRzKG1w
KSkKPiAgCQlnb3RvIGJhZDsKPiAgCj4gKwkvKiBubyB2ZXJpdHkgaWZsYWcgd2l0aG91dCB0aGUg
ZmlsZXN5c3RlbSBmZWF0dXJlIG9yIG9uIG5vbi1maWxlcyAqLwo+ICsJaWYgKChmbGFnczIgJiBY
RlNfRElGTEFHMl9WRVJJVFkpICYmCj4gKwkgICAgKCF4ZnNfaGFzX3Zlcml0eShtcCkgfHwgIVNf
SVNSRUcobW9kZSkpKQo+ICsJCWdvdG8gYmFkOwo+ICsKPiArCS8qIG5vIHZlcml0eSBpZmxhZyBv
biBtZXRhZGF0YSBvciBpbnRlcm5hbCBpbm9kZXMgKi8KPiArCWlmICgoZmxhZ3MyICYgWEZTX0RJ
RkxBRzJfVkVSSVRZKSAmJgo+ICsJICAgICgoZmxhZ3MyICYgWEZTX0RJRkxBRzJfTUVUQURBVEEp
IHx8IHhmc19pc19zYl9pbnVtKG1wLCBpbm8pKSkKPiArCQlnb3RvIGJhZDsKPiArCj4gKwkvKgo+
ICsJICogVmVyaXR5IGFuZCBEQVggZG8gbm90IG1peC4gIFdlIGNhbm5vdCB0ZWxsIGZyb20gdGhl
IGRpbm9kZSBhbG9uZQo+ICsJICogd2hpY2ggZmxhZyBpcyB0aGUgdmFsaWQgb25lLCBzbyB3YXJu
IGhlcmUgYW5kIGxldCB0aGUgZnN2ZXJpdHkKPiArCSAqIHNjcnViIHR5cGUgcmVzb2x2ZSB0aGUg
Y29uZmxpY3QgYWZ0ZXIgaXQgdmFsaWRhdGVzIHRoZSB2ZXJpdHkKPiArCSAqIG1ldGFkYXRhLgo+
ICsJICovCj4gKwlpZiAoKGZsYWdzMiAmIFhGU19ESUZMQUcyX1ZFUklUWSkgJiYgKGZsYWdzMiAm
IFhGU19ESUZMQUcyX0RBWCkpCj4gKwkJeGNoa19pbm9fc2V0X3dhcm5pbmcoc2MsIGlubyk7Cj4g
Kwo+ICsJLyoKPiArCSAqIG5vIHZlcml0eSBpZmxhZyBvbiByZWFsdGltZSBmaWxlcyB0aGF0IGNh
bm5vdCBzdXBwb3J0IGl0LCBpLmUuCj4gKwkgKiB6b25lZCBmaWxlcyBhbmQgZmlsZXMgd2l0aCBh
IHJlYWx0aW1lIGFsbG9jYXRpb24gdW5pdCBsYXJnZXIKPiArCSAqIHRoYW4gYSBmaWxlc3lzdGVt
IGJsb2NrCj4gKwkgKi8KPiArCWlmICgoZmxhZ3MyICYgWEZTX0RJRkxBRzJfVkVSSVRZKSAmJiAo
ZmxhZ3MgJiBYRlNfRElGTEFHX1JFQUxUSU1FKSAmJgo+ICsJICAgICh4ZnNfaGFzX3pvbmVkKG1w
KSB8fCBtcC0+bV9zYi5zYl9yZXh0c2l6ZSA+IDEpKQo+ICsJCWdvdG8gYmFkOwo+ICsKPiAgCXJl
dHVybjsKPiAgYmFkOgo+ICAJeGNoa19pbm9fc2V0X2NvcnJ1cHQoc2MsIGlubyk7CgpbU2V2ZXJp
dHk6IExvd10KU2hvdWxkIHhjaGtfaW5vZGVfZmxhZ3MyKCkgb3IgeGNoa19kaW5vZGUoKSBhbHNv
IGZsYWcgY29ycnVwdGlvbiB3aGVuClhGU19ESUZMQUcyX1ZFUklUWSBpcyBzZXQgYW5kIGRpX3Np
emUgZXhjZWVkcyBYRlNfRlNWRVJJVFlfTUFYX0RJX1NJWkU/Cgp4ZnNfZGlub2RlX3ZlcmlmeV92
ZXJpdHkoKSByZWplY3RzIGRpX3NpemUgPiBYRlNfRlNWRVJJVFlfTUFYX0RJX1NJWkUsIGFuZAp4
cmVwX2Rpbm9kZV9zaXplKCkgY2xlYXJzIFhGU19ESUZMQUcyX1ZFUklUWSBmb3IgdGhhdCBjYXNl
LgoKV2hlbiB4Y2hrX2lub2RlKCkgc2NydWJzIGEgY2FjaGVkIGluLWNvcmUgaW5vZGUsIGl0IHNr
aXBzCnhmc19kaW5vZGVfdmVyaWZ5KCkuICBBbiBpbi1jb3JlIHZlcml0eSBpbm9kZSB3aXRoIGRp
X3NpemUgYWJvdmUKWEZTX0ZTVkVSSVRZX01BWF9ESV9TSVpFICh1cCB0byBMTE9OR19NQVgpIHRo
ZXJlZm9yZSBwYXNzZXMgb25saW5lIHNjcnViIGFzCmNsZWFuLgoKLS0gClNhc2hpa28gQUkgcmV2
aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIyMTE3NDY0NS40NzI0
Mi0xLWFhbGJlcnNoQGtlcm5lbC5vcmc/cGFydD0yNgoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LWYyZnMtZGV2ZWwgbWFpbGluZyBsaXN0Ckxp
bnV4LWYyZnMtZGV2ZWxAbGlzdHMuc291cmNlZm9yZ2UubmV0Cmh0dHBzOi8vbGlzdHMuc291cmNl
Zm9yZ2UubmV0L2xpc3RzL2xpc3RpbmZvL2xpbnV4LWYyZnMtZGV2ZWwK
