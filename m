Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDCB1606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 12 Dec 2026 00:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lOL8NCAA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=I0QxurGR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=G35FApHv;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GuR4vgL5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:Date:MIME-Version:References:In-Reply-To:To:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Lo9S45UvKtiJwtBm9NkWuq9gzO3Kca1TRJDM2xZXMWc=; b=lOL8NCAAgjvykm
	0Z5fFhf5d82+OvYKKzGRDeEpFRX8w94QBpDRYBkD8+l3jemZkn9RxQONDekXlyVqaqupAMI71XH0G
	DC0Xjj1y+Sd8C44cuYWDSGREDoh3GAeulZvnzEw6RrjKiNgQsmOcC/tIylkEIkj9vxv6k7UGnsftJ
	THs=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcAj3-000000008V6-42gl;
	Sat, 12 Dec 2026 00:12:33 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <sashiko-bot@kernel.org>) id 1xcAj0-000000008Ut-29gd
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 00:12:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Date:MIME-Version:Content-Transfer-Encoding:
 Content-Type:References:In-Reply-To:Cc:To:Reply-To:Subject:From:Message-ID:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NXXD9DJL2WsYFL2ATAUbpAs6S/pjEJfePzzpyGLpySg=; b=I0QxurGRI+JfWxbMKxBgbPjro1
 H/eQ1gm5F3kp7rFrPbxqshTIF6UOOJSVt8k2Gv80blrpRn/lWp1O5Ohy5bUfL/Xgmrqv1R4sbhlBM
 QC9XN3wdXyusCB/WwMAsbnTrfne3uNpjTz2Sj0N89U4u82Twg7CoLBixBq/FZAr6fbU4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Date:MIME-Version:Content-Transfer-Encoding:Content-Type:References:
 In-Reply-To:Cc:To:Reply-To:Subject:From:Message-ID:Sender:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NXXD9DJL2WsYFL2ATAUbpAs6S/pjEJfePzzpyGLpySg=; b=G35FApHvCzVu8IwHTcdoLUDjt9
 nkkCHzWk1H+undSH5bHEk4qe5oiMseshPpdKzdMK0j8QP7vYoGkw9bkWYCHe3B4h3lhrJv9NUokBU
 lHzeAPna0DL22b+3c00XtK47HDyO7PIv/EAVmf69WoG4NuS0iljA603Mv5ckNNAaUmJA=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcAh9-000000001d7-33p0
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 00:12:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 208F0612EA;
 Sat, 12 Dec 2026 00:10:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FED31F01564;
 Sat, 12 Dec 2026 00:10:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797034229;
 bh=NXXD9DJL2WsYFL2ATAUbpAs6S/pjEJfePzzpyGLpySg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GuR4vgL5dQmafE5n1LLCvL8FTCeRAk5vBHTg7C5XzHaYcJYxTbsIDNdSs3WkMWdik
 CTGZRWkqizZ09S8KB7GFH7XziURT7biCKboRwVB+/XlmS9QweIo00M90qLYuRd4INt
 gSSWaAgnVd5AVnNnOxBmdWzoM8koEvlUjBmabMOY2gn5TDfY+/GVGGN/nfov6lw5OG
 mxc8ZFt19JXSDmPHhrcTiy2hugZSYx+yRJ3RuEn4HPvQAAMVBz9FEMnmUeginatbWI
 CoWlTlZ/ket/yz5hDT9KPfqZ3Ov2syrPK4T0JUi/SiaXMArCI8oO5wCoBGMuVogJ5b
 Y8y9DFZ4zOIrg==
Message-ID: <sashiko-outbox-264760@kernel.org>
To: "Andrey Albershteyn via Linux-f2fs-devel"
 <linux-f2fs-devel@lists.sourceforge.net>,
 linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
In-Reply-To: <20261211233232.76047-27-aalbersh@kernel.org>
References: <20261211233232.76047-1-aalbersh@kernel.org>
 <20261211233232.76047-27-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 00:10:27 +0000
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcAh9-000000001d7-33p0
Subject: Re: [f2fs-dev] [PATCH v22 26/26] xfs: enable ro-compat fs-verity
 flag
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0geGZzOiB4Y2hrX2lub2Rl
X3NldHVwX3Zlcml0eSgpIG1pc3NlcyB3YXJuaW5nIHdoZW4KICBDT05GSUdfRlNfVkVSSVRZIGlz
IG9mZgotLQoKY29tbWl0IGFhOWJlN2QwNzA2ZGIyYjY1NGEwN2Q5YzE1MjAxMWI0ZjNhMmY4MDYK
QXV0aG9yOiBBbmRyZXkgQWxiZXJzaHRleW4gdmlhIExpbnV4LWYyZnMtZGV2ZWwgPGxpbnV4LWYy
ZnMtZGV2ZWxAbGlzdHMuc291cmNlZm9yZ2UubmV0PgoKeGZzOiBlbmFibGUgcm8tY29tcGF0IGZz
LXZlcml0eSBmbGFnCgpUaGlzIGNvbW1pdCBhZGRzIFhGU19TQl9GRUFUX1JPX0NPTVBBVF9WRVJJ
VFkgdG8gWEZTX1NCX0ZFQVRfUk9fQ09NUEFUX0FMTAp3aGVuIENPTkZJR19GU19WRVJJVFkgaXMg
ZW5hYmxlZCwgc28ga2VybmVscyB3aXRob3V0IGZzLXZlcml0eSBzdXBwb3J0IG9ubHkKYWxsb3cg
cmVhZC1vbmx5IG1vdW50cyBvZiBmcy12ZXJpdHkgZmlsZXN5c3RlbXMuCgo+IGRpZmYgLS1naXQg
YS9mcy94ZnMvbGlieGZzL3hmc19mb3JtYXQuaCBiL2ZzL3hmcy9saWJ4ZnMveGZzX2Zvcm1hdC5o
Cj4gaW5kZXggZTY3MTFhNDg2ODgzNC4uNjkyYzcyYWVjOTg2YSAxMDA2NDQKPiAtLS0gYS9mcy94
ZnMvbGlieGZzL3hmc19mb3JtYXQuaAo+ICsrKyBiL2ZzL3hmcy9saWJ4ZnMveGZzX2Zvcm1hdC5o
Cj4gQEAgLTM3NSwxMSArMzc1LDIzIEBAIHhmc19zYl9oYXNfY29tcGF0X2ZlYXR1cmUoCj4gICNk
ZWZpbmUgWEZTX1NCX0ZFQVRfUk9fQ09NUEFUX1JFRkxJTksgICgxIDw8IDIpCQkvKiByZWZsaW5r
ZWQgZmlsZXMgKi8KPiAgI2RlZmluZSBYRlNfU0JfRkVBVF9ST19DT01QQVRfSU5PQlRDTlQgKDEg
PDwgMykJCS8qIGlub2J0IGJsb2NrIGNvdW50cyAqLwo+ICAjZGVmaW5lIFhGU19TQl9GRUFUX1JP
X0NPTVBBVF9WRVJJVFkgICAoMSA8PCA0KQkJLyogZnMtdmVyaXR5ICovCj4gKwo+ICsvKgo+ICsg
KiBLZXJuZWxzIGJ1aWx0IHdpdGhvdXQgZnMtdmVyaXR5IHN1cHBvcnQgZG9uJ3Qga25vdyBob3cg
dG8gd29yayB3aXRoCj4gKyAqIGZzLXZlcml0eSBpbm9kZXMsIHNvIGRvbid0IGNsYWltIHRoZSBm
ZWF0dXJlIGlzIHN1cHBvcnRlZC4KPiArICovCj4gKyNpZmRlZiBDT05GSUdfRlNfVkVSSVRZCj4g
KyMgZGVmaW5lIFhGU19TQl9GRUFUX1JPX0NPTVBBVF9WRVJJVFlfS05PV04JWEZTX1NCX0ZFQVRf
Uk9fQ09NUEFUX1ZFUklUWQo+ICsjZWxzZQo+ICsjIGRlZmluZSBYRlNfU0JfRkVBVF9ST19DT01Q
QVRfVkVSSVRZX0tOT1dOCTAKPiArI2VuZGlmCj4gKwo+ICAjZGVmaW5lIFhGU19TQl9GRUFUX1JP
X0NPTVBBVF9BTEwgXAo+ICAJCShYRlNfU0JfRkVBVF9ST19DT01QQVRfRklOT0JUIHwgXAo+ICAJ
CSBYRlNfU0JfRkVBVF9ST19DT01QQVRfUk1BUEJUIHwgXAo+IC0JCSBYRlNfU0JfRkVBVF9ST19D
T01QQVRfUkVGTElOS3wgXAo+IC0JCSBYRlNfU0JfRkVBVF9ST19DT01QQVRfSU5PQlRDTlQpCj4g
KwkJIFhGU19TQl9GRUFUX1JPX0NPTVBBVF9SRUZMSU5LIHwgXAo+ICsJCSBYRlNfU0JfRkVBVF9S
T19DT01QQVRfSU5PQlRDTlQgfCBcCj4gKwkJIFhGU19TQl9GRUFUX1JPX0NPTVBBVF9WRVJJVFlf
S05PV04pCgpbU2V2ZXJpdHk6IE1lZGl1bV0KV2hlbiBDT05GSUdfRlNfVkVSSVRZIGlzIGRpc2Fi
bGVkLCBkb2VzIHJlYWQtb25seSBvbmxpbmUgc2NydWIgbWlzcyBzZXR0aW5nClhGU19TQ1JVQl9P
RkxBR19XQVJOSU5HIG9uIGZzLXZlcml0eSBpbm9kZXM/CgpFeGNsdWRpbmcgWEZTX1NCX0ZFQVRf
Uk9fQ09NUEFUX1ZFUklUWSBmcm9tIFhGU19TQl9GRUFUX1JPX0NPTVBBVF9BTEwgc3RpbGwKYWxs
b3dzIHJlYWQtb25seSBtb3VudHMgb2YgZnMtdmVyaXR5IGZpbGVzeXN0ZW1zLCBhbmQgeGNoa192
YWxpZGF0ZV9pbnB1dHMoKQpwZXJtaXRzIHJlYWQtb25seSBvbmxpbmUgc2NydWIgb24gcmVhZC1v
bmx5IG1vdW50cy4KCldoZW4gc2NydWJiaW5nIGFuIGZzLXZlcml0eSBpbm9kZSwgeGZzX2RpZmxh
Z3NfdG9faWZsYWdzKCkgc2V0cyBTX1ZFUklUWSwKYnV0IHhjaGtfaW5vZGVfc2V0dXBfdmVyaXR5
KCkgcmV0dXJucyBlYXJseSBiZWNhdXNlIGZzdmVyaXR5X2FjdGl2ZSgpCnVuY29uZGl0aW9uYWxs
eSByZXR1cm5zIGZhbHNlIHdoZW4gQ09ORklHX0ZTX1ZFUklUWSBpcyBkaXNhYmxlZDoKCmZzL3hm
cy9zY3J1Yi9jb21tb24uYzp4Y2hrX2lub2RlX3NldHVwX3Zlcml0eSgpIHsKCXNjLT52ZXJpdHlf
c3RhdGUgPSBYQ0hLX1ZFUklUWV9PSzsKCglpZiAoIVNfSVNSRUcoaW5vZGUtPmlfbW9kZSkgfHwg
eGZzX2lzX2ludGVybmFsX2lub2RlKHNjLT5pcCkpCgkJcmV0dXJuIDA7CgoJaWYgKCFmc3Zlcml0
eV9hY3RpdmUoaW5vZGUpKQoJCXJldHVybiAwOwogICAgLi4uCn0KCkJlY2F1c2Ugc2MtPnZlcml0
eV9zdGF0ZSBzdGF5cyBYQ0hLX1ZFUklUWV9PSyBpbnN0ZWFkIG9mClhDSEtfVkVSSVRZX1VOQ0hF
Q0tFRCwgeGNoa19pbm9kZSgpIHNraXBzIHhjaGtfaW5vX3NldF93YXJuaW5nKCkgYW5kIHJlcG9y
dHMKdGhlIGZzLXZlcml0eSBpbm9kZSBhcyBjbGVhbiBldmVuIHRob3VnaCBpdHMgdmVyaXR5IG1l
dGFkYXRhIHdhcyBub3QKY2hlY2tlZC4KCkNoZWNraW5nIElTX1ZFUklUWShpbm9kZSkgZmlyc3Qg
aW4geGNoa19pbm9kZV9zZXR1cF92ZXJpdHkoKSBhbmQgc2V0dGluZwpzYy0+dmVyaXR5X3N0YXRl
IHRvIFhDSEtfVkVSSVRZX1VOQ0hFQ0tFRCB3aGVuICFJU19FTkFCTEVEKENPTkZJR19GU19WRVJJ
VFkpCndvdWxkIHJlcG9ydCB0aGUgd2FybmluZyB3aGlsZSBzdGlsbCBsZXR0aW5nIGZzdmVyaXR5
X2Vuc3VyZV92ZXJpdHlfaW5mbygpCmJlIGNvbXBpbGVkIG91dC4KCi0tIApTYXNoaWtvIEFJIHJl
dmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTEyMzMyMzIuNzYw
NDctMS1hYWxiZXJzaEBrZXJuZWwub3JnP3BhcnQ9MjYKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1mMmZzLWRldmVsIG1haWxpbmcgbGlzdApM
aW51eC1mMmZzLWRldmVsQGxpc3RzLnNvdXJjZWZvcmdlLm5ldApodHRwczovL2xpc3RzLnNvdXJj
ZWZvcmdlLm5ldC9saXN0cy9saXN0aW5mby9saW51eC1mMmZzLWRldmVsCg==
